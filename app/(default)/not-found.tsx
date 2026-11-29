import type { Metadata } from "next";
import { DEFAULT_LOCALE, getMessages } from "../i18n";
import { NotFoundView } from "../views/not-found-view";

const t = getMessages(DEFAULT_LOCALE);

export const metadata: Metadata = {
  title: t.meta.notFoundTitle,
  description: t.meta.notFoundDescription,
};

export default function NotFound() {
  return <NotFoundView locale={DEFAULT_LOCALE} />;
}
