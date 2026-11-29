import type { Locale } from "./locales";
import type { Messages } from "./types";
import { de } from "./messages/de";
import { en } from "./messages/en";
import { es } from "./messages/es";
import { ja } from "./messages/ja";
import { ru } from "./messages/ru";
import { zhCN } from "./messages/zh-CN";
import { zhTW } from "./messages/zh-TW";

const messagesByLocale: Record<Locale, Messages> = {
  en,
  "zh-CN": zhCN,
  "zh-TW": zhTW,
  ru,
  de,
  es,
  ja,
};

export function getMessages(locale: Locale): Messages {
  return messagesByLocale[locale] ?? en;
}

export type {
  Messages,
  PolicyListItem,
  PolicyParagraphPart,
  PolicySection,
} from "./types";
export * from "./locales";
