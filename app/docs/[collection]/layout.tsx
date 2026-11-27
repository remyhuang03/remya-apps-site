import Link from "next/link";
import { notFound } from "next/navigation";
import { appBySlug } from "../../apps-data";
import { CollectionMark } from "../collection-mark";
import { allCollections, collectionBySlug, docHref, docsSearchIndex } from "../docs-data";
import { DocsNavigation, DocsSearch } from "../docs-ui";
import { Icon } from "../icons";
import "../typst.css";

export const dynamicParams = false;
export function generateStaticParams() {
  return allCollections().map((item) => ({ collection: item.slug }));
}

export default async function CollectionLayout({ children, params }: LayoutProps<"/docs/[collection]">) {
  const { collection: slug } = await params;
  const collection = collectionBySlug(slug);
  if (!collection) notFound();
  const groups = collection.groups.map((group) => ({
    title: group.title,
    audience: group.audience,
    pages: group.pages.map((page) => ({ href: docHref(slug, page.slug), title: page.title })),
  }));

  return (
    <div data-page-theme={appBySlug(slug)?.slug} className="grid min-h-[72vh] grid-cols-[17.5rem_minmax(0,1fr)] gap-[clamp(1.5rem,3vw,3rem)] pt-4 max-[760px]:block">
      <aside
        className="sticky top-4 max-h-[calc(100dvh-2rem)] self-start overflow-y-auto rounded-xli bg-surface-container-low p-3 max-[760px]:static max-[760px]:mb-2 max-[760px]:max-h-none max-[760px]:overflow-visible max-[760px]:rounded-xl"
        aria-label="Documentation navigation"
      >
        {/* A native disclosure keeps the collection switcher usable without JavaScript. */}
        <details className="group mb-3 rounded-xl bg-surface-container-high">
          <summary className="state-layer flex min-h-16 cursor-pointer list-none items-center gap-3 rounded-xl p-3 [&::-webkit-details-marker]:hidden">
            <CollectionMark slug={slug} />
            <span className="grid min-w-0 flex-1">
              <span className="text-label-m font-medium text-on-surface-variant">Docs for</span>
              <span className="truncate text-title-m font-semibold">{collection.title}</span>
            </span>
            <Icon name="expand" className="size-6 text-on-surface-variant transition-transform duration-360 ease-spatial-fast group-open:rotate-180" />
            <span className="sr-only">Switch documentation</span>
          </summary>
          <ul className="m-0 grid list-none gap-0.5 p-2 pt-0" aria-label="All documentation">
            {allCollections().map((item) => (
              <li key={item.slug}>
                <Link
                  className="state-layer flex min-h-12 items-center gap-3 rounded-full px-3 text-label-l font-medium no-underline aria-[current=true]:bg-secondary-container aria-[current=true]:text-on-secondary-container"
                  href={docHref(item.slug, "index")}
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
        <DocsNavigation groups={groups} />
      </aside>
      <div className="min-w-0 pb-14">
        <div className="flex items-center justify-between gap-3 pb-2 max-[760px]:pt-2">
          <Link className="state-layer inline-flex min-h-10 items-center rounded-full px-3 text-label-l font-medium text-on-surface-variant no-underline" href="/docs">
            Remy&apos;a Docs
          </Link>
          <DocsSearch documents={docsSearchIndex()} />
        </div>
        {children}
      </div>
    </div>
  );
}
