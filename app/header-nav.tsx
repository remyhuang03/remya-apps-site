"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

export function HeaderNav() {
  const pathname = usePathname();
  const isDocs = pathname === "/docs" || pathname.startsWith("/docs/");

  return (
    <nav className="header-nav" aria-label="Main">
      <Link href="/#apps">Apps</Link>
      <Link href="/#install">Download</Link>
      <Link href="/docs" aria-current={isDocs ? "page" : undefined}>
        Docs
      </Link>
    </nav>
  );
}
