#import "../components.typ": *

#title[Roadmap]

Current status, active post-release development across repositories, and longer-term plans for the Remy'a desktop suite on Hyprland.

= Suite status overview

#table(
  columns: 4,
  table.header([App], [Current stage], [Latest release], [Current focus]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.2.0`], [Shared Google OAuth + Calendar/Tasks/avatar sync, per-output dimming isolation, MD3E controls.],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.2.1`], [Weather, optional Google account/Tasks/Calendar cards, draggable OSD, layout & notification redesign.],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.3.0`], [Configurable resident startup, sharper multi-output previews, display-confined region drags.],
  [#link("/docs/launcher")[Launcher]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261118.0`], [Configurable resident startup, direct `--characters` mode, chemistry calculations.],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261118.0`], [Unified MD3E controls and expanding verified catalog coverage (454 / 764 controls).],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Preview")], [None yet], [Wayland `ext-session-lock-v1`, PAM authentication, and first public release.],
)

= Active development (next releases)

These capabilities are implemented or in active review on `main` and feature branches after the `2026-11-18` releases:

== Core

- *Shared Google account connection*: PKCE S256 Desktop OAuth storing tokens in Secret Service (`libsecret`), supporting optional Google profile picture sync, read-only Calendar snapshots, and Tasks operations.
- *Safe backlight floor & dimming isolation*: Per-output `hyprsunset` dimming and opt-in `REMYA_BACKLIGHT_RAW_ONE` sysfs support.

== Bar

- *Weather pill & forecast card*: Configurable units, saved cities, and hourly/daily Meteocons forecasts.
- *Optional Google integration*: Account sign-in & profile picture sync, Google Tasks panel, and read-only Google Calendar month/week/agenda integration in the clock card (subject to OAuth verification and user consent; see the #link("/privacy")[Privacy policy]).
- *Interactive & layout upgrades*: Mouse-draggable volume/brightness OSD sliders, row-based pill layout editor with `click-cards`, redesigned notification history/alerts with configurable toast side and critical-clear, a Quick Settings clipboard tile, and Launcher Clipboard/Characters shortcuts inside the on-screen keyboard panel.

== Screen Capture

- *Resident background mode*: Optional `top.remya.screen_capture.gui.service` (`--background`) for faster overlay startup.
- *Multi-output polish*: Higher-sharpness multi-display previews, separated color-picker mode, and region drag clamping to the starting display.

== Launcher

- *Resident startup & direct Characters*: Optional `top.remya.launcher.gui.service` (`--background`) and `remya_launcher --characters` entrypoint.
- *Chemistry in Calc*: Molar mass queries and concentration conversions in `Calc`.

= Upcoming apps and longer-term plans

- *Screen Locker (`ext-session-lock-v1` + PAM)*: Move from the current GPUI + `gpui-m3` visual preview to native multi-monitor session locking, PAM password/fingerprint authentication, and public Arch/GitHub packaging.
- *Settings catalog coverage*: Continue verifying and enabling remaining `planned` controls across Accessibility (currently 1/106), Accounts (2/46), Privacy & security (0/6), and Appearance (92/206).
- *Beta graduation*: Stabilize performance, memory footprint, and edge cases in Launcher and Settings to graduate both from `Dev` to `Beta`.
