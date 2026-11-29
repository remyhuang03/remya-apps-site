import Link from "next/link";
import { notFound } from "next/navigation";
import type { ReactNode } from "react";
import { appBySlug } from "../apps-data";
import { getMessages, localizeHref, type Locale } from "../i18n";
import { CollectionMark } from "./collection-mark";
import {
  allCollections,
  collectionBySlug,
  docHref,
  docsSearchIndex,
} from "./docs-data";
import { DocsNavigation, DocsSearch } from "./docs-ui";
import { Icon } from "./icons";
import "./typst.css";

export function CollectionLayoutView({
  locale,
  slug,
  children,
}: {
  locale: Locale;
  slug: string;
  children: ReactNode;
}) {
  const t = getMessages(locale);
  const collection = collectionBySlug(slug, locale);
  if (!collection) notFound();

  const groups = collection.groups.map((group) => ({
    title: group.title,
    audience: group.audience,
    pages: group.pages.map((page) => ({
      href: docHref(slug, page.slug, locale),
      title: page.title,
    })),
  }));

  return (
    <div
      data-page-theme={appBySlug(slug)?.slug}
      className="grid min-h-[72vh] grid-cols-[17.5rem_minmax(0,1fr)] gap-[clamp(1.5rem,3vw,3rem)] pt-4 max-[760px]:block"
    >
      <aside
        className="sticky top-4 max-h-[calc(100dvh-2rem)] self-start overflow-y-auto rounded-xli bg-surface-container-low p-3 max-[760px]:static max-[760px]:mb-2 max-[760px]:max-h-none max-[760px]:overflow-visible max-[760px]:rounded-xl"
        aria-label={t.docs.collectionNavAriaLabel}
      >
        {/* A native disclosure keeps the collection switcher usable without JavaScript. */}
        <details className="group mb-3 rounded-xl bg-surface-container-high">
          <summary className="state-layer flex min-h-16 cursor-pointer list-none items-center gap-3 rounded-xl p-3 [&::-webkit-details-marker]:hidden">
            <CollectionMark slug={slug} />
            <span className="grid min-w-0 flex-1">
              <span className="text-label-m font-medium text-on-surface-variant">
                {t.docs.docsFor}
              </span>
              <span className="truncate text-title-m font-semibold">
                {collection.title}
              </span>
            </span>
            <Icon
              name="expand"
              className="size-6 text-on-surface-variant transition-transform duration-360 ease-spatial-fast group-open:rotate-180"
            />
            <span className="sr-only">{t.docs.switchDocumentation}</span>
          </summary>
          <ul
            className="m-0 grid list-none gap-0.5 p-2 pt-0"
            aria-label={t.docs.allDocumentationAriaLabel}
          >
            {allCollections(locale).map((item) => (
              <li key={item.slug}>
                <Link
                  className="state-layer flex min-h-12 items-center gap-3 rounded-full px-3 text-label-l font-medium no-underline aria-[current=true]:bg-secondary-container aria-[current=true]:text-on-secondary-container"
                  href={docHref(item.slug, "index", locale)}
                  aria-current={item.slug === slug ? "true" : undefined}
                >
                  <CollectionMark slug={item.slug} size={28} />
                  <span className="flex-1">{item.title}</span>
                  {item.slug === slug && <Icon name="check" className="size-5" />}
                </Link>
              </li>
            ))}
          </ul>
        </details>
        <DocsNavigation groups={groups} ariaLabel={t.docs.collectionNavAriaLabel} />
      </aside>
      <div className="min-w-0 pb-14">
        <div className="flex items-center justify-between gap-3 pb-2 max-[760px]:pt-2">
          <Link
            className="state-layer inline-flex min-h-10 items-center rounded-full px-3 text-label-l font-medium text-on-surface-variant no-underline"
            href={localizeHref(locale, "/docs")}
          >
            {t.docs.brandLabel}
          </Link>
          <DocsSearch
            documents={docsSearchIndex(locale)}
            labels={{
              button: t.docs.searchButton,
              dialogAriaLabel: t.docs.searchDialogAriaLabel,
              placeholder: t.docs.searchPlaceholder,
              close: t.docs.closeSearch,
              noMatches: t.docs.noMatches,
            }}
          />
        </div>
        {children}
      </div>
    </div>
  );
}
