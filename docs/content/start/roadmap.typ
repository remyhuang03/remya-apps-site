#import "/components.typ": *

#title[Roadmap]

Where each app stands today and what is being worked on next.

= Status

#table(
  columns: 4,
  table.header([App], [Stage], [Latest release], [Current focus]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.3.0`], [Remaining system settings integrations and API stability toward 1.0.],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.3.0`], [Polish, performance, and stability refinements after the Weather and Google Calendar/Tasks release.],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.4.0`], [Recording and annotation editor polish and multi-display refinements.],
  [#link("/docs/launcher")[Launcher]], [#badge("beta", "Beta")], [`v0.1.0`], [Performance polish, optional FP8 precision, and general calendar arithmetic.],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261126.0`], [More pages enabled (454 of 764 controls across 51 of 72 pages) and moving from Dev to Beta.],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Preview")], [None yet], [Physical pilot, GPU, accessibility, and security verification for the opt-in `--lock` candidate before a first public release.],
)

= Recently shipped (2026-11-27)

- *Core `v0.3.0`* — optional Google account sign-in (keyring-backed), avatar sync, read-only Google Calendar and Google Tasks, output-scoped dimming with safe brightness floors, and unified MD3E choice controls.
- *Bar `v0.3.0`* — Weather pill and forecast panel, Google Calendar and Google Tasks in the clock card, draggable volume/brightness OSD sliders, row-based Layout settings, redesigned notifications, and Launcher shortcuts.
- *Screen Capture `v0.4.0`* — optional resident startup (`--background`), sharper multi-output previews, dedicated color-picker mode, display-confined region drag, and Copy/Edit/Scan QR selection actions.
- *Launcher `v0.1.0`* — graduated to Beta with resident startup, direct Characters mode (`--characters`), and chemistry molar mass and concentration calculations.

= Longer term

- *Screen Locker* — complete the physical pilot, GPU, accessibility, and security gates on the opt-in `--lock` (`ext-session-lock-v1` + Linux-PAM) candidate and publish a first public release.
- *Settings* — keep enabling the remaining preview-only controls, especially in Accessibility (1 of 106 available today), Accounts (2 of 46), Privacy & security (0 of 6) and Appearance (92 of 206), and graduate from Dev to Beta.
- *Launcher* — optional FP8 precision and general calendar arithmetic in the calculator.
