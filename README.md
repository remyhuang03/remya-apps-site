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

The development server serves `/`, `/privacy`, and `/terms` at
`http://localhost:3000`.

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
ImageGen. The [asset notice](public/notices/remya-assets.txt) and the
[Inter font license](public/notices/inter-OFL.txt) are included with the site.

## Typst documentation

User documentation is authored in Typst and published at
[apps.remya.top/docs](https://apps.remya.top/docs). The existing Next.js
static export owns the pages, navigation and deployment.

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

1. Create `docs/content/my-page.typ` and import `../components.typ`.
2. Add a unique `slug`, `file`, `title`, `section`, `description` to `docs/manifest.json`.
3. Run `pnpm docs:build` and `pnpm build`.

Use ordinary Typst headings and fenced code. The frontend adds heading
anchors, TOC navigation, and copy buttons. Shared `docs/components.typ`
provides `#note[...]`, `#tip[...]`, `#warning[...]`, `#kbd("Ctrl")`, and
`#tabs(tab("A", [...]), tab("B", [...]))`. See `/docs/components` for examples.

### Architecture and tradeoffs

`scripts/build-docs.mjs` uses `typst compile --features html` on every
manifest entry, extracts semantic HTML from the standalone document, adds
heading anchors, and writes `docs/.generated/pages.json`. Next.js generates
static `/docs/<slug>` routes, while TypeScript handles copy buttons, tabs
and local Ctrl+K full-text search.

The initial corpus uses per-page HTML export rather than bundle export
because Next.js already owns routing, styling and deployment. This follows
Typst's separation of content and site infrastructure, not its exact build
implementation. Only compile trusted repository-owned Typst sources: the
resulting HTML is inserted directly into the site.

**Limitations:** HTML export is experimental; PDF-only layout constructs
may not become semantic HTML. Styling lives in `app/docs/docs.css`.
Cross-page label resolution is not provided; use explicit `/docs/<slug>`
links. For a much larger corpus, replace the lightweight search index with
Pagefind or another static indexer.

References: [Typst official docs sources](https://github.com/typst/typst/tree/main/docs),
[Typst HTML export](https://typst.app/docs/reference/html/).
