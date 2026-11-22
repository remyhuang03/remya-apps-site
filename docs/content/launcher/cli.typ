#import "/components.typ": *

#title[Command line]

The executable is `remya_launcher`, installed to `~/.local/bin`.

#table(
  columns: 2,
  table.header([Flag], [Behavior]),
  [`--toggle`], [Show Launcher, or hide it if already open.],
  [`--clipboard`], [Open directly in the Clipboard scope.],
  [`--settings [page]`], [Open preferences, optionally on a page (see #link("/docs/launcher/internals")[Configuration & internals]).],
  [`--preview=<name>`], [Open design preview states with sample data: `empty`, `results`, `calculator`, `files`, `web`, `actions`, `quick-pick`, `clipboard`, or `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`.],
)

= Unreleased

On `main` after `v0.1.0-dev.20261118.0`:

- `--characters` opens Emoji & Symbols directly (also used by Bar Quick Settings).
- `--background` starts a resident process, run by `top.remya.launcher.gui.service` when the `startup` preference is enabled.
