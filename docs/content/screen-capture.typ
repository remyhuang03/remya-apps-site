#import "../components.typ": *

#title[Remy'a Screen Capture]

Remy'a Screen Capture combines region, window, full-screen, and vertical scrolling screenshots, an image annotation editor, GPU-accelerated screen recording with live drawing and timeline trimming, and a screen color picker in one keyboard-centric Hyprland application.

#app-meta("screen-capture")

#warning[
  Remy'a Screen Capture is currently in *Beta* (`v0.3.0`) and requires #link("/docs/core")[Remy'a Core `v0.2.0`].
]

= Installation

#tabs(
  tab("AUR (prebuilt)", [
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
  ]),
  tab("AUR (source)", [
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core first, then download `remya_screen_capture-0.3.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[GitHub Releases]:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_screen_capture-0.3.0-linux-x86_64.tar.zst\ncd remya_screen_capture-0.3.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

== System dependencies

On Arch Linux, install the runtime libraries for screenshots, Wayland clipboard, recording, and video trimming/export:

#raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\n# Required for screen recording and the video editor\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")

= Hyprland keybindings and CLI

Add these bindings to your Hyprland Lua configuration (`~/.config/hypr/hyprland.lua`). Use the full path `~/.local/bin/remya_screen_capture` if `~/.local/bin` is not in your compositor's `PATH`:

```lua
-- Screenshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- Screen recording
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture --record"))

-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture --color-picker"))
```

#table(
  columns: 2,
  table.header([Command], [Action]),
  [`remya_screen_capture`], [Open the screenshot region/window/scroll overlay.],
  [`remya_screen_capture --record`], [Open the recording region setup or toggle an active recording session.],
  [`remya_screen_capture --color-picker` / `--mode color`], [Launch directly in color picker mode.],
  [`remya_screen_capture --settings [page]`], [Open Screen Capture settings (`recording`, `color-picker`, or `material-theme`).],
)

= Features

== Screenshots and scrolling capture

- *Freeze-on-launch overlay*: Freezes the desktop immediately while the capture UI initializes so transient menus and hover states stay captured.
- *Full-scenario capture*: Select a custom region, pick a window, capture the entire output, or perform automatic vertical scrolling capture (powered by `zwlr_virtual_pointer_v1` auto-scrolling and Rust PNG stitching).
- *Pixel-precise keyboard nudging*: Nudge the selection bounds by `1px` with Arrow keys or `10px` with `Shift` + Arrow keys.

== Image annotation editor

After capturing a screenshot, annotate and crop directly inside the built-in editor:

#table(
  columns: 2,
  table.header([Shortcut], [Action]),
  [`Ctrl` + `Z` / `Ctrl` + `Y`], [Undo / redo annotation or crop changes.],
  [`Ctrl` + `C` / `Ctrl` + `S`], [Copy image to Wayland clipboard / save to Pictures.],
  [`Ctrl` + `D`], [Duplicate selection.],
  [`[` / `]`], [Decrease / increase brush or stroke size.],
  [`Ctrl` + `+` / `-` / `0` / `1`], [Zoom in, zoom out, fit view, or reset to 100%.],
  [`Space` + drag], [Pan across the zoomed canvas.],
  [`Enter` / `Delete`], [Confirm active crop / delete selected annotation.],
  [`Esc`], [Cancel active tool or dismiss editor.],
)

== Screen recording and video editor

- *GPU Screen Recorder backend*: Low-overhead capture with configurable system audio, microphone, and cursor visibility.
- *Live recording HUD*: Annotate on top of your screen during recording using a marker pen or fading laser pointer (`[` / `]` to adjust stroke width, `Ctrl` + `Backspace` to clear).
- *Video trimmer & export*: Frame-by-frame `libmpv` preview, exact start/end trim selection, and `ffmpeg` export to *MP4*, *WebM*, *GIF*, or *MKV* (with system and microphone audio mixing in MP4/WebM/MKV).

== Color picker

- *Live magnification & sampling*: Move the loupe to any pixel, press `Enter` or `Space` to pick, `F` to cycle formats, and `H` to open saved sampling history.
- *9 color formats*: `HEX`, `RGB`, `HSL`, `HSV`, `OKLCH`, `Hypr`, `Float`, `CMYK`, and `Lab`, plus contrast checking, shade palettes, uppercase toggle, and HSL tuning.

= Settings

Open preferences with `remya_screen_capture --settings` or from the desktop entry's `Settings` action:

- *Recording (`recording`)*: Default toggles for system audio, microphone, and cursor recording.
- *Color picker (`color-picker`)*: Pick action (`copyAndOpen`, `copyOnly`, `openOnly`), default format, enabled formats list, uppercase formatting, and history size (0–128).
- *Material theme (`material-theme`)*: Shared Material theme synced through Remy'a Core.

= Changelog

== v0.3.0 (2026-11-18 · Beta)

- Added shared Material theme selection applied before capture, editor, and settings windows appear.
- Improved image-editor interactions and video-editor timeline frame-stepping and trim handles.
- Refined recording HUD audio toggles, reduced toolbar drag redraw scope, and added bounded timeouts/watch recovery for capture helpers.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[Release v0.3.0 on GitHub]

== v0.2.0 (2026-11-14 · Beta)

- Moved recording and color picker preferences to Core `AppPreferences('remya-screen-capture')` and added `remya_screen_capture --settings`.
- Added desktop freeze during overlay startup.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[Release v0.2.0 on GitHub]

== v0.1.0 (2026-11-13 · Beta)

- First beta with screenshots, scrolling capture, annotation editor, GPU Screen Recorder capture + video editor, and color picker.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[Release v0.1.0 on GitHub]

= In development and roadmap

Changes merged on `main` after `v0.3.0` for the next release:

- *Configurable resident startup (`startup` / `--background`)*: Optional `top.remya.screen_capture.gui.service` background warm process so capture overlays appear instantly when triggered while respecting an explicit user toggle.
- *Multi-output sharpness & separated color picking*: Improved HiDPI multi-monitor preview sharpness and decoupled color-picker overlay flow.
- *Display-confined region drags*: Prevents region selection drags from unintentionally crossing output boundaries.
- *Unified MD3E choice controls*: Adopted shared segmented/choice components from `remya_ui`.
