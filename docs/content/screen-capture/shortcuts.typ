#import "/components.typ": *

#title[Set up shortcuts]

Add these lines to your Hyprland configuration (`~/.config/hypr/hyprland.lua`) to open Screen Capture with a key press:

```lua
-- Screenshot
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("remya_screen_capture"))

-- Screen recording (press again to stop)
hl.bind("SUPER + R", hl.dsp.exec_cmd("remya_screen_capture --record"))

-- Color picker
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("remya_screen_capture --color-picker"))
```

#tip[
  If nothing happens, Hyprland may not find the app. Replace `remya_screen_capture` with the full path `~/.local/bin/remya_screen_capture`.
]

#table(
  columns: 2,
  table.header([Shortcut], [What it does]),
  [#kbd("Super") + #kbd("Shift") + #kbd("S")], [Take a screenshot.],
  [#kbd("Super") + #kbd("R")], [Choose an area to record, or stop the current recording.],
  [#kbd("Super") + #kbd("Shift") + #kbd("C")], [Open the color picker.],
)

Shortcuts inside the app are listed on the #link("/docs/screen-capture/screenshots")[screenshots], #link("/docs/screen-capture/recording")[recording] and #link("/docs/screen-capture/color-picker")[color picker] pages.
