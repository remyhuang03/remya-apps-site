#import "/components.typ": *

#title[Installation & Updates]

#app-meta("settings")

Settings benötigt #link("/docs/core")[Remy'a Core `v0.3.0`]. Installiere oder aktualisiere Core zuerst.

= Installation

#tabs(
  tab("Arch Linux (AUR)", [
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Installiere zuerst Core `v0.3.0`. Lade dann `remya_settings-0.1.0-dev.20261126.0-linux-x86_64.tar.zst` und `SHA256SUMS` von #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[GitHub Releases] herunter und führe Folgendes aus:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_settings-0.1.0-dev.20261126.0-linux-x86_64.tar.zst\ncd remya_settings-0.1.0-dev.20261126.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

#note[
  Die Kameravorschau unter *Bluetooth & Geräte* benötigt `pipewire` und `gstreamer` 1.28 oder neuer samt Base-Plugins.
]

= Settings öffnen

Starte *Remy'a Settings* über dein Anwendungsmenü oder führe aus:

#raw("remya_settings", block: true, lang: "fish")

Du kannst auch `gtk-launch top.remya.settings` verwenden.

= Tastenkombinationen einrichten

Füge optional ein Kürzel in `~/.config/hypr/hyprland.lua` hinzu, um Settings von überall aus zu öffnen:

```lua
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("remya_settings"))
```

= Aktualisierung

Wenn du über das AUR installiert hast, aktualisiere wie gewohnt mit deinem AUR-Helper. Aktualisiere immer zuerst Core und danach Settings.
