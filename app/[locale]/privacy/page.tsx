import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  alternateLanguages,
  getMessages,
  isNonDefaultLocale,
} from "../../i18n";
import { PrivacyView } from "../../views/privacy-view";

type Params = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  const t = getMessages(locale);
  return {
    title: t.meta.privacyTitle,
    description: t.meta.privacyDescription,
    alternates: { languages: alternateLanguages("/privacy") },
  };
}

export default async function LocalizedPrivacyPage({ params }: Params) {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <PrivacyView locale={locale} />;
}
