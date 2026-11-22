import type { Metadata } from "next";
import localFont from "next/font/local";
import Image from "next/image";
import Link from "next/link";
import { HeaderNav } from "./header-nav";
import { ThemeControl } from "./theme-control";
import "./globals.css";

const inter = localFont({
  src: "./fonts/inter-latin.woff2",
  display: "swap",
  weight: "100 900",
  variable: "--font-inter",
});

export const metadata: Metadata = {
  metadataBase: new URL("https://apps.remya.top"),
  title: { default: "Remy'a Apps", template: "%s | Remy'a Apps" },
  description: "Desktop apps for Linux and Hyprland.",
  icons: { icon: { url: "/art/world.svg", type: "image/svg+xml" } },
};

// Apply a stored override before first paint on every statically exported page.
const restoreTheme = `try {
  const theme = localStorage.getItem("remya-theme");
  if (theme === "light" || theme === "dark") {
    document.documentElement.dataset.theme = theme;
    document.querySelector('meta[name="color-scheme"]').content = theme;
  }
} catch {}`;

const brandClass = "inline-flex items-center gap-[0.65rem] justify-self-start font-[750] tracking-[-0.045em] no-underline whitespace-nowrap";

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en" className={inter.variable} suppressHydrationWarning>
      <head>
        <meta name="color-scheme" content="light dark" suppressHydrationWarning />
        <script dangerouslySetInnerHTML={{ __html: restoreTheme }} />
      </head>
      <body className="m-0 flex min-h-screen flex-col bg-paper font-sans text-base/[1.6] text-ink">
        <a className="absolute inset-bs-2 start-gutter z-[2] -translate-y-[200%] bg-panel px-4 py-2 focus:translate-y-0" href="#main">
          Skip to content
        </a>
        <header className="border-be border-line">
          <div className="shell grid min-h-18 grid-cols-[1fr_auto_1fr] items-center gap-5 [@media(width<=620px)]:grid-cols-[1fr_auto] [@media(width<=620px)]:gap-x-[0.4rem] [@media(width<=620px)]:gap-y-0 [@media(width<=620px)]:pbs-[0.44rem]">
            <Link className={`${brandClass} [@media(width<=510px)]:gap-[0.35rem] [@media(width<=510px)]:text-sm/[1.6]`} href="/">
              <Image className="block size-9 flex-none [@media(width<=510px)]:size-[1.85rem]" src="/art/world.svg" alt="" width={36} height={36} unoptimized />
              <span>Remy&apos;a Apps</span>
            </Link>
            <HeaderNav />
            <ThemeControl />
          </div>
        </header>
        <main id="main" className="shell flex-1" tabIndex={-1}>{children}</main>
        <footer className="shell flex flex-wrap items-center justify-between gap-x-6 gap-y-1 border-bs border-line py-[0.95rem]">
          <Link className={brandClass} href="/">Remy&apos;a Apps</Link>
          <nav className="site-nav" aria-label="Support and policies">
            <Link href="/privacy">Privacy policy</Link>
            <Link href="/terms">Terms of service</Link>
            <a href="mailto:me@remya.top">Contact</a>
          </nav>
        </footer>
      </body>
    </html>
  );
}
