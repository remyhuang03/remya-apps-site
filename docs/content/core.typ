#import "../components.typ": *

#title[Remy'a Core]

Remy'a Core is the shared backend foundation for every Remy'a desktop application on Arch Linux and Hyprland. It provides the Flutter-free resident daemon `remyad`, the `remya` CLI, the versioned session D-Bus API `top.remya.Core1`, shared Material theme persistence, and the fixed privileged system updater.

#app-meta("core")

#warning[
  Remy'a Core is currently in *Beta* (`v0.2.0`). Interfaces and configuration keys can evolve between releases. Always install or upgrade Core before installing or upgrading any client application.
]

= Overview

Every Remy'a app communicates directly with `top.remya.Core1` (`/top/remya/Core1`) rather than depending on another GUI app. This keeps Bar, Screen Capture, Launcher, and Settings decoupled and lets you install only the apps you want.

- *`remyad`*: Resident Rust daemon started by `top.remya.core.service` (`graphical-session.target`) or on demand via D-Bus activation (`top.remya.Core1.service`).
- *`remya`*: Command-line interface compiled from Dart with full operation parity against `top.remya.Core1`.
- *`remya-core-update`*: Dedicated root updater (`upgrade [--include-held]`) running a single fixed `pacman -Syu` command via `pkexec` without exposing arbitrary commands or package installation.
- *Client packages*: `packages/remya_client` (pure Dart D-Bus client) and `packages/remya_ui` (shared Material theme controller, identity assets, and MD3E settings UI components).

= Installation

#tabs(
  tab("AUR (prebuilt)", [
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
  ]),
  tab("AUR (source)", [
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Download `remya_core-0.2.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[GitHub Releases], then run:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_core-0.2.0-linux-x86_64.tar.zst\ncd remya_core-0.2.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
    To install the optional privileged updater outside pacman:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

#note[
  Upgrading from the pre-split all-in-one Settings package requires moving existing configuration files manually; Core performs no automatic legacy migration. See #link("https://github.com/remyhuang03/remya-core/blob/v0.1.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] for the exact file paths.
]

= Settings tiers and managed on demand

Core splits configuration into three tiers so installing one app never silently alters unrelated desktop settings:

#table(
  columns: 3,
  table.header([Tier], [Owner], [Persistence path]),
  [System], [Feature crates (`display`, `input`, `network`, `power`, `sound`, ...)], [`$XDG_CONFIG_HOME/remya/system/`],
  [Shared], [Material theme (`theme.toml`), wallpaper accent (`accent.toml`), AI endpoints (`ai.toml`)], [`$XDG_CONFIG_HOME/remya/shared/`],
  [App], [Individual app registrations in `remya/apps/<id>.json`], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

== Managed on demand

A system feature becomes *managed* only when its saved snapshot file exists (after `remya manage <feature>`, opening its page in Settings, or a successful `set` or `resolve`). Until then, `remyad` only observes live state and never writes Hyprland or system files on startup.

When a managed feature's saved configuration differs from live desktop state, Core preserves both values, reports a conflict, and waits for an explicit `resolve <feature> system` (adopt system) or `resolve <feature> settings` (apply saved) decision. Naturally changing live metrics (volume, mute, default audio devices, Wi-Fi radio, VPN/hotspot state, CUPS queues, autostart entries) always follow live state.

== Application-owned preferences

Apps register strict Draft 2020-12 JSON Schemas in `$XDG_DATA_HOME/remya/apps/<id>.json`. Core validates writes atomically, rejects JSON `null` values, computes SHA-256 value revisions, and supports `Replace(id, json, revision)` so concurrent editors detect conflicts instead of silently overwriting another window.

= CLI reference

Every D-Bus method on `top.remya.Core1` has a matching `remya` subcommand returning UTF-8 JSON:

#table(
  columns: 2,
  table.header([Command], [Purpose]),
  [`remya get <key>`], [Read `theme`, `catalog`, `page:<id>`, `configuration`, `display`, `night-light`, `hostname`, `date-time`, `network`, `background`, `fonts`, `system-information`, `about`, or `<app-id>.<key>`.],
  [`remya set <id> <value>`], [Validate, atomically persist, and apply a system, shared, or app setting.],
  [`remya replace <app>.<key> <json> <rev>`], [Perform a revision-checked write for an application preference.],
  [`remya manage <feature>`], [Capture the current live snapshot for a system feature and start managing it.],
  [`remya resolve <feature> <source>`], [Resolve a conflict using `system` or `settings` (or `keep` / `revert` for pending display mode changes).],
  [`remya list` / `remya search <query>`], [List or search catalog controls and registered app settings.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Open Settings or launch an app's `[Desktop Action settings]` with `--settings [page]`.],
  [`remya watch [theme|all]`], [Stream `Changed` signals as JSON lines.],
  [`remya reload` / `remya close` / `remya quit`], [Refresh live observations, close Settings GUI, or shut down `remyad`.],
)

= XDG layout and services

- *Installer targets*: Installs `remyad`, `remya-core-update`, and `remya` into `$XDG_DATA_HOME/remya/remya_core/` and symlinks `~/.local/bin/remya`.
- *D-Bus & systemd*: Writes `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` and enables `$XDG_DATA_HOME/systemd/user/top.remya.core.service`.
- *Hyprland integration*: Writes only documented files under `$XDG_CONFIG_HOME/hypr/` (`remya-settings/*.lua`, `monitors.lua`, `hyprsunset.conf`, `hypridle.conf`, `hyprpaper.conf`) and refuses to modify files that fail strict parsing.
- *Optional updater paths*: Packaged installs place `remya-core-update` at `/usr/lib/remya-core/remya-core-update`; source installs place it at `/usr/local/libexec/remya-core-update` with a per-user polkit rule.

= Changelog

== v0.2.0 (2026-11-18 · Beta)

- Added shared Material theme customization and shared profile picture editing across Remy'a apps.
- Added Hyprland touchscreen display target configuration (`remya` CLI and D-Bus).
- Added read-only per-volume encryption status detection via UDisks2.
- Bounded credential wait times, isolated shared reads, and added automatic watch reconnection in `remya_client`.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[Release v0.2.0 on GitHub]

== v0.1.0 (2026-11-14 · Beta)

- Initial standalone beta split out from Settings: `remyad`, `remya` CLI, `top.remya.Core1` D-Bus interface, Managed-on-Demand system crates, generic app preferences store, and `remya-core-update`.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[Release v0.1.0 on GitHub]

= In development and roadmap

Active work on `main` and `feat/google-calendar` (post-`v0.2.0`, not yet tagged):

- *Shared Google account service*: PKCE S256 + OpenID Connect Desktop OAuth flow storing tokens in the OS Secret Service keyring (`libsecret`), supporting identity-only sign-in (`openid email`), optional `profile` avatar sync, `calendar.readonly` incremental snapshots, and `tasks` read/write operations.
- *Display dimming & safe brightness floors*: Per-output `hyprsunset` dimming isolation and optional `REMYA_BACKLIGHT_RAW_ONE` environment opt-in for panels verified at raw backlight `1`.
- *Unified MD3E choice controls*: Shared `SettingsSegmentedButton` and `SettingsChoice` controls in `remya_ui` adopted across Settings, Bar, Launcher, and Screen Capture.
