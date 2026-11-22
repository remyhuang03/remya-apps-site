#import "/components.typ": *

#title[Configuration & internals]

= Preferences

Since `v0.2.0`, recording and color picker preferences live in Remy'a Core under `AppPreferences('remya-screen-capture')`. The settings window (`--settings [page]`) exposes these pages:

#table(
  columns: 2,
  table.header([Page ID], [Keys]),
  [`recording`], [Default toggles for system audio, microphone, and cursor capture.],
  [`color-picker`], [Pick action (`copyAndOpen`, `copyOnly`, `openOnly`), default format, enabled formats list, uppercase formatting, history size (0–128).],
  [`material-theme`], [Shared Material theme synced through #link("/docs/core")[Remy'a Core].],
)

= Capture pipeline

- *Freeze on launch*: the desktop is frozen while the overlay initializes, so transient UI is captured.
- *Scrolling capture*: auto-scrolling through `zwlr_virtual_pointer_v1`, with PNG stitching done in Rust.
- *Recording*: GPU Screen Recorder backend.
- *Video editor*: `libmpv` for frame-accurate preview and `ffmpeg` for trimming and export.
- *Clipboard*: Wayland clipboard via `wl-clipboard`.

= Dependencies

#table(
  columns: 2,
  table.header([Purpose], [Arch packages]),
  [Screenshots, clipboard, UI], [`grim`, `wl-clipboard`, `gtk-layer-shell`, `wayland`, `wayland-protocols`, `inter-font`, `fontconfig`],
  [Recording and video editor], [`gpu-screen-recorder`, `ffmpeg`, `mpv`, `libepoxy`],
)

= Background service (unreleased)

On `main` after `v0.3.0`, an optional `top.remya.screen_capture.gui.service` keeps a warm process running (`--background`) so overlays appear instantly. It respects an explicit user toggle (the `startup` preference).

= Tech stack

Flutter 3.47.9 · Rust 2024 · GPU Screen Recorder · libmpv · FFmpeg. Licensed under PolyForm Noncommercial 1.0.0.

Source: #link("https://github.com/remyhuang03/remya-screen-capture")[remyhuang03/remya-screen-capture].
