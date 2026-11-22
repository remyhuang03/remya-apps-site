#import "/components.typ": *

#title[Settings]

Open Launcher settings from *Settings → Remy'a apps*, or run:

#raw("remya_launcher --settings", block: true, lang: "fish")

= Clipboard

Turn history on or off, set the maximum number of unpinned items (1–5000), and how many days to keep them (1–365).

= Emoji

Turn on #kbd("Ctrl") + #kbd("Enter") pasting into the previous window, and manage your recent emoji.

= Files

- *Search*: which folders to search and which to exclude.
- *History*: which other tools' recent-file lists to include.
- *Preview*: how much of a file to load for the preview.
- *Actions*: your own commands for the editor, terminal and file manager.

= More pages

- *Web*: which browser profiles to include, and the default search engine.
- *Apps* and *Hidden apps*: manage which apps appear in search.
- *Theme*: the Material theme shared with your other Remy'a apps through #link("/docs/core")[Remy'a Core].

The Web, Apps and Hidden apps pages open with `remya_launcher --settings web`, `apps` or `hidden-apps`.
