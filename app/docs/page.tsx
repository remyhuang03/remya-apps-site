import type { Metadata } from "next";
import Link from "next/link";
import { navPages } from "./docs-data";

export const metadata: Metadata = {
  title: "Documentation",
  description: "Installation, usage guides and references for Remy'a desktop applications.",
};

export default function DocsHome() {
  return (
    <div className="docs-overview">
      <p className="docs-eyebrow">Remy&apos;a Docs</p>
      <h1>Documentation</h1>
      <p className="docs-lead">
        Install, configure, and explore Remy&apos;a desktop apps for Linux and Hyprland.
        Guides are authored in Typst and published as accessible HTML.
      </p>
      <div className="docs-overview-grid">
        {navPages.map((page) => (
          <Link className="docs-overview-card" key={page.slug} href={"/docs/" + page.slug}>
            <span className="docs-card-section">{page.section}</span>
            <strong>{page.title}</strong>
            <span>{page.description}</span>
            <span className="docs-card-arrow" aria-hidden="true">→</span>
          </Link>
        ))}
      </div>
    </div>
  );
}
