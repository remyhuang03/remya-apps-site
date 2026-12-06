<!-- BEGIN:nextjs-agent-rules -->

## This is NOT the Next.js you know

This version has breaking changes — APIs, conventions, and file structure may all differ from your training data. Read the relevant guide in `node_modules/next/dist/docs/` (resolved from this file's directory; in monorepos the `next` package may not be visible from the repo root) before writing any code. Heed deprecation notices.

This block is written and re-added by `next dev` — verify at `node_modules/next/dist/server/lib/generate-agent-files.js`. Removing it from a diff only re-creates the uncommitted change; committing it with your work keeps the tree clean.

<!-- END:nextjs-agent-rules -->

## Documentation languages

English (`docs/content/`, `docs/manifest.json`, and `docs/apps.json`) is the source of truth for documentation structure and content.

- During releases and routine documentation updates, update and commit only the English pages. Leave `docs/i18n/` unchanged unless the user explicitly asks for translations.
- Translations under `docs/i18n/<locale>/` are maintained and committed separately. Each translated page records the `sourceHash` of the English page it was translated from; the site automatically falls back to English for untranslated pages and displays a notice on outdated or untranslated pages.
- Use `pnpm docs:i18n` (`status`, `diff`, `mark`) when updating translations so `sourceHash` stays accurate.

## Retired routes

Let retired URLs return HTTP 404. Update internal links when a page moves and omit compatibility redirects or aliases for its old URLs.
