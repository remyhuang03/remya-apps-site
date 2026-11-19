import { readFileSync } from "node:fs";
import { join } from "node:path";
import manifest from "../../docs/manifest.json";

export type Heading = { level: number; id: string; title: string };
export type DocPage = {
  slug: string;
  file: string;
  title: string;
  description: string;
  section: string;
  html: string;
  text: string;
  headings: Heading[];
};

export const navPages = manifest.pages;
export function allDocs(): DocPage[] {
  const file = join(process.cwd(), "docs", ".generated", "pages.json");
  const data = JSON.parse(readFileSync(file, "utf8")) as { version: number; pages: DocPage[] };
  if (data.version !== 1) throw new Error("Incompatible Typst docs build output");
  return data.pages;
}
export function docsSearchIndex() {
  return allDocs().map(({ slug, title, description, section, text }) => ({
    slug, title, description, section, text,
  }));
}
