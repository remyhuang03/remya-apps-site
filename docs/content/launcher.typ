#import "../components.typ": *

#title[Remy'a Launcher]

Remy'a Launcher is a keyboard-first application launcher, file & browser switcher, local scientific/chemistry calculator, offline Emoji & Symbols picker, and Wayland clipboard history manager for Hyprland.

#app-meta("launcher")

#warning[
  Remy'a Launcher is an *early development preview (`Dev`)* (`v0.1.0-dev.20261118.0`) requiring #link("/docs/core")[Remy'a Core `v0.2.0`]. Performance, stability, and shortcuts are actively evolving.
]

= Installation

#tabs(
  tab("AUR (git)", [
    Install Core and the Launcher development package, then enable its background Apps index and Wayland clipboard watcher services:
    #raw("paru -S remya-core-bin remya-launcher-git\nsystemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core `v0.2.0` first, then download `remya_launcher-0.1.0-dev.20261118.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[GitHub Releases]:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_launcher-0.1.0-dev.20261118.0-linux-x86_64.tar.zst\ncd remya_launcher-0.1.0-dev.20261118.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

== System dependencies

- *Required*: Remy'a Core (`v0.2.0`), `gtk-layer-shell`, `inter-font`.
- *Feature tools*: `ripgrep` (for file content search in Files mode) and `wl-clipboard` (`wl-copy` for the *Copy file* action).

= Hyprland keybindings and CLI

Use this Hyprland Lua snippet to toggle Launcher on a standalone `Super` key tap and open clipboard history with `Super+V`:

```lua
local launcher = '"$HOME/.local/bin/remya_launcher"'
local toggle = hl.dsp.exec_cmd(launcher .. " --toggle")

for _, key in ipairs({ "SUPER_L", "SUPER_R" }) do
    hl.unbind("SUPER + " .. key)
    hl.bind(key, toggle, { release = true, description = "Remya: Toggle launcher" })
end

hl.bind("SUPER + V", hl.dsp.exec_cmd(launcher .. " --clipboard"),
    { description = "Remya: Open clipboard history" })
```

#table(
  columns: 2,
  table.header([Flag], [Behavior]),
  [`--toggle`], [Show Launcher or hide it if already open.],
  [`--clipboard`], [Open directly in the Clipboard history scope.],
  [`--settings [page]`], [Open Launcher preferences (for example `clipboard`, `emoji`, `web`, `files-search`, `material-theme`).],
  [`--preview=<name>`], [Open design preview states with sample data (`empty`, `results`, `calculator`, `files`, `web`, `actions`, `quick-pick`, `clipboard`, or `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`).],
)

= Scopes and keyboard workflow

Launcher keeps your hands on the main typing row with direct `Ctrl+2`–`Ctrl+7` shortcuts and natural single-character prefixes:

#table(
  columns: 3,
  table.header([Scope], [Shortcut / Prefix], [Capabilities]),
  [All & Apps], [`Ctrl`+`2` (default)], [Search installed apps (`Enter` launch, `Ctrl`+`Right` expand open windows & desktop actions), inline calculations, package install candidates when no app matches, top 3 files, top 3 web hits, and direct URL opening.],
  [Files], [`Ctrl`+`3` or `/` / `~`], [Filename search, `Tab` path completion, `Ctrl`+`G` `ripgrep` content search, `ext:md` / `in:~/Documents` filters, live file preview, `Ctrl`+`K` actions, and opt-in history (local, XBEL, `zoxide`, `memy`).],
  [Web], [`Ctrl`+`4` or `?`], [Opt-in local Firefox & Chromium history/bookmark index, frequent sites (`Alt`+`1–6`), engine keywords (`gh `, `aw `, `yt `), `Tab` URL completion, `Ctrl`+`Enter` search, and `Ctrl`+`K` actions (open private, copy URL/Markdown, pin, hide).],
  [Calculator], [`Ctrl`+`5` or `=`], [Local `fend-core` math, typed units, integer bases/widths, FP32/FP16/BF16 inspection, time zones, opt-in ECB exchange rates, completions, and history.],
  [Clipboard], [`Ctrl`+`6` or `;`], [Live Wayland clipboard history persisted by `remya-launcher-clipboard` (`$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`).],
  [Windows], [`Ctrl`+`7` or `#`], [Filter Hyprland windows by title or class (`Enter` focus, `Ctrl`+`Enter` move to current workspace).],
  [Characters], [`:`], [Offline Emoji 18.0 search across 7 languages plus Symbols catalog (`Enter` copy, `Ctrl`+`Right` skin-tone/variants, optional `Ctrl`+`Enter` paste).],
)

== Clipboard daemon details and limitations

- *Storage & limits*: Retains up to 500 unpinned items for 30 days by default (pinned items are exempt). Captures selections up to 64 MiB and decoded images up to 24 MP (PNG, JPEG, WebP, GIF, BMP; images over 20 MB keep a thumbnail).
- *Sensitive masking*: Entries marked sensitive by the source app are masked in memory for up to 45 seconds and never written to disk.
- *Policy sync*: Connects to `top.remya.Core1` and pauses capture/pruning if Core is unavailable or returns invalid settings.
- *Known Wayland limitation*: Wayland `wlr-data-control` does not report which application placed an item on the clipboard, so per-app source labels and exclusion blacklists cannot be implemented reliably.

= Settings

Configure registered Launcher pages via `remya_launcher --settings [page]` or from *Settings → Remy'a apps*:

- `clipboard` — enable/disable history, max unpinned items (1–5000), retention days (1–365).
- `emoji` — enable `Ctrl+Enter` paste into the previous Hyprland window, manage recent emoji list.
- `files-search`, `files-history`, `files-preview`, `files-actions` — search roots/exclusions, external history providers, preview byte limits, and custom editor/terminal/file-manager commands.
- `material-theme` — shared Material theme synced via Core.

Additional pages (`apps`, `hidden-apps`, and `web` for enabled browser profiles and default search engine) are also reachable directly via `remya_launcher --settings <page>`.

= Changelog

== v0.1.0-dev.20261118.0 (2026-11-18 · Dev)

- First versioned development release with All/Apps, Files (`ripgrep` content search, previews, actions), Web (opt-in browser profiles, engine tokens), Windows switcher, `fend-core` Calculator, offline Emoji 18 & Symbols, and `remya-launcher-clipboard` SQLite daemon.
- #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Release v0.1.0-dev.20261118.0 on GitHub]

= In development and roadmap

Changes merged on `main` since `v0.1.0-dev.20261118.0`:

- *Configurable resident startup (`startup`)*: Optional `top.remya.launcher.gui.service` background unit (`--background`) for instant toggle latency.
- *Direct Characters launch (`--characters`)*: Jump straight into Emoji & Symbols from CLI or Bar Quick Settings.
- *Chemistry calculator*: Molar mass and concentration conversions in `Calc` (for example `molar mass H₂O`, `2 mmol to mg using NaCl`, or `372.45 pmol/L to pg/mL using 272.38 g/mol`).
- *Unified MD3E choice controls*: Adopted shared controls from `remya_ui`.
- *Deferred*: Optional FP8 inspection and general calendar arithmetic remain deferred.
