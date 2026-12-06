#!/usr/bin/env node
// Translation maintenance for the Typst documentation.
//
//   pnpm docs:i18n [status] [--locale=<locale>] [--strict]
//   pnpm docs:i18n diff <locale> <collection>/<page>
//   pnpm docs:i18n mark <locale> <collection>[/<page>]...
//
// `status` lists outdated and untranslated pages. `diff` shows the English
// changes made since a page was translated (requires the Git history).
// `mark` records that a translation matches the current English source.
import { execFileSync } from "node:child_process";
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import {
  TRANSLATION_LOCALES,
  englishPageAt,
  localePagesPath,
  pagesOf,
  readEnglishDocs,
  readTranslation,
  repoPath,
  root,
} from "./docs-sources.mjs";

const USAGE = `Usage:
  pnpm docs:i18n [status] [--locale=<locale>] [--strict]
  pnpm docs:i18n diff <locale> <collection>/<page>
  pnpm docs:i18n mark <locale> <collection>[/<page>]...

Locales: ${TRANSLATION_LOCALES.join(", ")}`;

class UsageError extends Error {}

function requireLocale(locale) {
  if (!TRANSLATION_LOCALES.includes(locale)) {
    throw new UsageError(`Unknown translation locale: ${locale ?? "(none)"}`);
  }
  return locale;
}

function findPages(translation, target) {
  const [collectionSlug, pageSlug, extra] = (target ?? "").split("/");
  const collection = translation.collections.find((item) => item.slug === collectionSlug);
  if (!collection || extra !== undefined) throw new UsageError(`Unknown docs collection or page: ${target ?? "(none)"}`);
  const pages = pagesOf(collection);
  if (pageSlug === undefined) return pages.map((page) => ({ collection, page }));
  const page = pages.find((item) => item.slug === pageSlug);
  if (!page) throw new UsageError(`Unknown docs page: ${target}`);
  return [{ collection, page }];
}

function status(args) {
  const strict = args.includes("--strict");
  const localeArg = args.find((arg) => arg.startsWith("--locale="))?.slice("--locale=".length);
  const unknown = args.filter((arg) => arg !== "--strict" && !arg.startsWith("--locale="));
  if (unknown.length > 0) throw new UsageError(`Unexpected arguments: ${unknown.join(" ")}`);
  const locales = localeArg ? [requireLocale(localeArg)] : TRANSLATION_LOCALES;
  const english = readEnglishDocs();
  let attention = 0;

  for (const locale of locales) {
    const translation = readTranslation(locale, english);
    const entries = translation.collections.flatMap((collection) =>
      pagesOf(collection).map((page) => ({ path: `${collection.slug}/${page.slug}`, status: page.status })),
    );
    const count = (value) => entries.filter((entry) => entry.status === value).length;
    console.log(`${locale}: ${count("current")} current, ${count("outdated")} outdated, ${count("missing")} untranslated`);
    for (const entry of entries) {
      if (entry.status !== "current") console.log(`  ${entry.status.padEnd(8)}  ${entry.path}`);
    }
    for (const issue of translation.issues) console.log(`  warning   ${issue}`);
    attention += entries.length - count("current") + translation.issues.length;
  }
  if (attention > 0) {
    console.log(`\nShow English changes with "pnpm docs:i18n diff <locale> <collection>/<page>".`);
    console.log(`After updating a translation, run "pnpm docs:i18n mark <locale> <collection>/<page>".`);
  }
  if (strict && attention > 0) process.exitCode = 1;
}

function mark([locale, ...targets]) {
  requireLocale(locale);
  if (targets.length === 0) throw new UsageError("Name at least one <collection> or <collection>/<page> to mark.");
  const translation = readTranslation(locale, readEnglishDocs());
  const updates = new Map();

  for (const target of targets) {
    const singlePage = target.includes("/");
    for (const { collection, page } of findPages(translation, target)) {
      if (page.status === "missing") {
        if (singlePage) {
          throw new UsageError(
            `${locale}/${collection.slug}/${page.slug} needs ${page.file} and a title and description in ${repoPath(localePagesPath(locale, collection.slug))}.`,
          );
        }
        console.log(`skip      ${locale}/${collection.slug}/${page.slug} (untranslated)`);
        continue;
      }
      const path = localePagesPath(locale, collection.slug);
      if (!updates.has(path)) updates.set(path, JSON.parse(readFileSync(path, "utf8")));
      updates.get(path).pages[page.slug].sourceHash = page.english.hash;
      console.log(`${page.status === "current" ? "unchanged" : "marked   "} ${locale}/${collection.slug}/${page.slug}`);
    }
  }
  for (const [path, data] of updates) writeFileSync(path, JSON.stringify(data, null, 2) + "\n");
}

const git = (args) => execFileSync("git", args, { cwd: root, encoding: "utf8", stdio: ["ignore", "pipe", "pipe"] });

function gitText(revision, path) {
  try {
    return git(["show", `${revision}:${path}`]);
  } catch {
    return undefined;
  }
}

function diff([locale, target, ...rest]) {
  requireLocale(locale);
  if (rest.length > 0 || !target?.includes("/")) throw new UsageError("Name exactly one <collection>/<page>.");
  const [{ collection, page }] = findPages(readTranslation(locale, readEnglishDocs()), target);
  const label = `${locale}/${collection.slug}/${page.slug}`;
  if (page.status === "current") return console.log(`${label} is up to date.`);
  if (page.status === "missing") return console.log(`${label} is untranslated; translate the whole English page.`);

  const recorded = JSON.parse(readFileSync(localePagesPath(locale, collection.slug), "utf8")).pages[page.slug].sourceHash;
  const englishPaths = [`docs/content/${collection.slug}/pages.json`, `docs/content/${collection.slug}/${page.file}`];
  if (!existsSync(join(root, ".git"))) throw new Error("diff needs the Git history of this checkout.");
  const revisions = git(["log", "--format=%H", "--", ...englishPaths]).split("\n").filter(Boolean);
  const base = revisions.find(
    (revision) => englishPageAt((path) => gitText(revision, path), collection.slug, page.slug)?.hash === recorded,
  );
  if (!base) {
    console.log(`${label}: no English revision matches the recorded source; review the whole page against English.`);
    return;
  }
  const before = englishPageAt((path) => gitText(base, path), collection.slug, page.slug);
  console.log(`${label} was translated from ${base.slice(0, 12)}.`);
  for (const field of ["title", "description"]) {
    if (before[field] !== page.english[field]) {
      console.log(`English ${field}: ${JSON.stringify(before[field])} -> ${JSON.stringify(page.english[field])}`);
    }
  }
  process.stdout.write(git(["diff", base, "--", englishPaths[1]]));
}

const [command = "status", ...args] = process.argv.slice(2);
try {
  if (["help", "-h", "--help"].includes(command)) console.log(USAGE);
  else if (command === "status" || command.startsWith("--")) status(command === "status" ? args : [command, ...args]);
  else if (command === "mark") mark(args);
  else if (command === "diff") diff(args);
  else throw new UsageError(`Unknown command: ${command}`);
} catch (error) {
  if (!(error instanceof UsageError)) throw error;
  console.error(`${error.message}\n\n${USAGE}`);
  process.exitCode = 2;
}
