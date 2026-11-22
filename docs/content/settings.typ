#import "../components.typ": *

#title[Remy'a Settings]

Remy'a Settings is the Material Design 3 Expressive system settings application for Hyprland on Arch Linux. It acts as a disposable GUI frontend to #link("/docs/core")[Remy'a Core], providing verified system pages alongside an app directory that opens each installed Remy'a app's own settings window.

#app-meta("settings")

#warning[
  Remy'a Settings is an *early development preview (`Dev`)* (`v0.1.0-dev.20261118.0`) requiring #link("/docs/core")[Remy'a Core `v0.2.0`]. Many controls in the full catalog are still marked `planned` (disabled UI previews), and implemented integrations remain experimental.
]

= Installation

#tabs(
  tab("AUR (git)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core `v0.2.0` first, then download `remya_settings-0.1.0-dev.20261118.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[GitHub Releases]:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_settings-0.1.0-dev.20261118.0-linux-x86_64.tar.zst\ncd remya_settings-0.1.0-dev.20261118.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

Launch Settings from your application menu, `remya_settings`, or `gtk-launch top.remya.settings`. Camera preview requires `pipewire` and `gstreamer` 1.28+ with base plugins.

= Architecture

- *Disposable Flutter process*: Core (`remyad`) owns system reconciliation, validation, elevation, and persistence; closing Settings releases its GUI memory without interrupting background services.
- *Core-driven catalog*: Settings queries `Get("catalog")`, `Get("page:<id>")`, and `Search` over `top.remya.Core1` rather than maintaining its own static copy.
- *Remy'a apps directory*: Lists installed apps registered under `$XDG_DATA_HOME/remya/apps/*.json` and `<XDG_DATA_DIRS>/remya/apps/*.json` (such as `/usr/share/remya/apps/*.json` for system packages) and opens their dedicated `--settings` windows via `OpenApp`. Bar, Launcher, and Screen Capture own their own app preferences.
- *Conflict awareness*: When a managed feature's saved configuration disagrees with live system readback, Settings surfaces both values and lets you choose *Adopt system* or *Apply saved*.

= Feature areas and catalog coverage

The catalog currently provides *454 available controls* out of 764 across *51 of 72 pages* in 13 categories (unavailable controls stay visible as disabled `planned` previews):

#table(
  columns: 3,
  table.header([Category], [Available / total controls], [Implemented highlights]),
  [AI], [1 / 1], [Shared AI providers and CodexBar integration.],
  [System], [146 / 167], [Display modes/scale/orientation, Night Light (`hyprsunset`), storage cleanup, about/hostname, system info.],
  [Sound], [15 / 17], [Output/input devices, volume, mute, and per-app routing.],
  [Power & battery], [19 / 20], [Battery history, power draw, Energy Saver thresholds, idle policy (`hypridle`).],
  [Bluetooth & devices], [63 / 67], [Bluetooth pairing, mouse/touchpad/keyboard/shortcuts, touchscreen display mapping, PipeWire camera preview.],
  [Network & internet], [63 / 63], [NetworkManager connections, Wi-Fi, VPN, proxy settings, and live traffic.],
  [Appearance], [92 / 206], [Shared Material theme, wallpapers (`hyprpaper`), icon/cursor packs, fonts, window appearance, animations, workspaces, bell.],
  [Apps], [32 / 37], [Default MIME apps, installed applications, AppImages, XDG autostart entries, Remy'a apps.],
  [Accounts], [2 / 46], [Shared Remy'a profile picture & name.],
  [Time & language], [11 / 19], [Clock, time zone, NTP, language, and system locale.],
  [Accessibility], [1 / 106], [Text scaling factor; additional accessibility controls remain planned previews.],
  [Privacy & security], [0 / 6], [All controls currently `planned` previews.],
  [System updates], [9 / 9], [Arch package check and `remya-core-update` privileged upgrade.],
)

= Usage and keyboard shortcuts

- *Search*: Press `Ctrl` + `F` or `Ctrl` + `E` to focus settings search; press `Esc` to clear.
- *Navigation*: Press `Alt` + `Left` to step back through visited pages.
- *Window size*: Requests `1280 × 720` logical pixels initially with a `360 × 600` minimum (subject to Hyprland tiling rules).

= Changelog

== v0.1.0-dev.20261118.0 (2026-11-18 · Dev)

- Added shared Material theme and shared profile picture editing (synced with Bar).
- Added touchscreen display assignment under Bluetooth & devices and read-only UDisks2 per-volume encryption status.
- Hardened async readback reconciliation, catalog refresh recovery, and icon lookup retries.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[Release v0.1.0-dev.20261118.0 on GitHub]

== Earlier development releases

- *`v0.1.0-dev.20261114.0` (2026-11-14)*: Rebuilt as a disposable client of Remya Core `0.1.0`, listing registered Remy'a apps and using `remya_ui`. (#link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[tag])
- *`v0.1.0-dev.20261113.0` (2026-11-13)*: Added CUPS printers, Hyprland window rules/env vars, and app settings integrations. (#link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[tag])
- *`v0.1.0-dev.20261111.0` (2026-11-11)*: Redesigned AI category, expanded appearance/locale controls, hardened theme archive extraction. (#link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[tag])
- *`v0.1.0-dev.20261109.0` (2026-11-09)*: First Arch Linux/Hyprland development preview. (#link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[tag])

= In development and roadmap

- *Unified MD3E choice controls*: Adopted `SettingsSegmentedButton` and `SettingsChoice` from `remya_ui` on `main`.
- *Expanding verified integrations*: Gradually verifying and enabling remaining `planned` controls in Accessibility, Accounts, Privacy & security, and Appearance.
