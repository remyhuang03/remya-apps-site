#import "/components.typ": *

#title[Configuration & internals]

= Tech stack

Bar is built with Flutter (3.47.9) and Material Design 3 Expressive, with Rust (2024 edition) and `gtk-layer-shell`. A single Flutter engine drives the per-monitor bars, floating hover/click cards (`BarPopup`), tooltips and the standalone settings window.

Each bar reserves a 40-logical-pixel exclusive layer on its GDK monitor, at the `top` or `bottom` edge.

= Files and services

Installing:

- places the bundle under `$XDG_DATA_HOME/remya/remya_bar/`;
- adds `remya_bar` to `~/.local/bin`;
- registers Bar's preference schema with Core at `$XDG_DATA_HOME/remya/apps/remya-bar.json` (preferences are read through Core as `AppPreferences('remya-bar')`);
- enables the user unit `top.remya.bar.service` under `graphical-session.target`.

Notification history is stored in SQLite.

= Dependencies

- *Required*: `gtk-layer-shell` (dynamically linked, LGPL), `wayland`, `libxkbcommon`, `sqlite`, `inter-font`, `noto-fonts-cjk`, `networkmanager`, `bluez`, and Remy'a Core.
- *Optional*: `nvidia-utils` (`libnvidia-ml.so.1`, used through NVML for NVIDIA GPU metrics) and `codexbar-cli` (the `codexbar` binary, for AI quota rings).

Other integrations: media uses MPRIS; the tray is a native StatusNotifierItem (SNI) host and DBusMenu client; software dimming uses `hyprsunset`; Google Calendar, Google Tasks and Google profile picture sync use Core's Google OAuth integration.

= Command line

#raw("remya_bar --settings [page]", block: true, lang: "fish")

Opens the settings window, optionally on a specific page:

#table(
  columns: 2,
  table.header([Page ID], [Page]),
  [`layout`], [Layout],
  [`osd`], [On-screen display (includes minimum `hyprsunset` gamma)],
  [`weather`], [Weather],
  [`calendar`], [Calendar],
  [`notifications`], [Notifications],
  [`ai-ring`], [AI quota rings],
  [`tasks`], [Tasks],
  [`material-theme`], [Shared Material theme (synced via Core)],
  [`account`], [Google account and shared profile picture],
)

= Shortcut signals

Bar listens on the session bus at object path `/top/remya/bar` for signals on the `top.remya.bar.Shortcuts` interface. Each signal takes the Hyprland instance signature (`$HYPRLAND_INSTANCE_SIGNATURE`) as its argument:

#table(
  columns: 2,
  table.header([Signal], [Effect]),
  [`ToggleSidebar`], [Toggle the Quick Settings sidebar],
  [`VolumeUp` / `VolumeDown`], [Change volume and show the OSD],
  [`VolumeMute`], [Toggle mute and show the OSD],
  [`BrightnessUp` / `BrightnessDown`], [Change brightness and show the OSD],
)

Example:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

The notification panel and sidebar use the layer namespaces `top.remya.bar/notifications-panel` and `top.remya.bar/sidebar`; disable Hyprland's `layersIn` animation on them (see #link("/docs/bar/shortcuts")[Set up shortcuts]).
