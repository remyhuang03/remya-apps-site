export const DEFAULT_LOCALE = "en" as const;

export const NON_DEFAULT_LOCALES = [
  "zh-CN",
  "zh-TW",
  "ru",
  "de",
  "es",
  "ja",
] as const;

export const LOCALE_CODES = [DEFAULT_LOCALE, ...NON_DEFAULT_LOCALES] as const;

export type NonDefaultLocale = (typeof NON_DEFAULT_LOCALES)[number];
export type Locale = (typeof LOCALE_CODES)[number];

export type LocaleMeta = {
  code: Locale;
  label: string;
  shortLabel: string;
  htmlLang: string;
};

export const LOCALES: Record<Locale, LocaleMeta> = {
  en: { code: "en", label: "English", shortLabel: "EN", htmlLang: "en" },
  "zh-CN": { code: "zh-CN", label: "简体中文", shortLabel: "简", htmlLang: "zh-CN" },
  "zh-TW": { code: "zh-TW", label: "繁體中文", shortLabel: "繁", htmlLang: "zh-TW" },
  ru: { code: "ru", label: "Русский", shortLabel: "RU", htmlLang: "ru" },
  de: { code: "de", label: "Deutsch", shortLabel: "DE", htmlLang: "de" },
  es: { code: "es", label: "Español", shortLabel: "ES", htmlLang: "es" },
  ja: { code: "ja", label: "日本語", shortLabel: "JA", htmlLang: "ja" },
};

export const LOCALE_LIST: LocaleMeta[] = LOCALE_CODES.map((code) => LOCALES[code]);

export function isLocale(value: string): value is Locale {
  return (LOCALE_CODES as readonly string[]).includes(value);
}

export function isNonDefaultLocale(value: string): value is NonDefaultLocale {
  return (NON_DEFAULT_LOCALES as readonly string[]).includes(value);
}

export function localePrefix(locale: Locale): string {
  return locale === DEFAULT_LOCALE ? "" : `/${locale}`;
}

export function localizeHref(locale: Locale, path: string): string {
  const prefix = localePrefix(locale);
  if (!path.startsWith("/")) return path;
  if (path === "/") return prefix || "/";
  if (path.startsWith("/#")) return (prefix || "/") + path.slice(1);
  return prefix + path;
}

export function stripLocale(pathname: string): string {
  const normalized = pathname || "/";
  for (const locale of NON_DEFAULT_LOCALES) {
    if (normalized === `/${locale}` || normalized === `/${locale}/`) return "/";
    if (normalized.startsWith(`/${locale}/`)) {
      return normalized.slice(locale.length + 1);
    }
  }
  return normalized;
}

export function alternateLanguages(path: string): Record<string, string> {
  const entries: [string, string][] = LOCALE_CODES.map((code) => [
    code,
    localizeHref(code, path),
  ]);
  entries.push(["x-default", localizeHref(DEFAULT_LOCALE, path)]);
  return Object.fromEntries(entries);
}
