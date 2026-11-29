import type { Metadata } from "next";
import { DocArticle, docMetadata } from "../../../../docs/doc-article";
import { collectionBySlug } from "../../../../docs/docs-data";
import { DEFAULT_LOCALE } from "../../../../i18n";

type Params = { params: Promise<{ collection: string; page: string }> };

export const dynamicParams = false;

export function generateStaticParams({
  params,
}: {
  params: { collection: string };
}) {
  return (collectionBySlug(params.collection, DEFAULT_LOCALE)?.groups ?? [])
    .flatMap((group) => group.pages)
    .filter((page) => page.slug !== "index")
    .map((page) => ({ page: page.slug }));
}

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { collection, page } = await params;
  return docMetadata(collection, page, DEFAULT_LOCALE);
}

export default async function DocPage({ params }: Params) {
  const { collection, page } = await params;
  return <DocArticle collection={collection} slug={page} locale={DEFAULT_LOCALE} />;
}
