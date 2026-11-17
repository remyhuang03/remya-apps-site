import type { Metadata } from "next";
import Link from "next/link";
import "./globals.css";

export const metadata: Metadata = {
  metadataBase: new URL("https://apps.remya.top"),
  title: { default: "Remy'a Apps", template: "%s | Remy'a Apps" },
  description: "Desktop apps for Linux and Hyprland.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en">
      <body>
        <a className="skip-link" href="#main">Skip to content</a>
        <header className="site-header">
          <Link className="wordmark" href="/">Remy&apos;a Apps</Link>
        </header>
        <main id="main" tabIndex={-1}>{children}</main>
        <footer className="site-footer">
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
