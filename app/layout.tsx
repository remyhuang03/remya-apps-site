import type { Metadata } from "next";
import { Google_Sans_Flex } from "next/font/google";
import Image from "next/image";
import Link from "next/link";
import { HeaderNav } from "./header-nav";
import { ThemeControl } from "./theme-control";
import "./globals.css";

// M3 Expressive brand face; next/font self-hosts it, so visitors never contact Google.
const brandFont = Google_Sans_Flex({
  subsets: ["latin"],
  axes: ["ROND", "wdth"],
  display: "swap",
  variable: "--font-brand",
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

const brandClass = "inline-flex items-center gap-3 justify-self-start text-title-l font-semibold no-underline whitespace-nowrap";

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en" className={brandFont.variable} suppressHydrationWarning>
      <head>
        <meta name="color-scheme" content="light dark" suppressHydrationWarning />
        <script dangerouslySetInnerHTML={{ __html: restoreTheme }} />
      </head>
      <body className="m-0 flex min-h-screen flex-col bg-surface font-sans text-body-l text-on-surface">
        <a className="btn btn-filled absolute start-4 top-2 z-10 -translate-y-[200%] focus:translate-y-0" href="#main">
          Skip to content
        </a>
        <header className="sticky top-0 z-5 bg-surface/90 backdrop-blur-md">
          <div className="shell grid min-h-16 grid-cols-[1fr_auto_1fr] items-center gap-4 max-[640px]:grid-cols-[1fr_auto] max-[640px]:pt-2">
            <Link className={`${brandClass} max-[480px]:text-title-m`} href="/">
              <Image className="block size-9 flex-none" src="/art/world.svg" alt="" width={36} height={36} unoptimized />
              <span>Remy&apos;a Apps</span>
            </Link>
            <HeaderNav />
            <ThemeControl />
          </div>
        </header>
        <main id="main" className="shell flex-1" tabIndex={-1}>{children}</main>
        <footer className="mt-16 bg-surface-container-low">
          <div className="shell flex flex-wrap items-center justify-between gap-x-6 gap-y-2 py-6 text-body-m text-on-surface-variant">
            <p>&copy; Remy&apos;a Apps · Made for Hyprland</p>
            <nav className="flex flex-wrap gap-1" aria-label="Support and policies">
              <Link className="btn btn-text text-on-surface-variant" href="/privacy">Privacy policy</Link>
              <Link className="btn btn-text text-on-surface-variant" href="/terms">Terms of service</Link>
              <a className="btn btn-text text-on-surface-variant" href="mailto:me@remya.top">Contact</a>
            </nav>
          </div>
        </footer>
      </body>
    </html>
  );
}
