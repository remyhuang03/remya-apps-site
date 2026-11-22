#import "/components.typ": *

#title[Roadmap]

Where each app stands today and what is being worked on next.

= Status

#table(
  columns: 4,
  table.header([App], [Stage], [Latest release], [Current focus]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.2.0`], [Optional Google account connection (Calendar, Tasks, profile picture) and per-display dimming.],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.2.1`], [Weather, optional Google Tasks and Calendar, draggable indicators, layout and notification redesign.],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.3.0`], [Faster startup, sharper multi-display previews, region selection kept to one display.],
  [#link("/docs/launcher")[Launcher]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261118.0`], [Faster startup, a direct Characters mode, chemistry calculations.],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261118.0`], [More consistent controls and more pages enabled (454 of 764 controls so far).],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Preview")], [None yet], [Real screen locking, password sign-in, and a first public release.],
)

= Coming in the next releases

These are already built or under review after the 2026-11-18 releases.

== Core

- *Google account connection* — optional sign-in, kept in your system keyring, for profile picture sync, a read-only view of Google Calendar, and Google Tasks.
- *Safer dimming* — a minimum brightness floor and dimming that affects only the display you choose.

== Bar

- *Weather* — a weather pill and forecast card with your choice of units, saved cities, and hourly and daily forecasts.
- *Google integration* — optional account sign-in and profile picture sync, a Google Tasks panel, and a read-only Google Calendar month, week and agenda view in the clock card. This depends on Google's verification and your consent; see the #link("/privacy")[privacy policy].
- *Layout and interaction* — drag the volume and brightness sliders with the mouse, a row-based layout editor, redesigned notification history and alerts (choose the toast side, clear critical alerts), a clipboard tile in Quick Settings, and Launcher Clipboard and Characters shortcuts in the on-screen keyboard panel.

== Screen Capture

- *Faster startup* — an optional mode that keeps the app ready in the background.
- *Multi-display polish* — sharper previews across displays, a separate color-picker mode, and region selection that stays on the display where you started.

== Launcher

- *Faster startup* — an optional mode that keeps the launcher ready in the background, and a command to open its Characters view directly.
- *Chemistry in the calculator* — molar mass and concentration conversions.

= Longer term

- *Screen Locker* — move from a design preview to real locking across multiple monitors, with password and fingerprint sign-in and public packages.
- *Settings* — keep enabling the remaining preview-only controls, especially in Accessibility (1 of 106 available today), Accounts (2 of 46), Privacy & security (0 of 6) and Appearance (92 of 206).
- *Beta for Launcher and Settings* — improve speed, memory use and edge cases so both can move from Dev to Beta.
