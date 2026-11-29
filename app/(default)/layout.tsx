import type { Metadata } from "next";
import type { ReactNode } from "react";
import { DEFAULT_LOCALE, getMessages } from "../i18n";
import { SiteShell } from "../site-shell";

const t = getMessages(DEFAULT_LOCALE);

export const metadata: Metadata = {
  metadataBase: new URL("https://apps.remya.top"),
  title: { default: t.meta.siteName, template: t.meta.titleTemplate },
  description: t.meta.siteDescription,
  icons: { icon: { url: "/art/world.svg", type: "image/svg+xml" } },
};

export default function DefaultRootLayout({
  children,
}: {
  children: ReactNode;
}) {
  return <SiteShell locale={DEFAULT_LOCALE}>{children}</SiteShell>;
}
