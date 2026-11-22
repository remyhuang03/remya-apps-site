import type { Metadata } from "next";
import Image from "next/image";
import Link from "next/link";
import { appBySlug } from "../apps-data";
import { StageBadge } from "../stage-badge";
import { navPages } from "./docs-data";

export const metadata: Metadata = {
  title: "Documentation",
  description: "Installation, usage guides and references for Remy'a desktop applications.",
};

export default function DocsHome() {
  const sections = [...new Set(navPages.map((page) => page.section))];

  return (
    <div className="py-[clamp(2.5rem,6vw,5rem)] [@media(width<=570px)]:pt-8">
      <p className="text-[0.76rem] font-[750] tracking-[0.12em] text-muted uppercase">Remy&apos;a Docs</p>
      <h1 className="mt-[0.55rem] mb-4 text-[clamp(2.6rem,5vw,4.7rem)]">Documentation</h1>
      <p className="max-w-[61ch] text-[clamp(1rem,1.5vw,1.17rem)] text-muted">
        Install, configure, and explore Remy&apos;a desktop apps for Linux and Hyprland.
        Every app has its own standalone main documentation page, with Changelog and Roadmap
        included right inside Docs, authored in Typst and published as accessible HTML.
      </p>
      {sections.map((section) => {
        const headingId =
          "docs-section-" +
          section.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
        return (
          <section className="mt-[2.2rem]" key={section} aria-labelledby={headingId}>
            <h2 className="mb-[0.9rem] text-[1.25rem]" id={headingId}>{section}</h2>
            <div className="grid grid-cols-2 gap-[0.8rem] [@media(width<=570px)]:grid-cols-1">
              {navPages
                .filter((page) => page.section === section)
                .map((page) => {
                  const app = appBySlug(page.slug);
                  return (
                    <Link
                      className="relative flex min-h-42 flex-col items-start gap-[0.35rem] rounded-[0.9rem] border border-line bg-panel p-5 no-underline hover:border-muted"
                      key={page.slug}
                      href={"/docs/" + page.slug}
                    >
                      {app ? (
                        <div className="mb-[0.35rem] flex w-full flex-wrap items-center gap-[0.55rem]">
                          <Image className="block flex-none rounded-[0.45rem] object-contain" src={app.icon} alt="" width={34} height={34} unoptimized />
                          <StageBadge stage={app.stage} />
                          <span className="ms-auto font-mono text-[0.75rem] text-muted">
                            {app.version ?? "UI preview"}
                          </span>
                        </div>
                      ) : (
                        <>
                          <span className="text-[0.73rem] text-muted">{page.section}</span>
                          <span className="absolute end-5 top-[1.15rem] text-[1.15rem]" aria-hidden="true">→</span>
                        </>
                      )}
                      <strong className="text-[1.1rem] tracking-[-0.03em]">{page.title}</strong>
                      <span className="max-w-[37ch] text-[0.86rem] text-muted">{page.description}</span>
                    </Link>
                  );
                })}
            </div>
          </section>
        );
      })}
    </div>
  );
}
