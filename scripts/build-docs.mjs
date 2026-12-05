#!/usr/bin/env node
// Compile trusted local Typst content to HTML before Next.js static export.
// Typst currently emits complete HTML documents, so the build extracts <body>
// into a Next.js page shell. No runtime compiler or external service is needed.
import { execFile } from "node:child_process";
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { promisify } from "node:util";

const execFileAsync = promisify(execFile);

const root = resolve(fileURLToPath(new URL("..", import.meta.url)));
const docsRoot = join(root, "docs");
const { apps } = JSON.parse(readFileSync(join(docsRoot, "apps.json"), "utf8"));
const hiddenAppSlugs = new Set(apps.filter((app) => app.published === false).map((app) => app.slug));
const output = join(docsRoot, ".generated");
mkdirSync(output, { recursive: true });

const ALL_LOCALES = ["en", "zh-CN", "zh-TW", "ru", "de", "es", "ja"];
const localesArg = process.argv.find((arg) => arg.startsWith("--locales="));
const targetLocales = localesArg
  ? localesArg.slice("--locales=".length).split(",").filter(Boolean)
  : ALL_LOCALES;

for (const locale of targetLocales) {
  if (!ALL_LOCALES.includes(locale)) {
    throw new Error(`Unknown locale: ${locale}`);
  }
}

function readableText(html) {
  return html
    .replace(/<(script|style)\b[^>]*>[\s\S]*?<\/\1>/gi, " ")
    .replace(/<[^>]*>/g, " ")
    .replace(/&(?:amp|lt|gt|quot|apos|nbsp);/g, (entity) =>
      ({
        "&amp;": "&",
        "&lt;": "<",
        "&gt;": ">",
        "&quot;": '"',
        "&apos;": "'",
        "&nbsp;": " ",
      })[entity] ?? entity,
    )
    .replace(/\s+/g, " ")
    .trim();
}

function enrichHeadings(html) {
  const headings = [];
  const ids = new Set();
  const result = html.replace(
    /<h([1-4])\b([^>]*)>([\s\S]*?)<\/h\1>/gi,
    (element, level, attrs, inner) => {
      const title = readableText(inner);
      const existing = attrs.match(/\bid\s*=\s*["']([^"']+)["']/i)?.[1];
      let id =
        existing ||
        title
          .toLocaleLowerCase("en")
          .replace(/[^\p{L}\p{N}]+/gu, "-")
          .replace(/^-|-$/g, "");
      if (!id) id = "section";
      const base = id;
      let suffix = 2;
      while (ids.has(id)) id = base + "-" + suffix++;
      ids.add(id);
      headings.push({ level: Number(level), id, title });
      if (existing === id) return element;
      if (existing) {
        return element.replace(/\bid\s*=\s*["'][^"']+["']/i, 'id="' + id + '"');
      }
      return "<h" + level + attrs + ' id="' + id + '">' + inner + "</h" + level + ">";
    },
  );
  return { html: result, headings };
}

function localizeInternalLinks(html, locale) {
  if (locale === "en") return html;
  const prefix = `/${locale}`;
  return html.replace(
    /\bhref=(["'])\/(docs(?:\/[^"']*)?|privacy|terms)\1/g,
    (match, quote, target) => {
      if (target.startsWith(`${locale}/`)) return match;
      return `href=${quote}${prefix}/${target}${quote}`;
    },
  );
}

const slugPattern = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

async function compileTypst(source, compiled, locale, label) {
  try {
    await execFileAsync(
      "typst",
      [
        "compile",
        "--root",
        docsRoot,
        "--features",
        "html",
        "--input",
        `locale=${locale}`,
        source,
        compiled,
      ],
      { cwd: root },
    );
  } catch (error) {
    const detail = error.stderr?.toString() || error.message;
    throw new Error(`Typst HTML export failed for ${label}: ${detail}`);
  }
  const exported = readFileSync(compiled, "utf8");
  const body = exported.match(/<body\b[^>]*>([\s\S]*?)<\/body>/i)?.[1];
  if (!body) {
    throw new Error(`Typst did not emit a complete HTML body: ${label}`);
  }
  return enrichHeadings(localizeInternalLinks(body, locale));
}

async function runPool(tasks, concurrency) {
  let nextIndex = 0;
  async function worker() {
    while (nextIndex < tasks.length) {
      const idx = nextIndex++;
      await tasks[idx]();
    }
  }
  const workers = Array.from({ length: Math.min(concurrency, tasks.length) }, () => worker());
  await Promise.all(workers);
}

function readEnglishStructure() {
  const manifest = JSON.parse(readFileSync(join(docsRoot, "manifest.json"), "utf8"));
  const collectionOrder = [];
  const pageOrderByCollection = new Map();
  const slugs = new Set();

  for (const entry of manifest.collections) {
    if (!slugPattern.test(entry.slug) || slugs.has(entry.slug)) {
      throw new Error("Invalid or duplicate docs collection: " + entry.slug);
    }
    slugs.add(entry.slug);
    collectionOrder.push(entry.slug);

    const { groups } = JSON.parse(
      readFileSync(join(docsRoot, "content", entry.slug, "pages.json"), "utf8"),
    );
    const pageSlugs = new Set();
    const pagesList = [];
    for (const group of groups) {
      if (group.audience !== "user" && group.audience !== "developer") {
        throw new Error("Docs group audience must be user or developer: " + entry.slug + "/" + group.title);
      }
      for (const page of group.pages) {
        if (!slugPattern.test(page.slug) || pageSlugs.has(page.slug)) {
          throw new Error("Invalid or duplicate docs page: " + entry.slug + "/" + page.slug);
        }
        if (!/^[a-z0-9-]+\.typ$/.test(page.file)) {
          throw new Error("Invalid docs filename: " + entry.slug + "/" + page.file);
        }
        pageSlugs.add(page.slug);
        pagesList.push(page.slug);
      }
    }
    if (!pageSlugs.has("index")) {
      throw new Error("Docs collection needs an index page: " + entry.slug);
    }
    pageOrderByCollection.set(entry.slug, pagesList);
  }

  return { collectionOrder, pageOrderByCollection };
}

const englishStructure = readEnglishStructure();

async function buildLocale(locale) {
  const localeBase =
    locale === "en" ? docsRoot : join(docsRoot, "i18n", locale);
  const contentBase =
    locale === "en" ? join(docsRoot, "content") : localeBase;
  const manifestPath = join(localeBase, "manifest.json");
  if (!existsSync(manifestPath)) {
    throw new Error(`Missing manifest.json for locale ${locale}: ${manifestPath}`);
  }

  const manifest = JSON.parse(readFileSync(manifestPath, "utf8"));
  const manifestSlugs = manifest.collections.map((c) => c.slug);
  if (
    manifestSlugs.length !== englishStructure.collectionOrder.length ||
    manifestSlugs.some((slug, idx) => slug !== englishStructure.collectionOrder[idx])
  ) {
    throw new Error(
      `Collection slugs mismatch for locale ${locale}: expected [${englishStructure.collectionOrder.join(", ")}], got [${manifestSlugs.join(", ")}]`,
    );
  }

  const collections = [];
  const built = [];
  const tasks = [];

  for (const entry of manifest.collections) {
    if (hiddenAppSlugs.has(entry.slug)) continue;
    const pagesJsonPath = join(contentBase, entry.slug, "pages.json");
    if (!existsSync(pagesJsonPath)) {
      throw new Error(`Missing pages.json for ${locale}/${entry.slug}`);
    }
    const { groups } = JSON.parse(readFileSync(pagesJsonPath, "utf8"));
    const pageSlugs = [];

    for (const group of groups) {
      if (group.audience !== "user" && group.audience !== "developer") {
        throw new Error(`Docs group audience must be user or developer: ${locale}/${entry.slug}/${group.title}`);
      }
      for (const page of group.pages) {
        if (!slugPattern.test(page.slug)) {
          throw new Error(`Invalid docs page slug: ${locale}/${entry.slug}/${page.slug}`);
        }
        if (!/^[a-z0-9-]+\.typ$/.test(page.file)) {
          throw new Error(`Invalid docs filename: ${locale}/${entry.slug}/${page.file}`);
        }
        const source = join(contentBase, entry.slug, page.file);
        if (!existsSync(source)) {
          throw new Error(`Missing docs file: ${source}`);
        }
        pageSlugs.push(page.slug);

        const slotIndex = built.length;
        built.push(null);
        const compiled = join(output, `${locale}--${entry.slug}--${page.slug}.html`);
        const label = `${locale}/${entry.slug}/${page.file}`;

        tasks.push(async () => {
          let { html, headings } = await compileTypst(source, compiled, locale, label);
          if (locale !== "en" && entry.slug === "start" && page.slug === "index" && hiddenAppSlugs.has("screen-locker")) {
            // shortcut: strip the two existing localized Locker mentions until those translations are updated.
            html = html
              .replace(/<li><a href="[^"]*\/docs\/screen-locker">.*?<\/li>/s, "")
              .replace(/(?:；| *)Screen Locker [^。.<]*(?:<strong>[^<]*<\/strong>[^。.<]*)?[。.]/, "");
          }
          built[slotIndex] = {
            ...page,
            collection: entry.slug,
            group: group.title,
            audience: group.audience,
            html,
            headings,
            text: readableText(html).slice(0, 40000),
          };
        });
      }
    }

    const expectedPages = englishStructure.pageOrderByCollection.get(entry.slug);
    if (
      pageSlugs.length !== expectedPages.length ||
      pageSlugs.some((slug, idx) => slug !== expectedPages[idx])
    ) {
      throw new Error(
        `Page slugs mismatch for ${locale}/${entry.slug}: expected [${expectedPages.join(", ")}], got [${pageSlugs.join(", ")}]`,
      );
    }

    collections.push({
      ...entry,
      groups: groups.map(({ title, audience, pages }) => ({
        title,
        audience,
        pages: pages.map(({ slug, title: pageTitle, description }) => ({
          slug,
          title: pageTitle,
          description,
        })),
      })),
    });
  }

  await runPool(tasks, 8);
  writeFileSync(
    join(output, `pages.${locale}.json`),
    JSON.stringify({ version: 3, locale, collections, pages: built }, null, 2),
  );
  console.log(`docs [${locale}]: compiled ${built.length} pages across ${collections.length} collections.`);
}

for (const locale of targetLocales) {
  await buildLocale(locale);
}
