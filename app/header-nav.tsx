"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

export function HeaderNav() {
  const pathname = usePathname();
  const isDocs = pathname === "/docs" || pathname.startsWith("/docs/");

  return (
    <nav className="site-nav [@media(width<=620px)]:col-span-full [@media(width<=620px)]:row-start-2 [@media(width<=620px)]:gap-x-[0.9rem] [@media(width<=620px)]:gap-y-[0.4rem] [@media(width<=510px)]:text-[0.8rem]" aria-label="Main">
      <Link href="/#apps">Apps</Link>
      <Link href="/#install">Download</Link>
      <Link
        href="/docs"
        aria-current={isDocs ? "page" : undefined}
        className="aria-[current=page]:font-bold aria-[current=page]:text-ink aria-[current=page]:underline aria-[current=page]:decoration-accent-line aria-[current=page]:decoration-2 forced-colors:aria-[current=page]:decoration-[Highlight]"
      >
        Docs
      </Link>
    </nav>
  );
}
