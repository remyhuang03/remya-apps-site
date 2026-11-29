import { notFound } from "next/navigation";
import type { ReactNode } from "react";
import { CollectionLayoutView } from "../../../docs/collection-layout-view";
import { allCollections } from "../../../docs/docs-data";
import { isNonDefaultLocale } from "../../../i18n";

export const dynamicParams = false;

export function generateStaticParams({
  params,
}: {
  params: { locale: string };
}) {
  if (!isNonDefaultLocale(params.locale)) return [];
  return allCollections(params.locale).map((item) => ({
    collection: item.slug,
  }));
}

export default async function LocalizedCollectionLayout({
  children,
  params,
}: {
  children: ReactNode;
  params: Promise<{ locale: string; collection: string }>;
}) {
  const { locale, collection } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return (
    <CollectionLayoutView locale={locale} slug={collection}>
      {children}
    </CollectionLayoutView>
  );
}
