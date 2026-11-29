#import "/components.typ": *

#title[Install & update]

#app-meta("settings")

Settings needs #link("/docs/core")[Remy'a Core `v0.3.0`]. Install or update Core first.

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("Other Linux (Release archive)", [
    Install Core `v0.3.0` first. Then download `remya_settings-0.1.0-dev.20261126.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[GitHub Releases], and run:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_settings-0.1.0-dev.20261126.0-linux-x86_64.tar.zst\ncd remya_settings-0.1.0-dev.20261126.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

#note[
  The camera preview under *Bluetooth & devices* needs `pipewire` and `gstreamer` 1.28 or newer with its base plugins.
]

= Open Settings

Start *Remy'a Settings* from your application menu, or run:

#raw("remya_settings", block: true, lang: "fish")

You can also use `gtk-launch top.remya.settings`.

= Set up keyboard bindings

Optionally add a shortcut in `~/.config/hypr/hyprland.lua` to open Settings from anywhere:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= Update

If you installed from the AUR, update with your AUR helper as usual. Always update Core before Settings.
