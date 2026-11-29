"use client";

import { usePathname } from "next/navigation";
import { useEffect, useRef } from "react";
import {
  LOCALE_LIST,
  LOCALES,
  localizeHref,
  stripLocale,
  type Locale,
} from "./i18n/locales";

export function LocaleControl({
  locale,
  ariaLabel,
  menuAriaLabel,
}: {
  locale: Locale;
  ariaLabel: string;
  menuAriaLabel: string;
}) {
  const pathname = usePathname() || "/";
  const detailsRef = useRef<HTMLDetailsElement>(null);
  const current = LOCALES[locale];
  const basePath = stripLocale(pathname);

  useEffect(() => {
    const details = detailsRef.current;
    if (!details) return;
    function onPointerDown(event: PointerEvent) {
      if (details?.open && !details.contains(event.target as Node)) {
        details.open = false;
      }
    }
    function onKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape" && details?.open) {
        details.open = false;
      }
    }
    document.addEventListener("pointerdown", onPointerDown);
    document.addEventListener("keydown", onKeyDown);
    return () => {
      document.removeEventListener("pointerdown", onPointerDown);
      document.removeEventListener("keydown", onKeyDown);
    };
  }, []);

  return (
    <details ref={detailsRef} className="group relative">
      <summary
        className="state-layer inline-flex h-10 cursor-pointer list-none items-center gap-1.5 rounded-full bg-surface-container-high px-3 text-label-l font-medium text-on-surface-variant transition-[border-radius,background-color] duration-360 ease-spatial-fast group-open:bg-secondary-container group-open:text-on-secondary-container [&::-webkit-details-marker]:hidden max-[480px]:h-9 max-[480px]:px-2.5"
        aria-label={`${ariaLabel}: ${current.label}`}
      >
        <svg
          width="17"
          height="17"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          strokeWidth="1.8"
          strokeLinecap="round"
          strokeLinejoin="round"
          aria-hidden="true"
        >
          <circle cx="12" cy="12" r="9" />
          <path d="M3.6 9h16.8M3.6 15h16.8M12 3a14.5 14.5 0 0 1 0 18M12 3a14.5 14.5 0 0 0 0 18" />
        </svg>
        <span className="max-[480px]:hidden">{current.shortLabel}</span>
      </summary>
      <ul
        className="absolute end-0 top-12 z-20 m-0 grid min-w-44 list-none gap-0.5 rounded-xl bg-surface-container-high p-1.5 shadow-3 inset-ring inset-ring-outline-variant"
        aria-label={menuAriaLabel}
      >
        {LOCALE_LIST.map((item) => {
          const active = item.code === locale;
          return (
            <li key={item.code}>
              <a
                href={localizeHref(item.code, basePath)}
                hrefLang={item.htmlLang}
                lang={item.htmlLang}
                aria-current={active ? "true" : undefined}
                onClick={() => {
                  if (detailsRef.current) detailsRef.current.open = false;
                }}
                className="state-layer flex min-h-10 items-center justify-between gap-3 rounded-full px-3 text-label-l font-medium text-on-surface no-underline aria-[current=true]:bg-secondary-container aria-[current=true]:font-semibold aria-[current=true]:text-on-secondary-container"
              >
                <span>{item.label}</span>
                {active ? (
                  <svg
                    width="16"
                    height="16"
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    strokeWidth="2.2"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    aria-hidden="true"
                  >
                    <path d="m5 12 5 5L20 7" />
                  </svg>
                ) : null}
              </a>
            </li>
          );
        })}
      </ul>
    </details>
  );
}
