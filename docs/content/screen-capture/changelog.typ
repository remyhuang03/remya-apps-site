#import "/components.typ": *

#title[Changelog]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Optional fast startup (`resident-startup`, enabled by default) via `top.remya.screen_capture.gui.service` (`--background`) so capture overlays open immediately.
- Left-drag selections now offer both *Copy* (`Ctrl+C`) and *Edit* (`Enter`), while right-drag selections and right-clicks open selection tools with *Scan QR* (copies decoded text and offers to open `http`/`https` links).
- Sharp multi-output previews, separated color picker mode, and region drags confined to the starting display.
- Pointer hints beside the loupe in region mode, immediate `Esc` handling on overlay focus, resize cursors on editor selection handles, Hyprland named workspace support, and a handle for the docked recording toolbar.
- Settings updated to use unified MD3E choice controls from `remya_ui` (requires Remy'a Core `v0.3.0`).
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.4.0")[Release notes on GitHub]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- The shared Material theme is now applied before the capture, editor and settings windows appear.
- Smoother image editing, plus frame stepping and trim handles in the video editor timeline.
- Clearer audio switches in the recording toolbar and smoother toolbar dragging.
- Capture recovers more reliably when a helper stops responding.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[Release notes on GitHub]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- New dedicated settings window (`remya_screen_capture --settings`); recording and color picker preferences are now kept by Remy'a Core.
- The screen now freezes while the capture overlay starts.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[Release notes on GitHub]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- First beta: region, window and scrolling screenshots, annotation editor, screen recording with live drawing, video trimmer and export, and color picker.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[Release notes on GitHub]
