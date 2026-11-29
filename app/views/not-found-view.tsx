import Link from "next/link";
import { getMessages, localizeHref, type Locale } from "../i18n";

export function NotFoundView({ locale }: { locale: Locale }) {
  const t = getMessages(locale);
  return (
    <section className="flex flex-col items-start gap-4 py-[clamp(4rem,10vw,8rem)]">
      <p className="text-label-l font-medium text-primary">{t.notFound.eyebrow}</p>
      <h1 className="text-display-m font-semibold">{t.notFound.title}</h1>
      <p className="max-w-[46ch] text-body-l text-on-surface-variant">
        {t.notFound.description}
      </p>
      <div className="flex flex-wrap gap-3 pt-2">
        <Link className="btn btn-filled" href={localizeHref(locale, "/")}>
          {t.notFound.backHome}
        </Link>
        <Link className="btn btn-tonal" href={localizeHref(locale, "/docs")}>
          {t.notFound.browseDocs}
        </Link>
      </div>
    </section>
  );
}
