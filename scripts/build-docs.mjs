#!/usr/bin/env node
// Compile trusted local Typst content to HTML before Next.js static export.
// Typst currently emits complete HTML documents, so the build extracts <body>
// into a Next.js page shell. No runtime compiler or external service is needed.
import { spawnSync } from "node:child_process";
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const root = resolve(fileURLToPath(new URL("..", import.meta.url)));
const docsRoot = join(root, "docs");
const output = join(docsRoot, ".generated");
const manifest = JSON.parse(readFileSync(join(docsRoot, "manifest.json"), "utf8"));
const built = [];
const slugs = new Set();
mkdirSync(output, { recursive: true });

function readableText(html) {
  return html
    .replace(/<(script|style)\b[^>]*>[\s\S]*?<\/\1>/gi, " ")
    .replace(/<[^>]*>/g, " ")
    .replace(/&(?:amp|lt|gt|quot|apos|nbsp);/g, (entity) =>
      ({ "&amp;": "&", "&lt;": "<", "&gt;": ">", "&quot;": '"',
        "&apos;": "'", "&nbsp;": " " })[entity] ?? entity)
    .replace(/\s+/g, " ")
    .trim();
}

function enrichHeadings(html) {
  const headings = [];
  const ids = new Set();
  const result = html.replace(/<h([1-4])\b([^>]*)>([\s\S]*?)<\/h\1>/gi,
    (element, level, attrs, inner) => {
      const title = readableText(inner);
      const existing = attrs.match(/\bid\s*=\s*["']([^"']+)["']/i)?.[1];
      let id = existing || title.toLocaleLowerCase("en")
        .replace(/[^\p{L}\p{N}]+/gu, "-").replace(/^-|-$/g, "");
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
    });
  return { html: result, headings };
}

const slugPattern = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;
const collections = [];

function compile(collection, page) {
  const source = join(docsRoot, "content", collection, page.file);
  const compiled = join(output, collection + "--" + page.slug + ".html");
  const run = spawnSync("typst", ["compile", "--root", docsRoot, "--features", "html", source, compiled], {
    cwd: root, stdio: "inherit",
  });
  if (run.error) throw new Error("Could not run Typst: " + run.error.message +
    "\nInstall Typst >= 0.15.1 (Arch: sudo pacman -S typst).");
  if (run.status !== 0) throw new Error("Typst HTML export failed for " + collection + "/" + page.file);
  const exported = readFileSync(compiled, "utf8");
  const body = exported.match(/<body\b[^>]*>([\s\S]*?)<\/body>/i)?.[1];
  if (!body) throw new Error("Typst did not emit a complete HTML body: " + collection + "/" + page.file);
  return enrichHeadings(body);
}

// Each collection is a standalone doc site; its page list lives next to its content.
for (const entry of manifest.collections) {
  if (!slugPattern.test(entry.slug) || slugs.has(entry.slug)) {
    throw new Error("Invalid or duplicate docs collection: " + entry.slug);
  }
  slugs.add(entry.slug);
  const { groups } = JSON.parse(readFileSync(join(docsRoot, "content", entry.slug, "pages.json"), "utf8"));
  const pageSlugs = new Set();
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
      const { html, headings } = compile(entry.slug, page);
      built.push({
        ...page, collection: entry.slug, group: group.title, audience: group.audience,
        html, headings, text: readableText(html).slice(0, 40000),
      });
      console.log("docs: " + entry.slug + "/" + page.slug);
    }
  }
  if (!pageSlugs.has("index")) throw new Error("Docs collection needs an index page: " + entry.slug);
  collections.push({
    ...entry,
    groups: groups.map(({ title, audience, pages }) => ({
      title, audience, pages: pages.map(({ slug, title, description }) => ({ slug, title, description })),
    })),
  });
}

writeFileSync(join(output, "pages.json"), JSON.stringify({ version: 2, collections, pages: built }, null, 2));
console.log("Compiled " + built.length + " Typst documentation pages in " + collections.length + " collections.");
