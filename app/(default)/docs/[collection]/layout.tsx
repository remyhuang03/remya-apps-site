import type { ReactNode } from "react";
import { CollectionLayoutView } from "../../../docs/collection-layout-view";
import { allCollections } from "../../../docs/docs-data";
import { DEFAULT_LOCALE } from "../../../i18n";

export const dynamicParams = false;

export function generateStaticParams() {
  return allCollections(DEFAULT_LOCALE).map((item) => ({
    collection: item.slug,
  }));
}

export default async function CollectionLayout({
  children,
  params,
}: {
  children: ReactNode;
  params: Promise<{ collection: string }>;
}) {
  const { collection } = await params;
  return (
    <CollectionLayoutView locale={DEFAULT_LOCALE} slug={collection}>
      {children}
    </CollectionLayoutView>
  );
}
