#import "/components.typ": *

#title[Set up shortcuts]

To control Bar from your keyboard, add the bindings below to your Hyprland config (`~/.config/hypr/hyprland.lua`) so your keys open Quick Settings and show the volume and brightness pop-ups. Each binding simply tells Bar which key was pressed.

= Keybindings

#kbd("Super") + #kbd("A") toggles the Quick Settings sidebar. The media and brightness keys on your keyboard change volume and brightness and show Bar's pop-up; they also work while the screen is locked, and volume and brightness repeat while held. You can also drag the volume and brightness pop-up sliders directly with the mouse.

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

= Smooth panel animations

The notification panel and Quick Settings sidebar animate themselves. Add this rule so Hyprland's own open animation doesn't play on top and make them squash or overshoot:

```lua
hl.layer_rule({ match = { namespace = "^top\\.remya\\.bar/(notifications-panel|sidebar)$" }, no_anim = true })
```

You can change the volume and brightness step sizes in #link("/docs/bar/settings")[Settings].
