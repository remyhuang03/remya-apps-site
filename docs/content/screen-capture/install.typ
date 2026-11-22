#import "/components.typ": *

#title[Install & update]

#app-meta("screen-capture")

Screen Capture requires #link("/docs/core")[Remy'a Core] `v0.2.0`. The commands below install both.

#tabs(
  tab("AUR (prebuilt)", [
    #raw("paru -S remya-core-bin remya-screen-capture-bin", block: true, lang: "fish")
  ]),
  tab("AUR (source)", [
    #raw("paru -S remya-core remya-screen-capture", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core first, then download `remya_screen_capture-0.3.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[GitHub Releases], and run:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_screen_capture-0.3.0-linux-x86_64.tar.zst\ncd remya_screen_capture-0.3.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

= System packages

Screen Capture relies on a few system packages. The second line is only needed for screen recording and the video editor.

#raw("sudo pacman -S grim wl-clipboard gtk-layer-shell wayland wayland-protocols inter-font fontconfig\nsudo pacman -S gpu-screen-recorder ffmpeg mpv libepoxy", block: true, lang: "fish")

= Update

Update with your AUR helper (for example `paru -Syu`), or repeat the archive steps with a newer release.

Next: #link("/docs/screen-capture/shortcuts")[set up shortcuts].
