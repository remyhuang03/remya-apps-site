#import "../components.typ": *

#title[Changelog]

Release history across Remy'a Core, Bar, Screen Capture, Launcher, and Settings. Each app's dedicated documentation page also includes its own per-app changelog and install instructions.

= 2026-11-18

== Remy'a Bar v0.2.1 · #badge("beta", "Beta")

- Fixed volume, mute, and brightness OSD visibility while an application is fullscreen.
- Requires Core `v0.2.0`. #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.1")[Release notes] · #link("/docs/bar")[Bar docs]

== Remy'a Screen Capture v0.3.0 · #badge("beta", "Beta")

- Added shared Material theme selection applied before capture, editor, and settings windows open.
- Improved image-editor interactions, video-editor timeline frame stepping/trimming, recording HUD audio toggles, toolbar drag performance, and capture helper timeouts.
- Requires Core `v0.2.0`. #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[Release notes] · #link("/docs/screen-capture")[Screen Capture docs]

== Remy'a Launcher v0.1.0-dev.20261118.0 · #badge("dev", "Dev")

- First versioned development release with All/Apps, Files (`ripgrep` content search, previews, actions), Web (opt-in browser profiles, engine keywords), Windows switcher, `fend-core` Calculator, offline Emoji 18 & Symbols, and SQLite Wayland clipboard history (`remya-launcher-clipboard`).
- Requires Core `v0.2.0`. #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Release notes] · #link("/docs/launcher")[Launcher docs]

== Remy'a Bar v0.2.0 · #badge("beta", "Beta")

- Added top or bottom edge placement (`Bar Settings → Layout`), animated pill/spacing layout changes, shared Material theme and profile picture editing, unified single Flutter engine across views/popups/settings, animated OSD, and display-reconnect recovery.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.0")[Release notes] · #link("/docs/bar")[Bar docs]

== Remy'a Settings v0.1.0-dev.20261118.0 · #badge("dev", "Dev")

- Added shared Material theme & profile picture editing, touchscreen target display mapping, read-only UDisks2 volume encryption status, and async readback/icon lookup resilience.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[Release notes] · #link("/docs/settings")[Settings docs]

== Remy'a Core v0.2.0 · #badge("beta", "Beta")

- Added shared Material theme & profile picture storage/editors, Hyprland touchscreen mapping, read-only UDisks2 encryption status, bounded credential waits, and automatic watch reconnection in `remya_client`.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[Release notes] · #link("/docs/core")[Core docs]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 · #badge("beta", "Beta")

- Added dedicated `--settings` window backed by Core preferences and froze the screen while the capture overlay initializes.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[Release notes]

== Remy'a Bar v0.1.0 · #badge("beta", "Beta")

- First beta separated onto Remy'a Core `0.1.0` with standalone `remya_bar --settings` and system-event OSD updates.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261114.0 · #badge("dev", "Dev")

- Separated backend into Core `0.1.0`; Settings became a disposable GUI client listing registered Remy'a apps.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[Release notes]

== Remy'a Core v0.1.0 · #badge("beta", "Beta")

- Initial standalone beta daemon (`remyad`), `remya` CLI, `top.remya.Core1` session D-Bus API, and fixed privileged `remya-core-update` helper.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[Release notes]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 · #badge("beta", "Beta")

- First beta with region/window/scrolling screenshots, annotation editor, GPU Screen Recorder capture with live drawing, video trimmer/export, and color picker.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261113.0 · #badge("dev", "Dev")

- Added CUPS printer management, Hyprland window rules/session variables, OSD bounds, and Launcher clipboard settings.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[Release notes]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 · #badge("dev", "Dev")

- Added persistent notification history, CodexBar AI quota rings and usage card, and display/suspend recovery.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261111.0 · #badge("dev", "Dev")

- Redesigned AI category, expanded Desktop & Appearance and Locale controls, and hardened theme pack extraction.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[Release notes]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 · #badge("dev", "Dev")

- First development preview with per-monitor bar, workspaces, media, tray, clock, power/resource cards, NVML GPU metrics, and Quick Settings.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Release notes]

== Remy'a Settings v0.1.0-dev.20261109.0 · #badge("dev", "Dev")

- First development preview covering display, background, power, input devices, themes, and multitasking controls.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[Release notes]
