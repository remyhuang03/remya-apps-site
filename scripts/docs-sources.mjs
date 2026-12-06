// Documentation source model shared by the docs build and the translation tool.
//
// English (`docs/manifest.json` and `docs/content/`) is the source of truth for
// collections, pages, order and audiences. A locale under `docs/i18n/<locale>/`
// only supplies translated text. Each translated page records the hash of the
// English source it was translated from, so a later English change marks the
// translation as outdated without any coordination with translators.
import { createHash } from "node:crypto";
import { existsSync, readdirSync, readFileSync } from "node:fs";
import { join, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";

export const root = resolve(fileURLToPath(new URL("..", import.meta.url)));
export const docsRoot = join(root, "docs");

export const SOURCE_LOCALE = "en";
export const TRANSLATION_LOCALES = ["zh-CN", "zh-TW", "ru", "de", "es", "ja"];
export const ALL_LOCALES = [SOURCE_LOCALE, ...TRANSLATION_LOCALES];

const AUDIENCES = new Set(["user", "developer"]);
const slugPattern = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

export const repoPath = (path) => relative(root, path);
export const readJson = (path) => JSON.parse(readFileSync(path, "utf8"));
const readJsonIfExists = (path) => (existsSync(path) ? readJson(path) : undefined);

/**
 * Hash of everything a translator translates for one page: its title, its
 * description and its Typst body. Line endings are normalized so a checkout
 * with CRLF files does not report false changes.
 */
export function sourceHash({ title, description, text }) {
  const normalized = JSON.stringify([title, description, text.replace(/\r\n?/g, "\n")]);
  return createHash("sha256").update(normalized).digest("hex").slice(0, 16);
}

function validatePages(collectionSlug, groups, label) {
  const slugs = new Set();
  const audiences = new Set();
  for (const group of groups) {
    if (!AUDIENCES.has(group.audience) || audiences.has(group.audience)) {
      throw new Error(`${label}: each group needs a unique audience of user or developer: ${collectionSlug}/${group.title}`);
    }
    audiences.add(group.audience);
    for (const page of group.pages) {
      if (!slugPattern.test(page.slug) || slugs.has(page.slug)) {
        throw new Error(`${label}: invalid or duplicate docs page: ${collectionSlug}/${page.slug}`);
      }
      if (page.file !== `${page.slug}.typ`) {
        throw new Error(`${label}: docs file must be named after its slug: ${collectionSlug}/${page.file}`);
      }
      slugs.add(page.slug);
    }
  }
  if (!slugs.has("index")) {
    throw new Error(`${label}: docs collection needs an index page: ${collectionSlug}`);
  }
}

/**
 * Read the English page list of one collection from any revision. `readText`
 * returns a repository file's text or undefined, which lets the translation
 * tool evaluate older Git revisions with the same rules as the build.
 */
export function englishPageAt(readText, collectionSlug, pageSlug) {
  const pagesText = readText(`docs/content/${collectionSlug}/pages.json`);
  if (pagesText === undefined) return undefined;
  const page = JSON.parse(pagesText)
    .groups.flatMap((group) => group.pages)
    .find((item) => item.slug === pageSlug);
  if (!page) return undefined;
  const text = readText(`docs/content/${collectionSlug}/${page.file}`);
  if (text === undefined) return undefined;
  return { ...page, text, hash: sourceHash({ ...page, text }) };
}

/** English collections in navigation order, each page carrying its source hash. */
export function readEnglishDocs() {
  const manifest = readJson(join(docsRoot, "manifest.json"));
  const slugs = new Set();
  return manifest.collections.map((entry) => {
    if (!slugPattern.test(entry.slug) || slugs.has(entry.slug)) {
      throw new Error("Invalid or duplicate docs collection: " + entry.slug);
    }
    slugs.add(entry.slug);
    const directory = join(docsRoot, "content", entry.slug);
    const { groups } = readJson(join(directory, "pages.json"));
    validatePages(entry.slug, groups, "en");
    return {
      ...entry,
      groups: groups.map((group) => ({
        ...group,
        pages: group.pages.map((page) => {
          const source = join(directory, page.file);
          if (!existsSync(source)) throw new Error(`Missing docs file: ${repoPath(source)}`);
          const text = readFileSync(source, "utf8");
          return { ...page, source, hash: sourceHash({ ...page, text }) };
        }),
      })),
    };
  });
}

export const localeDirectory = (locale) => join(docsRoot, "i18n", locale);
export const localePagesPath = (locale, collectionSlug) =>
  join(localeDirectory(locale), collectionSlug, "pages.json");

/**
 * Overlay one locale on the English structure.
 *
 * Every English page appears exactly once with a status:
 * - `current`: translated from the present English source.
 * - `outdated`: translated, but the English title, description or body changed since.
 * - `missing`: no translation yet; the English text is used.
 *
 * Translation files that no longer match an English page are reported in
 * `issues` and otherwise ignored, so English changes never break the build.
 */
export function readTranslation(locale, english) {
  if (!TRANSLATION_LOCALES.includes(locale)) throw new Error(`Unknown translation locale: ${locale}`);
  const base = localeDirectory(locale);
  const issues = [];
  const manifest = readJsonIfExists(join(base, "manifest.json"))?.collections ?? {};
  const englishSlugs = new Set(english.map((collection) => collection.slug));

  for (const slug of Object.keys(manifest)) {
    if (!englishSlugs.has(slug)) issues.push(`${repoPath(join(base, "manifest.json"))}: unknown collection "${slug}"`);
  }

  const collections = english.map((collection) => {
    const pagesPath = localePagesPath(locale, collection.slug);
    const meta = readJsonIfExists(pagesPath) ?? {};
    const groupTitles = meta.groups ?? {};
    const pageMeta = meta.pages ?? {};
    const englishPages = new Set(collection.groups.flatMap((group) => group.pages.map((page) => page.slug)));
    const directory = join(base, collection.slug);

    for (const slug of Object.keys(pageMeta)) {
      if (!englishPages.has(slug)) issues.push(`${repoPath(pagesPath)}: unknown page "${slug}"`);
    }
    if (existsSync(directory)) {
      for (const file of readdirSync(directory)) {
        if (file.endsWith(".typ") && !englishPages.has(file.slice(0, -4))) {
          issues.push(`${repoPath(join(directory, file))}: no English page with this name`);
        }
      }
    }

    const translatedCollection = manifest[collection.slug] ?? {};
    return {
      ...collection,
      title: translatedCollection.title ?? collection.title,
      description: translatedCollection.description ?? collection.description,
      groups: collection.groups.map((group) => ({
        ...group,
        title: groupTitles[group.audience] ?? group.title,
        pages: group.pages.map((page) => {
          const entry = pageMeta[page.slug];
          const source = join(directory, page.file);
          const hasFile = existsSync(source);
          if (entry && !hasFile) issues.push(`${repoPath(pagesPath)}: "${page.slug}" has no ${repoPath(source)}`);
          if (!entry && hasFile) issues.push(`${repoPath(source)}: no entry in ${repoPath(pagesPath)}`);
          if (!entry || !hasFile || typeof entry.title !== "string" || typeof entry.description !== "string") {
            return { ...page, english: page, status: "missing" };
          }
          return {
            ...page,
            title: entry.title,
            description: entry.description,
            source,
            english: page,
            status: entry.sourceHash === page.hash ? "current" : "outdated",
          };
        }),
      })),
    };
  });

  return { locale, collections, issues };
}

export const pagesOf = (collection) => collection.groups.flatMap((group) => group.pages);
