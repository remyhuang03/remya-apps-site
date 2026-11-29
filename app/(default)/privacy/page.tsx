import type { Metadata } from "next";
import { alternateLanguages, DEFAULT_LOCALE, getMessages } from "../../i18n";
import { PrivacyView } from "../../views/privacy-view";

const t = getMessages(DEFAULT_LOCALE);

export const metadata: Metadata = {
  title: t.meta.privacyTitle,
  description: t.meta.privacyDescription,
  alternates: { languages: alternateLanguages("/privacy") },
};

export default function PrivacyPage() {
  return <PrivacyView locale={DEFAULT_LOCALE} />;
}
