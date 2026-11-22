import type { ReactNode } from "react";

export function PolicyArticle({ children }: { children: ReactNode }) {
  return (
    <article className="max-w-[65ch] py-[clamp(2.5rem,7vw,5rem)] text-muted [&_a]:text-ink [&>h1]:mbe-[1.4rem] [&>h1]:text-[clamp(2.4rem,5vw,4rem)] [&>h1]:text-ink [&>h2]:mbs-[1.8rem] [&>h2]:mbe-[0.55rem] [&>h2]:text-[1.35rem] [&>h2]:tracking-[-0.035em] [&>h2]:text-ink [&>p+p]:mbs-3">
      {children}
    </article>
  );
}
