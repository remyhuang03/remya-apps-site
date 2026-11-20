#import "../components.typ": *

= Documentation components

The source for these examples is ordinary Typst. The site's HTML layer adds interactive behavior without putting JavaScript into each document.

== Code with copy button

Use normal Typst code blocks or the raw function:

#raw("paru -S remya-bar-bin", block: true, lang: "fish")

The website adds a copy button to block code automatically.

== Callouts

#note[
  This is a note. Use #raw("#note[...]") in a .typ file.
]

#tip[
  This is a tip. Use #raw("#tip[...]") when sharing an optional suggestion.
]

#warning[
  This is a warning. Use #raw("#warning[...]") when a user action needs extra care.
]

== Tabs

#tabs(
  tab("paru", [
    #raw("paru -S remya-bar-bin", block: true, lang: "fish")
  ]),
  tab("yay", [
    #raw("yay -S remya-bar-bin", block: true, lang: "fish")
  ]),
)

The HTML renderer turns these panels into accessible tabs. Without JavaScript, the content remains readable.

== Keyboard keys

Press #kbd("Ctrl") + #kbd("K") to open the documentation search.

== More

Docs pages live in #raw("docs/content/"). The shared Typst component definitions are in #raw("docs/components.typ").
