import type { Metadata } from "next";
import { DocArticle, docMetadata } from "../../../docs/doc-article";
import { DEFAULT_LOCALE } from "../../../i18n";

type Params = { params: Promise<{ collection: string }> };

export const dynamicParams = false;

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  return docMetadata((await params).collection, "index", DEFAULT_LOCALE);
}

export default async function CollectionIndexPage({ params }: Params) {
  return (
    <DocArticle
      collection={(await params).collection}
      slug="index"
      locale={DEFAULT_LOCALE}
    />
  );
}
