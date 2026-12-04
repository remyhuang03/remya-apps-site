# Remy'a Apps website

The public homepage and Google OAuth policy pages are hosted at
[apps.remya.top](https://apps.remya.top). The site is a static Next.js export
served by an unprivileged NGINX container. Google authorization runs on the
desktop in Remy'a Core.

## Develop locally

Use Node.js 24 and the pnpm version from `package.json`.

```sh
pnpm install --frozen-lockfile
pnpm dev
```

The development server serves `/`, `/privacy`, `/terms`, and `/docs` at
`http://localhost:3000`. In production NGINX permanently redirects the old
single-page docs URLs (`/changelog`, `/roadmap`, `/docs/changelog`,
`/docs/roadmap`, and `/docs/getting-started`) into the current collections. Retired
roadmap pages redirect to release notes or the app changelog. The former
component reference URLs redirect to `/docs/start`.

```sh
docker build -t remya-apps-site .
docker run --rm -p 127.0.0.1:3000:3000 remya-apps-site
```

## Deploy

GitHub Actions builds and checks the container on pull requests and pushes to
`main`. On `main` it publishes the tested image to GitHub Container Registry
and sends its digest over SSH to the server's deployment command. See the
[server setup](deploy/README.md) for the host files and Actions credentials.

## Artwork and typography

The site uses the supplied Remy'a Apps brand mark and artwork from the
Remy'a app repositories. The monochrome desktop wallpaper was generated with
ImageGen. The [asset notice](public/notices/remya-assets.txt) is included
with the site. Text uses Google Sans Flex (SIL Open Font License 1.1), which
`next/font` downloads at build time and self-hosts.

## Typst documentation

User documentation is authored in Typst and published at
[apps.remya.top/docs](https://apps.remya.top/docs). Docs are split into
collections, each a small standalone doc site: `start` (suite-wide guide and
release notes), one per app (`bar`, `screen-capture`, `launcher`,
`settings`, `screen-locker`) and `core` (the shared platform service).
`docs/manifest.json` lists the collections; each
`docs/content/<collection>/pages.json` lists its pages in a **Guide** group
(`audience: "user"`, plain language, no implementation jargon) and a
**For developers** group (`audience: "developer"`: CLI, D-Bus, files,
internals). Pages are served at `/docs/<collection>/<page>`, with `index` at
`/docs/<collection>`.

`docs/apps.json` is the single source of truth for app stages, current versions,
release dates, Core requirements, AUR package names, release archives, and
release history—shared by the homepage (`app/apps-data.ts`) and Typst helpers
(`docs/components.typ`).

**Requirements:** Typst 0.15.1 or newer (experimental HTML export),
Node.js 24 and the pinned pnpm version. On Arch Linux:

```fish
sudo pacman -S typst nodejs pnpm
pnpm install --frozen-lockfile
pnpm dev
```

The dev command compiles Typst sources before starting Next.js. After
editing a `.typ` file while developing, run `pnpm docs:build` in another
terminal and refresh. `pnpm build` always recompiles all documentation.
The Docker build obtains Typst 0.15.1 from the official container image.

### Add a page

1. Create `docs/content/<collection>/<page>.typ` and start with `#import "/components.typ": *`. Use lowercase kebab-case for file names and slugs.
2. Start the document with `#title[...]` (which emits `<h1>` in Typst 0.15 HTML export) and use `=` (`<h2>`) and `==` (`<h3>`) headings so the build extracts anchors and populates the right-hand table of contents.
3. Add the page to the appropriate group in `docs/content/<collection>/pages.json` with a unique `slug`, `file`, `title`, and `description`. Each collection needs an `index` page.
4. Run `pnpm docs:build` and `pnpm build`.

### Docs components

Import [`docs/components.typ`](docs/components.typ) in a Typst page to use these
shared helpers.

| Write in Typst | Use for |
| --- | --- |
| `#note[...]`, `#tip[...]`, `#warning[...]` | Context, optional suggestions, and actions that need extra care. |
| `#badge("beta", "Beta")` | App stage. The supported stages are `beta`, `dev`, `preview`, and `release`. |
| `#release-date("2026-11-27")` | Release dates in changelog headings. |
| `#kbd("Ctrl") + #kbd("K")` | Keyboard shortcuts, such as opening documentation search. |
| `#app-meta("bar")` | Stage, version, license, AUR packages, and download links on an app's Install page. |
| `#release-table()` | Suite-wide versions and downloads from `docs/apps.json`. |
| `#table(...)` | Structured comparisons or reference data. |

A normal Typst code block or `#raw(..., block: true)` gets a copy button
automatically. Use tabs for alternative instructions:

```typst
#tabs(
  tab("paru", [
    #raw("paru -S remya-bar-bin", block: true, lang: "fish")
  ]),
  tab("yay", [
    #raw("yay -S remya-bar-bin", block: true, lang: "fish")
  ]),
)
```

The website enhances the panels as accessible tabs. All panels remain readable
without JavaScript.

### Architecture and tradeoffs

`scripts/build-docs.mjs` uses `typst compile --features html` on every
manifest entry, extracts semantic HTML from the standalone document, adds
heading anchors, and writes `docs/.generated/pages.json`. Next.js generates
static `/docs/<slug>` routes, while TypeScript enhances code blocks with copy
buttons, tabs, keyboard-scrollable `.docs-table-wrap` table regions, and a
native modal `<dialog>` `Ctrl+K` full-text search.

The initial corpus uses per-page HTML export rather than bundle export
because Next.js already owns routing, styling and deployment. This follows
Typst's separation of content and site infrastructure, not its exact build
implementation. Only compile trusted repository-owned Typst sources: the
resulting HTML is inserted directly into the site.

**Limitations:** HTML export is experimental; PDF-only layout constructs
may not become semantic HTML. Styling lives in `app/docs/typst.css`.
Cross-page label resolution is not provided; use explicit `/docs/<slug>`
links. For a much larger corpus, replace the lightweight search index with
Pagefind or another static indexer.

References: [Typst official docs sources](https://github.com/typst/typst/tree/main/docs),
[Typst HTML export](https://typst.app/docs/reference/html/).
