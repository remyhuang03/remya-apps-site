#import "../components.typ": *

#title[Remy'a Bar]

Remy'a Bar is a fluid desktop status bar for Linux and Hyprland built with Flutter, Material Design 3 Expressive, Rust, and `gtk-layer-shell`. A single Flutter engine drives per-monitor bars, floating hover/click cards, tooltips, and the standalone settings window.

#app-meta("bar")

#warning[
  Remy'a Bar is currently in *Beta* (`v0.2.1`) and requires #link("/docs/core")[Remy'a Core `v0.2.0`] running in your user session.
]

= Installation

#tabs(
  tab("AUR (prebuilt)", [
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
  ]),
  tab("AUR (source)", [
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core first, then download `remya_bar-0.2.1-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.1")[GitHub Releases]:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_bar-0.2.1-linux-x86_64.tar.zst\ncd remya_bar-0.2.1-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

Installing places the bundle under `$XDG_DATA_HOME/remya/remya_bar/`, adds `remya_bar` to `~/.local/bin`, registers `$XDG_DATA_HOME/remya/apps/remya-bar.json` with Core, and enables `top.remya.bar.service` under `graphical-session.target`. To disable autostart:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

== Runtime and optional dependencies

- *Required*: `gtk-layer-shell` (dynamically linked LGPL), `wayland`, `libxkbcommon`, `sqlite` (notification history), `inter-font`, `noto-fonts-cjk`, `networkmanager`, `bluez`, and Remy'a Core.
- *Optional*: `nvidia-utils` (`libnvidia-ml.so.1` for NVIDIA GPU metrics) and `codexbar-cli` (`codexbar` for AI subscription quota rings).

= Hyprland configuration

Add these bindings to your Hyprland Lua configuration (`~/.config/hypr/hyprland.lua`) to trigger Quick Settings, volume, and brightness OSD controls over D-Bus:

```lua
local barShortcutSignal = 'gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.'

-- Toggle Quick Settings sidebar
hl.bind(
    "SUPER + A",
    hl.dsp.exec_cmd(barShortcutSignal .. 'ToggleSidebar "$HYPRLAND_INSTANCE_SIGNATURE"')
)

-- Volume and brightness keybindings
hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(barShortcutSignal .. 'VolumeMute "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true }
)
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessUp "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(barShortcutSignal .. 'BrightnessDown "$HYPRLAND_INSTANCE_SIGNATURE"'),
    { locked = true, repeating = true }
)
```

Because the notification panel and Quick Settings sidebar animate their own resizing, disable Hyprland's compositor `layersIn` animation on those two layer namespaces so panels do not squash or overshoot:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

= Features

== Status bar pills and layout

Bar reserves a 40-logical-pixel exclusive layer per connected GDK monitor (`top` or `bottom` edge) and adapts automatically when monitors hotplug, change scale, or hide behind fullscreen windows:

- *Workspaces*: Shows active/occupied workspaces, app icons, focused windows, and urgency indicators; supports mouse-wheel switching (`r±1`), back button for special workspaces, and right-click overview.
- *Active window & media*: Displays the focused window title/app and MPRIS media playback controls with optional marquee scrolling.
- *System resources*: Real-time CPU, memory, network throughput, and GPU metrics (including NVIDIA via NVML).
- *Clock & notifications*: Current time/date with optional seconds and unread notification counter.
- *System tray*: Native SNI host and DBusMenu client with configurable overflow folding.
- *Battery & AI quota*: Charge status and CodexBar quota rings across configured AI providers.

== Hover panels and Quick Settings sidebar

Pointing at pills opens floating `BarPopup` panels positioned dynamically for the bar's top or bottom edge:

- *System monitor*: CPU, GPU, memory allocation, and 60-second network traffic graphs.
- *Date & time*: Large clock, world time zones, ISO week numbers, and interactive monthly calendar.
- *Media control*: Album-art adaptive color scheme, interactive track scrubber, and volume slider.
- *Battery & power*: Charge level, wattage draw, battery health, cycle count, and power-profile switching.
- *AI usage*: Per-provider session/weekly quotas, reset countdowns, and daily consumption charts.
- *Quick Settings sidebar*: Network, Bluetooth, audio, night light, Do Not Disturb, power actions, caffeine, screenshot/recording/color-picker shortcuts, and an on-screen keyboard.

== On-Screen Display and notifications

- *Volume & overdrive boost*: Centered OSD capsule supporting up to 150% overdrive volume boost and immediate visual feedback on shortcut presses.
- *Hardware & software brightness*: Automatically distinguishes hardware backlight from `hyprsunset` software dimming, staying visible above fullscreen windows (`v0.2.1+`).
- *Notifications & Do Not Disturb*: Persistent SQLite notification history across restarts with DND filtering and one-click clear.

= Settings and CLI

Launch Bar's settings window from the desktop action (`Settings`), from the Quick Settings sidebar, or via CLI:

#raw("remya_bar --settings [page]", block: true, lang: "fish")

#table(
  columns: 2,
  table.header([Page ID], [Controls]),
  [`layout`], [Top/bottom bar position, pill groups & center group, workspace count (1–10), resource metrics, folded tray apps, sidebar tile order, clock seconds, and on-screen keyboard preview.],
  [`osd`], [Volume step, max volume overdrive (100–150%), brightness step, and minimum `hyprsunset` gamma.],
  [`notifications`], [Do Not Disturb, popup duration, notification sounds, quiet schedule (time window + fullscreen DND), and priority notification apps (calls and per-app allowlist).],
  [`ai-ring`], [AI quota ring providers and display order.],
  [`material-theme`], [Shared Material theme customization synced via Core.],
  [`account`], [Shared Remy'a profile picture editor.],
)

= Changelog

== v0.2.1 (2026-11-18 · Beta)

- Fixed volume, mute, and brightness OSD visibility while an application is fullscreen.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.1")[Release v0.2.1 on GitHub]

== v0.2.0 (2026-11-18 · Beta)

- Added top or bottom bar edge placement (`Bar Settings → Layout`) with animated pill/spacing transitions and flipped cards, menus, tooltips, and OSD.
- Added shared Material theme and profile picture customization; theme loads before the settings window appears.
- Unified monitor views, popups, and settings onto a single Flutter engine and preserved resource history across view rebuilds.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.0")[Release v0.2.0 on GitHub]

== v0.1.0 (2026-11-14 · Beta)

- First beta integrating Core `v0.1.0` for `AppPreferences('remya-bar')` and standalone `remya_bar --settings` window.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0")[Release v0.1.0 on GitHub]

== Earlier development releases

- *`v0.1.0-dev.20261111.0` (2026-11-11)*: Persistent notification history, CodexBar AI quota pill & card, display disconnect/suspend recovery. (#link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[tag])
- *`v0.1.0-dev.20261109.0` (2026-11-09)*: Initial development preview with per-monitor bar, workspaces, media, tray, clock, resources, battery, NVML GPU, and Quick Settings. (#link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[tag])

= In development and roadmap

Features implemented on `main` and `feat/datetime-calendar` after `v0.2.1` (targeting upcoming releases):

- *Weather (`weather`)*: Weather bar pill (icon/temperature/both, weather-tinted or app-themed pill) and hourly/daily Meteocons forecast panel with saved locations.
- *Optional Google account & profile sync (`account`)*: Connect a Google account through Core, sync your Google profile picture, or disconnect and clear local caches.
- *Optional Google Tasks (`tasks`)*: View and edit task lists, Today/Upcoming/All views, and offline pending edits in a dedicated Tasks card.
- *Optional read-only Google Calendar (`calendar`)*: Display selected Google Calendars inside the clock's month, week, and agenda views with meeting/event links (see the #link("/privacy")[Privacy policy] for data handling).
- *Mouse-draggable OSD & redesigned notifications*: Direct pointer dragging on volume/brightness OSD sliders, redesigned notification history and desktop alerts, configurable toast side (`toast-side`), and clearing critical notifications (`clear-critical`).
- *Redesigned Layout settings & Launcher links*: Row-based pill configurator, click-vs-hover trigger selection per card (`click-cards`), a Quick Settings clipboard tile plus Launcher Clipboard and Characters buttons inside the on-screen keyboard panel, and per-output software dimming fixes.
