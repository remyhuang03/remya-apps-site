"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

export function HeaderNav() {
  const pathname = usePathname();
  const isDocs = pathname === "/docs" || pathname.startsWith("/docs/");

  const item = "state-layer inline-flex h-10 items-center rounded-full px-4 text-label-l font-medium text-on-surface-variant no-underline transition-colors aria-[current=page]:bg-secondary-container aria-[current=page]:text-on-secondary-container forced-colors:aria-[current=page]:outline-2";

  return (
    <nav className="flex items-center gap-1 max-[640px]:col-span-full max-[640px]:row-start-2 max-[640px]:-mx-2 max-[640px]:pb-2" aria-label="Main">
      <Link className={item} href="/#apps">Apps</Link>
      <Link className={item} href="/#install">Install</Link>
      <Link className={item} href="/docs" aria-current={isDocs ? "page" : undefined}>Docs</Link>
    </nav>
  );
}
