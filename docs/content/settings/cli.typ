#import "/components.typ": *

#title[Command line]

The executable is `remya_settings`, installed to `~/.local/bin`.

= Commands and flags

#table(
  columns: 2,
  table.header([Command], [Behavior]),
  [`remya_settings`], [Open the Remy'a Settings window.],
  [`remya_settings --gui [page]`], [Open Settings directly on a specific page ID (used by `remyad` when launching the GUI).],
  [`gtk-launch top.remya.settings`], [Launch Settings via its XDG desktop entry.],
)

= Controlling Settings via Remy'a Core

Settings is a disposable front-end over #link("/docs/core")[Remy'a Core]. You can also open or close the window through the `remya` CLI:

#table(
  columns: 2,
  table.header([Command], [Behavior]),
  [`remya open [page]`], [Open Remy'a Settings, optionally on a specific page.],
  [`remya close`], [Close the Settings window without stopping `remyad`.],
)

See the #link("/docs/core/cli")[Remy'a Core CLI reference] for reading and writing settings directly from the command line.
