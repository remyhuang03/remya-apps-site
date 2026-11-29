import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { DocArticle, docMetadata } from "../../../../docs/doc-article";
import { collectionBySlug } from "../../../../docs/docs-data";
import { isNonDefaultLocale } from "../../../../i18n";

type Params = {
  params: Promise<{ locale: string; collection: string; page: string }>;
};

export const dynamicParams = false;

export function generateStaticParams({
  params,
}: {
  params: { locale: string; collection: string };
}) {
  if (!isNonDefaultLocale(params.locale)) return [];
  return (collectionBySlug(params.collection, params.locale)?.groups ?? [])
    .flatMap((group) => group.pages)
    .filter((page) => page.slug !== "index")
    .map((page) => ({ page: page.slug }));
}

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale, collection, page } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  return docMetadata(collection, page, locale);
}

export default async function LocalizedDocPage({ params }: Params) {
  const { locale, collection, page } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <DocArticle collection={collection} slug={page} locale={locale} />;
}
