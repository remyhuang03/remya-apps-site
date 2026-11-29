import { getMessages, type Locale } from "../i18n";
import { PolicyDocumentView } from "./policy-renderer";

export function TermsView({ locale }: { locale: Locale }) {
  const { terms } = getMessages(locale);
  return (
    <PolicyDocumentView
      locale={locale}
      title={terms.title}
      intro={terms.intro}
      sections={terms.sections}
    />
  );
}
