#import "/components.typ": *

#title[Command line]

The executable is `remya_screen_capture`, installed to `~/.local/bin`.

#table(
  columns: 2,
  table.header([Command], [Action]),
  [`remya_screen_capture`], [Open the screenshot overlay (region, window, full screen, scrolling).],
  [`remya_screen_capture --record`], [Open recording region setup, or toggle the active recording session.],
  [`remya_screen_capture --color-picker` / `--mode color`], [Launch directly in color picker mode.],
  [`remya_screen_capture --settings [page]`], [Open settings, optionally on a page: `recording`, `color-picker`, or `material-theme`.],
)

= Unreleased

On `main` after `v0.3.0`: `--background` starts a resident warm process, intended to run as `top.remya.screen_capture.gui.service` when the `startup` preference is enabled. See #link("/docs/screen-capture/internals")[Configuration & internals].
