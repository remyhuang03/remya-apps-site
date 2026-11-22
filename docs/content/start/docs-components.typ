#import "/components.typ": *

#title[Documentation components]

The source for these examples is ordinary Typst. The site's HTML layer adds interactive behavior without putting JavaScript into each document.

= Code with copy button

Use normal Typst code blocks or the raw function:

#raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")

The website adds a copy button to block code automatically.

= Callouts

#note[
  This is a note. Use `#note[...]` in a `.typ` file.
]

#tip[
  This is a tip. Use `#tip[...]` when sharing an optional suggestion.
]

#warning[
  This is a warning. Use `#warning[...]` when a user action needs extra care.
]

= Stage badges

Use `#badge("beta", "Beta")`, `#badge("dev", "Dev")`, `#badge("preview", "Preview")`, or `#badge("release", "Release")` to render consistent status pills:

#badge("beta", "Beta") #badge("dev", "Dev") #badge("preview", "Preview") #badge("release", "Release")

= Tabs

#tabs(
  tab("paru", [
    #raw("paru -S remya-bar-bin", block: true, lang: "fish")
  ]),
  tab("yay", [
    #raw("yay -S remya-bar-bin", block: true, lang: "fish")
  ]),
)

The HTML renderer turns these panels into accessible tabs. Without JavaScript, the content remains readable.

= Tables

#table(
  columns: 2,
  table.header([Helper], [Purpose]),
  [`#app-meta("bar")`], [Renders an app's stage, version, license, AUR packages, and download links from `docs/apps.json`. Use it on an app's Install page.],
  [`#release-table()`], [Renders the suite-wide versions and downloads table from `docs/apps.json`.],
)

= Keyboard keys

Press #kbd("Ctrl") + #kbd("K") to open the documentation search.

= Page structure

Docs are split into collections. Each collection lives in `docs/content/<collection>/` and is served at `/docs/<collection>`, with each page at `/docs/<collection>/<page-slug>`.

Every collection has a `pages.json` that groups its pages. A group's `audience` is either `user` (titled "Guide") or `developer` (titled "For developers"). Every collection needs a page with the slug `index`. Slugs and file names use lowercase kebab-case.

Each `.typ` page starts with `#import "/components.typ": *` followed by `#title[...]`. Keep implementation detail out of Guide pages and put it on a "For developers" page instead.

App release metadata lives in `docs/apps.json`, and the shared Typst components are defined in `docs/components.typ`. Build the docs with `node scripts/build-docs.mjs` from the repository root.
