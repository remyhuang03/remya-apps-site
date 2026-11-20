import type { Metadata } from "next";
import localFont from "next/font/local";
import Image from "next/image";
import Link from "next/link";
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

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en" className={inter.variable} suppressHydrationWarning>
      <head>
        <meta name="color-scheme" content="light dark" suppressHydrationWarning />
        <script dangerouslySetInnerHTML={{ __html: restoreTheme }} />
      </head>
      <body>
        <a className="skip-link" href="#main">Skip to content</a>
        <header className="site-header">
          <div className="shell header-row">
            <Link className="wordmark" href="/">
              <Image className="brand-mark" src="/art/world.svg" alt="" width={36} height={36} unoptimized />
              <span>Remy&apos;a Apps</span>
            </Link>
            <nav className="header-nav" aria-label="Main">
              <Link href="/#apps">Apps</Link>
              <Link href="/#install">Install</Link>
              <Link href="/docs">Docs</Link>
              <Link href="/changelog">Changelog</Link>
              <Link href="/roadmap">Roadmap</Link>
            </nav>
            <ThemeControl />
          </div>
        </header>
        <main id="main" className="shell" tabIndex={-1}>{children}</main>
        <footer className="shell site-footer">
          <Link className="footer-brand" href="/">Remy&apos;a Apps</Link>
          <nav aria-label="Support and policies">
            <Link href="/privacy">Privacy policy</Link>
            <Link href="/terms">Terms of service</Link>
            <a href="mailto:me@remya.top">Contact</a>
          </nav>
        </footer>
      </body>
    </html>
  );
}
