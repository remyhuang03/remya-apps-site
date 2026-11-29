import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  alternateLanguages,
  getMessages,
  isNonDefaultLocale,
} from "../i18n";
import { HomeView } from "../views/home-view";

type Params = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  const t = getMessages(locale);
  return {
    title: t.meta.homeTitle,
    description: t.meta.homeDescription,
    alternates: { languages: alternateLanguages("/") },
  };
}

export default async function LocalizedHomePage({ params }: Params) {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <HomeView locale={locale} />;
}
