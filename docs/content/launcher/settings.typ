#import "/components.typ": *

#title[Settings]

Open Launcher settings from *Settings → Remy'a apps*, or run:

#raw("remya_launcher --settings", block: true, lang: "fish")

= Startup

Choose *On demand* (exits when closed, default) or *Fast startup* (keeps Launcher resident in the background via `top.remya.launcher.gui.service` so it opens immediately).

= Clipboard

Turn history on or off, set the maximum number of unpinned items (1–5000), and how many days to keep them (1–365).

= Emoji

Turn on #kbd("Ctrl") + #kbd("Enter") pasting into the previous window, and manage your recent emoji.

= Files

- *Search*: which folders to search and which to exclude.
- *History*: whether file history affects search (on by default), whether Launcher records what you open, and which other tools to read (`memy` for files and `zoxide` for folders by default). Other tools' data is only read unless you change the write mode. You can also set how long to keep Launcher's own history, or clear it.
- *Preview*: how much of a file to load for the preview.
- *Actions*: your own commands for the editor, terminal and file manager.

= More pages

- *Web*: which browser profiles to include, and the default search engine.
- *Apps* and *Hidden apps*: manage which apps appear in search.
- *Theme*: the Material theme shared with your other Remy'a apps through #link("/docs/core")[Remy'a Core].

Open any page directly with `remya_launcher --settings <page>`, such as `startup`, `clipboard`, `emoji`, `files-search`, `files-history`, `files-preview`, `files-actions`, `web`, `apps`, `hidden-apps` or `material-theme`.
