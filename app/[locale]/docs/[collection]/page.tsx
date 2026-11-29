import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { DocArticle, docMetadata } from "../../../docs/doc-article";
import { isNonDefaultLocale } from "../../../i18n";

type Params = { params: Promise<{ locale: string; collection: string }> };

export const dynamicParams = false;

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale, collection } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  return docMetadata(collection, "index", locale);
}

export default async function LocalizedCollectionIndexPage({ params }: Params) {
  const { locale, collection } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <DocArticle collection={collection} slug="index" locale={locale} />;
}
