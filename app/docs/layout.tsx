import type { ReactNode } from "react";
import Link from "next/link";
import { docsSearchIndex, navPages } from "./docs-data";
import { DocsNavigation, DocsSearch } from "./docs-ui";
import "./docs.css";

export default function DocsLayout({ children }: { children: ReactNode }) {
  const sections = [...new Set(navPages.map((page) => page.section))];
  return (
    <div className="docs-layout">
      <aside className="docs-sidebar" aria-label="Documentation navigation">
        <Link className="docs-sidebar-title" href="/docs">Documentation</Link>
        <DocsNavigation sections={sections} pages={navPages} />
      </aside>
      <div className="docs-content">
        <div className="docs-toolbar">
          <span className="docs-toolbar-caption">Remy&apos;a Docs</span>
          <DocsSearch documents={docsSearchIndex()} />
        </div>
        {children}
      </div>
    </div>
  );
}
