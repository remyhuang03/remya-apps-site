import { getMessages, type Locale } from "../i18n";
import { PolicyDocumentView } from "./policy-renderer";

export function PrivacyView({ locale }: { locale: Locale }) {
  const { privacy } = getMessages(locale);
  return (
    <PolicyDocumentView
      locale={locale}
      title={privacy.title}
      intro={privacy.intro}
      sections={privacy.sections}
    />
  );
}
