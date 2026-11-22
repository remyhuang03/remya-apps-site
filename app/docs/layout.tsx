import type { ReactNode } from "react";
import Link from "next/link";
import { docsSearchIndex, navPages } from "./docs-data";
import { DocsNavigation, DocsSearch } from "./docs-ui";

export default function DocsLayout({ children }: { children: ReactNode }) {
  const sections = [...new Set(navPages.map((page) => page.section))];
  return (
    <div className="grid min-h-[72vh] grid-cols-[12.75rem_minmax(0,1fr)] gap-[clamp(1.5rem,3vw,3.5rem)] [@media(width<=760px)]:block">
      <aside
        className="sticky top-0 max-h-screen self-start overflow-y-auto border-e border-line py-8 [@media(width<=760px)]:static [@media(width<=760px)]:max-h-none [@media(width<=760px)]:border-e-0 [@media(width<=760px)]:border-b [@media(width<=760px)]:pt-4 [@media(width<=760px)]:pb-2"
        aria-label="Documentation navigation"
      >
        <Link className="mb-[1.6rem] block font-[780] tracking-[-0.04em] no-underline [@media(width<=760px)]:mb-[0.65rem]" href="/docs">
          Documentation
        </Link>
        <DocsNavigation sections={sections} pages={navPages} />
      </aside>
      <div className="min-w-0 pb-14">
        <div className="flex items-center justify-between gap-[0.7rem] border-b border-line py-[1.3rem] [@media(width<=760px)]:py-[0.9rem]">
          <span className="text-[0.8rem] font-bold text-muted">Remy&apos;a Docs</span>
          <DocsSearch documents={docsSearchIndex()} />
        </div>
        {children}
      </div>
    </div>
  );
}
