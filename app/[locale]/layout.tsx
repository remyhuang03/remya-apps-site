import type { Metadata } from "next";
import { notFound } from "next/navigation";
import type { ReactNode } from "react";
import {
  getMessages,
  isNonDefaultLocale,
  NON_DEFAULT_LOCALES,
} from "../i18n";
import { SiteShell } from "../site-shell";

export const dynamicParams = false;

export function generateStaticParams() {
  return NON_DEFAULT_LOCALES.map((locale) => ({ locale }));
}

type Params = { params: Promise<{ locale: string }> };

export async function generateMetadata({ params }: Params): Promise<Metadata> {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) return {};
  const t = getMessages(locale);
  return {
    metadataBase: new URL("https://apps.remya.top"),
    title: { default: t.meta.siteName, template: t.meta.titleTemplate },
    description: t.meta.siteDescription,
    icons: { icon: { url: "/art/world.svg", type: "image/svg+xml" } },
  };
}

export default async function LocalizedRootLayout({
  children,
  params,
}: {
  children: ReactNode;
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  if (!isNonDefaultLocale(locale)) notFound();
  return <SiteShell locale={locale}>{children}</SiteShell>;
}
