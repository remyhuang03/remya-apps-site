import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { DocsHomeView } from "../../docs/docs-home-view";
import {
  alternateLanguages,
  getMessages,
  isNonDefaultLocale,
} from "../../i18n";

type Params = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  const t = getMessages(locale);
  return {
    title: t.meta.docsTitle,
    description: t.meta.docsDescription,
    alternates: { languages: alternateLanguages("/docs") },
  };
}

export default async function LocalizedDocsHomePage({ params }: Params) {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <DocsHomeView locale={locale} />;
}
