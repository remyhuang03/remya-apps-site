import type { Metadata } from "next";
import { DocsHomeView } from "../../docs/docs-home-view";
import { alternateLanguages, DEFAULT_LOCALE, getMessages } from "../../i18n";

const t = getMessages(DEFAULT_LOCALE);

export const metadata: Metadata = {
  title: t.meta.docsTitle,
  description: t.meta.docsDescription,
  alternates: { languages: alternateLanguages("/docs") },
};

export default function DocsHomePage() {
  return <DocsHomeView locale={DEFAULT_LOCALE} />;
}
