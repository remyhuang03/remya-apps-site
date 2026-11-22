import type { Metadata } from "next";
import Link from "next/link";
import { appBySlug } from "../apps-data";
import { StageBadge } from "../stage-badge";
import { CollectionMark } from "./collection-mark";
import { allCollections, docHref, docsSearchIndex } from "./docs-data";
import { DocsSearch } from "./docs-ui";
import { Icon } from "./icons";

export const metadata: Metadata = {
  title: "Documentation",
  description: "Installation, usage guides and references for Remy'a desktop applications.",
};

const card = "state-layer flex flex-col gap-2 rounded-xl bg-surface-container-low p-6 no-underline";

export default function DocsHome() {
  const collections = allCollections();
  const guides = collections.filter((item) => item.kind === "guide");
  const appDocs = collections.filter((item) => item.kind === "app");
  const platform = collections.filter((item) => item.kind === "platform");

  return (
    <div className="pt-[clamp(2.5rem,6vw,4.5rem)] pb-16">
      <header className="flex flex-wrap items-end justify-between gap-6">
        <div className="max-w-[60ch]">
          <p className="text-label-l font-medium text-primary">Remy&apos;a Docs</p>
          <h1 className="mt-2 text-display-m font-semibold [@media(width<=570px)]:text-display-s">Documentation</h1>
          <p className="mt-4 text-body-l text-on-surface-variant">
            Install, use, and get more out of Remy&apos;a desktop apps for Arch Linux and Hyprland.
            Each app has its own guide, with changelogs and plans included.
          </p>
        </div>
        <DocsSearch documents={docsSearchIndex()} />
      </header>

      {guides.map((guide) => (
        <Link
          key={guide.slug}
          className="state-layer mt-10 flex items-center gap-6 rounded-xli bg-primary-container p-[clamp(1.5rem,4vw,2.5rem)] text-on-primary-container no-underline transition-[border-radius] duration-450 ease-spatial hover:rounded-2xl [@media(width<=570px)]:flex-col [@media(width<=570px)]:items-start"
          href={docHref(guide.slug, "index")}
        >
          <span className="grid size-16 flex-none place-items-center rounded-lgi bg-primary text-on-primary">
            <Icon name="flag" className="size-8" />
          </span>
          <span className="grid flex-1 gap-1">
            <strong className="text-headline-m font-semibold">{guide.title}</strong>
            <span className="max-w-[55ch] text-body-l">{guide.description}</span>
          </span>
          <Icon name="forward" className="size-8 [@media(width<=570px)]:hidden" />
        </Link>
      ))}

      <section className="mt-12" aria-labelledby="docs-apps-heading">
        <h2 className="mb-4 text-headline-s font-medium" id="docs-apps-heading">Apps</h2>
        <div className="grid grid-cols-[repeat(auto-fill,minmax(min(100%,19rem),1fr))] gap-3">
          {appDocs.map((item) => {
            const app = appBySlug(item.slug);
            return (
              <Link className={`${card} min-h-48`} key={item.slug} href={docHref(item.slug, "index")}>
                <span className="mb-2 flex w-full items-center gap-3">
                  <CollectionMark slug={item.slug} size={48} />
                  {app && <StageBadge stage={app.stage} />}
                  <span className="ms-auto min-w-0 truncate font-mono text-label-m text-on-surface-variant" title={app?.version ?? undefined}>
                    {app?.version ?? "UI preview"}
                  </span>
                </span>
                <strong className="text-title-l font-semibold">{item.title}</strong>
                <span className="text-body-m text-on-surface-variant">{item.description}</span>
              </Link>
            );
          })}
        </div>
      </section>

      {platform.length > 0 && (
        <section className="mt-12" aria-labelledby="docs-platform-heading">
          <h2 className="text-title-l font-medium" id="docs-platform-heading">Platform</h2>
          <p className="mt-1 mb-4 max-w-[65ch] text-body-m text-on-surface-variant">
            The shared background service the apps run on. You don&apos;t need to read this to use the apps;
            it&apos;s for developers and anyone curious about how things work underneath.
          </p>
          <div className="grid gap-3">
            {platform.map((item) => {
              const app = appBySlug(item.slug);
              return (
                <Link
                  key={item.slug}
                  className="state-layer flex flex-wrap items-center gap-4 rounded-xl p-4 no-underline inset-ring inset-ring-outline-variant"
                  href={docHref(item.slug, "index")}
                >
                  <CollectionMark slug={item.slug} size={40} />
                  <span className="grid min-w-[min(100%,14rem)] flex-1 gap-0.5">
                    <strong className="text-title-m font-semibold">{item.title}</strong>
                    <span className="text-body-m text-on-surface-variant">{item.description}</span>
                  </span>
                  {app && (
                    <span className="flex items-center gap-3">
                      <StageBadge stage={app.stage} />
                      {app.version && <span className="font-mono text-label-m text-on-surface-variant">{app.version}</span>}
                    </span>
                  )}
                  <Icon name="code" className="size-6 text-on-surface-variant" />
                </Link>
              );
            })}
          </div>
        </section>
      )}
    </div>
  );
}
