import type { Metadata } from "next";
import { alternateLanguages, DEFAULT_LOCALE, getMessages } from "../i18n";
import { HomeView } from "../views/home-view";

const t = getMessages(DEFAULT_LOCALE);

export const metadata: Metadata = {
  title: t.meta.homeTitle,
  description: t.meta.homeDescription,
  alternates: { languages: alternateLanguages("/") },
};

export default function HomePage() {
  return <HomeView locale={DEFAULT_LOCALE} />;
}
