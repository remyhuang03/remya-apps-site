import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { allDocs, navPages } from "../docs-data";
import { DocsEnhancements } from "../docs-ui";
import "../typst.css";

type Props = { params: Promise<{ slug: string }> };
export const dynamicParams = false;
export function generateStaticParams() {
  return navPages.map((page) => ({ slug: page.slug }));
}
export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { slug } = await params;
  const page = navPages.find((item) => item.slug === slug);
  return page ? { title: page.title, description: page.description } : {};
}

const paginationLinkClass =
  "flex flex-col gap-[0.2rem] rounded-[0.65rem] border border-line px-4 py-[0.8rem] no-underline hover:border-muted";

export default async function DocsPage({ params }: Props) {
  const { slug } = await params;
  const page = allDocs().find((item) => item.slug === slug);
  if (!page) notFound();
  const index = navPages.findIndex((item) => item.slug === slug);
  const previous = navPages[index - 1];
  const next = navPages[index + 1];
  const tocHeadings = page.headings.filter((heading) => heading.level === 2 || heading.level === 3);

  return (
    <>
      <nav className="mt-6 mb-[1.3rem] flex flex-wrap items-center gap-[0.55rem] text-[0.79rem] text-muted" aria-label="Breadcrumb">
        <Link className="no-underline hover:text-ink" href="/docs">Docs</Link>
        <span aria-hidden="true">/</span>
        <span>{page.section}</span>
        <span aria-hidden="true">/</span>
        <span aria-current="page">{page.title}</span>
      </nav>
      <div className="grid grid-cols-[minmax(0,1fr)_11rem] gap-[clamp(1rem,3vw,2.5rem)] [@media(width<=1050px)]:grid-cols-1">
        <article className="min-w-0 max-w-[75ch] leading-[1.72]">
          {/* Only repository-owned .typ files are compiled: never pass untrusted HTML here. */}
          <div className="docs-typst-content" dangerouslySetInnerHTML={{ __html: page.html }} />
          <DocsEnhancements key={slug} />
          <nav className="mt-12 grid grid-cols-[1fr_1fr] gap-[0.8rem] border-t border-line pt-6 [@media(width<=570px)]:gap-[0.45rem]" aria-label="Documentation pages">
            {previous ? (
              <Link className={paginationLinkClass} href={"/docs/" + previous.slug}>
                <small className="text-muted">← Previous</small><strong>{previous.title}</strong>
              </Link>
            ) : <span />}
            {next ? (
              <Link className={`${paginationLinkClass} text-end`} href={"/docs/" + next.slug}>
                <small className="text-muted">Next →</small><strong>{next.title}</strong>
              </Link>
            ) : <span />}
          </nav>
        </article>
        {tocHeadings.length > 0 && (
          <aside className="sticky top-8 max-h-[80vh] self-start overflow-y-auto py-[0.15rem] [@media(width<=1050px)]:hidden" aria-label="On this page">
            <p className="mb-[0.6rem] text-[0.75rem] font-[730] text-muted">On this page</p>
            <nav className="grid gap-[0.2rem] border-s border-line">
              {tocHeadings.map((heading) => (
                <a
                  key={heading.id}
                  className="px-[0.65rem] py-1 text-[0.78rem]/[1.4] text-muted no-underline hover:border-s-2 hover:border-accent hover:text-ink data-[level=3]:ps-[1.3rem]"
                  data-level={heading.level}
                  href={"#" + heading.id}
                >
                  {heading.title}
                </a>
              ))}
            </nav>
          </aside>
        )}
      </div>
    </>
  );
}
