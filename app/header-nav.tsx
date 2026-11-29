"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { localizeHref, type Locale } from "./i18n/locales";

export function HeaderNav({
  locale,
  labels,
}: {
  locale: Locale;
  labels: { ariaLabel: string; apps: string; install: string; docs: string };
}) {
  const pathname = usePathname() || "/";
  const docsPrefix = localizeHref(locale, "/docs");
  const isDocs = pathname === docsPrefix || pathname.startsWith(`${docsPrefix}/`);

  const item =
    "state-layer inline-flex h-10 items-center rounded-full px-4 text-label-l font-medium text-on-surface-variant no-underline transition-colors aria-[current=page]:bg-secondary-container aria-[current=page]:text-on-secondary-container forced-colors:aria-[current=page]:outline-2";

  return (
    <nav
      className="flex items-center gap-1 max-[640px]:col-span-full max-[640px]:row-start-2 max-[640px]:-mx-2 max-[640px]:pb-2"
      aria-label={labels.ariaLabel}
    >
      <Link className={item} href={localizeHref(locale, "/#apps")}>
        {labels.apps}
      </Link>
      <Link className={item} href={localizeHref(locale, "/#install")}>
        {labels.install}
      </Link>
      <Link
        className={item}
        href={docsPrefix}
        aria-current={isDocs ? "page" : undefined}
      >
        {labels.docs}
      </Link>
    </nav>
  );
}
