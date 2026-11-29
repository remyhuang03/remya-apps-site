import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  alternateLanguages,
  getMessages,
  isNonDefaultLocale,
} from "../../i18n";
import { TermsView } from "../../views/terms-view";

type Params = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  const t = getMessages(locale);
  return {
    title: t.meta.termsTitle,
    description: t.meta.termsDescription,
    alternates: { languages: alternateLanguages("/terms") },
  };
}

export default async function LocalizedTermsPage({ params }: Params) {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <TermsView locale={locale} />;
}
