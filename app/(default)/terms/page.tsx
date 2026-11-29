import type { Metadata } from "next";
import { alternateLanguages, DEFAULT_LOCALE, getMessages } from "../../i18n";
import { TermsView } from "../../views/terms-view";

const t = getMessages(DEFAULT_LOCALE);

export const metadata: Metadata = {
  title: t.meta.termsTitle,
  description: t.meta.termsDescription,
  alternates: { languages: alternateLanguages("/terms") },
};

export default function TermsPage() {
  return <TermsView locale={DEFAULT_LOCALE} />;
}
