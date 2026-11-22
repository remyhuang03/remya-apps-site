import type { Metadata } from "next";
import Image from "next/image";
import Link from "next/link";
import { appBySlug } from "../apps-data";
import { navPages } from "./docs-data";

export const metadata: Metadata = {
  title: "Documentation",
  description: "Installation, usage guides and references for Remy'a desktop applications.",
};

export default function DocsHome() {
  const sections = [...new Set(navPages.map((page) => page.section))];

  return (
    <div className="docs-overview">
      <p className="docs-eyebrow">Remy&apos;a Docs</p>
      <h1>Documentation</h1>
      <p className="docs-lead">
        Install, configure, and explore Remy&apos;a desktop apps for Linux and Hyprland.
        Every app has its own standalone main documentation page, with Changelog and Roadmap
        included right inside Docs, authored in Typst and published as accessible HTML.
      </p>
      {sections.map((section) => {
        const headingId =
          "docs-section-" +
          section.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
        return (
          <section className="docs-overview-section" key={section} aria-labelledby={headingId}>
            <h2 id={headingId}>{section}</h2>
            <div className="docs-overview-grid">
              {navPages
                .filter((page) => page.section === section)
                .map((page) => {
                  const app = appBySlug(page.slug);
                  return (
                    <Link className="docs-overview-card" key={page.slug} href={"/docs/" + page.slug}>
                      {app ? (
                        <div className="docs-app-card-head">
                          <Image src={app.icon} alt="" width={34} height={34} unoptimized />
                          <span className="stage-badge" data-stage={app.stage.toLowerCase()}>
                            {app.stage}
                          </span>
                          <span className="docs-app-card-version">
                            {app.version ?? "UI preview"}
                          </span>
                        </div>
                      ) : (
                        <>
                          <span className="docs-card-section">{page.section}</span>
                          <span className="docs-card-arrow" aria-hidden="true">→</span>
                        </>
                      )}
                      <strong>{page.title}</strong>
                      <span>{page.description}</span>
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
