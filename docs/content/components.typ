#import "../components.typ": *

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
  [`#app-meta("bar")`], [Renders live version, AUR packages, stack, and download links from `docs/apps.json`.],
  [`#release-table()`], [Renders the suite-wide versions and downloads table from `docs/apps.json`.],
)

= Keyboard keys

Press #kbd("Ctrl") + #kbd("K") to open the documentation search.

= More

Docs pages live in `docs/content/`, and app release metadata lives in `docs/apps.json`. Shared Typst component definitions are in `docs/components.typ`.
