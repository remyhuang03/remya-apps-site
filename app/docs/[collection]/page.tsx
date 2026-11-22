import type { Metadata } from "next";
import { DocArticle, docMetadata } from "../doc-article";

export const dynamicParams = false;

export async function generateMetadata({ params }: PageProps<"/docs/[collection]">): Promise<Metadata> {
  return docMetadata((await params).collection, "index");
}

export default async function CollectionIndexPage({ params }: PageProps<"/docs/[collection]">) {
  return <DocArticle collection={(await params).collection} slug="index" />;
}
