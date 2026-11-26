#import "/components.typ": *

#title[Configuration & internals]

= Settings pages

Pages registered for `remya_launcher --settings <page>` (also shown under *Settings → Remy'a apps*):

#table(
  columns: 2,
  table.header([Page ID], [Options]),
  [`startup`], [Startup mode: *On demand* (exit on close) or *Fast startup* (resident background window).],
  [`clipboard`], [Enable history, max unpinned items (1–5000), retention days (1–365).],
  [`emoji`], [`Ctrl+Enter` paste into the previous Hyprland window; recent emoji list.],
  [`files-search`], [Search roots and exclusions.],
  [`files-history`], [External history providers (local, XBEL, `zoxide`, `memy`).],
  [`files-preview`], [Preview byte limits.],
  [`files-actions`], [Custom editor, terminal and file-manager commands.],
  [`web`], [Enabled browser profiles and default search engine.],
  [`apps`, `hidden-apps`], [App list and hidden apps.],
  [`material-theme`], [Shared Material theme synced via Core.],
)

= systemd user services

#table(
  columns: 2,
  table.header([Unit], [Role]),
  [`top.remya.launcher.apps.service`], [Background installed-apps index.],
  [`top.remya.launcher.clipboard.service`], [Wayland clipboard watcher (`remya-launcher-clipboard`).],
  [`top.remya.launcher.gui.service`], [Prewarmed resident GUI (`--background`) for instant toggle, controlled by the `resident-startup` preference.],
)

= Clipboard daemon

- *Storage*: SQLite at `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`.
- *Limits*: 500 unpinned items, 30 days by default (pinned exempt); selections up to 64 MiB; decoded images up to 24 MP (PNG, JPEG, WebP, GIF, BMP); images over 20 MB keep a thumbnail.
- *Sensitive entries*: masked in memory for up to 45 seconds and never written to disk.
- *Policy sync*: reads settings from Core over D-Bus (`top.remya.Core1`); capture and pruning pause if Core is unavailable or returns invalid settings.
- *Known limitation*: `wlr-data-control` does not report the source application, so per-app labels and exclusion lists cannot be implemented reliably.

= Search backends

- *Files*: content search uses `ripgrep`; the *Copy file* action uses `wl-copy` from `wl-clipboard`.
- *Web*: local index of Firefox and Chromium history and bookmarks (with persistent favicons), built only for opted-in profiles.
- *Calculator*: `fend-core` with chemistry molar mass and concentration conversions; exchange rates from the ECB (opt-in).
- *Characters*: offline Emoji 18.0 data in 7 languages plus a Symbols catalog.

= Dependencies

- *Required*: Remy'a Core `v0.3.0`, `gtk-layer-shell`, `inter-font`.
- *Optional*: `ripgrep`, `wl-clipboard`.

= Tech stack

Flutter 3.50.0 · Rust 2024 · SQLite · gtk-layer-shell. Licensed under PolyForm Noncommercial 1.0.0.

Source: #link("https://github.com/remyhuang03/remya-launcher")[remyhuang03/remya-launcher].
