#import "/components.typ": *

#title[Set up shortcuts]

Add this to your Hyprland configuration (`~/.config/hypr/hyprland.lua`). A tap of #kbd("Super") on its own opens or closes Launcher, and #kbd("Super") + #kbd("V") opens clipboard history:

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

Shortcuts for moving around inside Launcher are on the #link("/docs/launcher/search")[Search & launch] page.
