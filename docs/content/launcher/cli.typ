#import "/components.typ": *

#title[Command line]

The executable is `remya_launcher`, installed to `~/.local/bin`.

#table(
  columns: 2,
  table.header([Flag], [Behavior]),
  [`--toggle`], [Show Launcher, or hide it if already open.],
  [`--clipboard`], [Open directly in the Clipboard scope.],
  [`--characters`], [Open directly in the Chars (Emoji & symbols) scope.],
  [`--settings [page]`], [Open preferences, optionally on a page (see #link("/docs/launcher/internals")[Configuration & internals]).],
  [`--background`], [Start a prewarmed resident process, run by `top.remya.launcher.gui.service` when *Fast startup* is enabled.],
  [`--quit`], [Close an existing Launcher window or resident instance.],
  [`--preview=<name>`], [Open design preview states with sample data: `empty`, `results`, `calculator`, `files`, `web`, `actions`, `quick-pick`, `clipboard`, or `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`.],
)
