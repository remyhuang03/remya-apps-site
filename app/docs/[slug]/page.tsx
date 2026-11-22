import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { allDocs, navPages } from "../docs-data";
import { DocsEnhancements } from "../docs-ui";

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
      <nav className="docs-breadcrumb" aria-label="Breadcrumb">
        <Link href="/docs">Docs</Link>
        <span aria-hidden="true">/</span>
        <span>{page.section}</span>
        <span aria-hidden="true">/</span>
        <span aria-current="page">{page.title}</span>
      </nav>
      <div className="docs-page-grid">
        <article className="docs-article">
          {/* Only repository-owned .typ files are compiled: never pass untrusted HTML here. */}
          <div className="docs-typst-content" dangerouslySetInnerHTML={{ __html: page.html }} />
          <DocsEnhancements key={slug} />
          <nav className="docs-pagination" aria-label="Documentation pages">
            {previous ? (
              <Link href={"/docs/" + previous.slug}>
                <small>← Previous</small><strong>{previous.title}</strong>
              </Link>
            ) : <span />}
            {next ? (
              <Link href={"/docs/" + next.slug}>
                <small>Next →</small><strong>{next.title}</strong>
              </Link>
            ) : <span />}
          </nav>
        </article>
        {tocHeadings.length > 0 && (
          <aside className="docs-toc" aria-label="On this page">
            <p>On this page</p>
            <nav>
              {tocHeadings.map((heading) => (
                <a key={heading.id} data-level={heading.level} href={"#" + heading.id}>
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
