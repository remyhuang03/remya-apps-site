import type { Metadata } from "next";
import { DocArticle, docMetadata } from "../../doc-article";
import { collectionBySlug } from "../../docs-data";

type Params = { params: Promise<{ collection: string; page: string }> };

export const dynamicParams = false;
// Runs once per collection from the parent layout; index pages live at /docs/<collection>.
export function generateStaticParams({ params }: { params: { collection: string } }) {
  return (collectionBySlug(params.collection)?.groups ?? [])
    .flatMap((group) => group.pages)
    .filter((page) => page.slug !== "index")
    .map((page) => ({ page: page.slug }));
}

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { collection, page } = await params;
  return docMetadata(collection, page);
}

export default async function DocPage({ params }: Params) {
  const { collection, page } = await params;
  return <DocArticle collection={collection} slug={page} />;
}
