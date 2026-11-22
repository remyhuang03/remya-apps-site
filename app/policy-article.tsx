import type { ReactNode } from "react";

export function PolicyArticle({ children }: { children: ReactNode }) {
  return (
    <article className="max-w-[68ch] py-[clamp(2.5rem,7vw,5rem)] text-body-l text-on-surface-variant [&_a]:text-primary [&_code]:rounded-xs [&_code]:bg-surface-container-high [&_code]:px-1.5 [&_code]:py-0.5 [&_code]:text-body-m [&>h1]:mbe-8 [&>h1]:text-[clamp(2.5rem,6vw,4rem)] [&>h1]:leading-[1.05] [&>h1]:font-semibold [&>h1]:tracking-[-0.02em] [&>h1]:text-on-surface [&>h2]:mbs-10 [&>h2]:mbe-3 [&>h2]:text-headline-s [&>h2]:font-semibold [&>h2]:text-on-surface [&>p+p]:mbs-4">
      {children}
    </article>
  );
}
