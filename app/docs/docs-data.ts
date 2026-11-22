import { readFileSync } from "node:fs";
import { join } from "node:path";

export type Heading = { level: number; id: string; title: string };
export type Audience = "user" | "developer";
export type PageLink = { slug: string; title: string; description: string };
export type DocGroup = { title: string; audience: Audience; pages: PageLink[] };
export type DocCollection = {
  slug: string;
  kind: "guide" | "app" | "platform";
  title: string;
  description: string;
  groups: DocGroup[];
};
export type DocPage = PageLink & {
  collection: string;
  file: string;
  group: string;
  audience: Audience;
  html: string;
  text: string;
  headings: Heading[];
};
type DocsBuild = { version: number; collections: DocCollection[]; pages: DocPage[] };

let cache: DocsBuild | undefined;
function docsBuild(): DocsBuild {
  if (cache) return cache;
  const file = join(process.cwd(), "docs", ".generated", "pages.json");
  const data = JSON.parse(readFileSync(file, "utf8")) as DocsBuild;
  if (data.version !== 2) throw new Error("Incompatible Typst docs build output");
  return (cache = data);
}

export const docHref = (collection: string, page: string) =>
  "/docs/" + collection + (page === "index" ? "" : "/" + page);

export const allCollections = () => docsBuild().collections;
export const collectionBySlug = (slug: string) =>
  docsBuild().collections.find((item) => item.slug === slug);
export const docPage = (collection: string, slug: string) =>
  docsBuild().pages.find((item) => item.collection === collection && item.slug === slug);

/** Pages of a collection in sidebar order (guide groups, then developer groups). */
export function orderedPages(collection: DocCollection) {
  return [...collection.groups]
    .sort((a, b) => Number(a.audience === "developer") - Number(b.audience === "developer"))
    .flatMap((group) => group.pages);
}

export function docsSearchIndex() {
  const titles = new Map(docsBuild().collections.map((item) => [item.slug, item.title]));
  return docsBuild().pages.map((page) => ({
    href: docHref(page.collection, page.slug),
    title: page.title,
    description: page.description,
    context: titles.get(page.collection) + " · " + page.group,
    text: page.text,
  }));
}
