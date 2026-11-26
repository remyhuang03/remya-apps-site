#import "/components.typ": *

#title[Install & update]

#app-meta("launcher")

Launcher requires #link("/docs/core")[Remy'a Core] `v0.3.0`. Install or update Core first, then Launcher.

#tabs(
  tab("AUR (prebuilt)", [
    Install Core and Launcher:
    #raw("paru -S remya-core-bin remya-launcher-bin", block: true, lang: "fish")
  ]),
  tab("AUR (source)", [
    #raw("paru -S remya-core remya-launcher", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core `v0.3.0` first, then download `remya_launcher-0.1.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0")[GitHub Releases], and run:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_launcher-0.1.0-linux-x86_64.tar.zst\ncd remya_launcher-0.1.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

= Turn on background helpers

Launcher uses background user services to keep your installed-apps list up to date, record clipboard history, and optionally prewarm the window when *Fast startup* is enabled in #link("/docs/launcher/settings")[Settings]. The installer enables them automatically, or you can enable them manually:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service top.remya.launcher.gui.service", block: true, lang: "fish")

= System packages

Launcher needs `gtk-layer-shell` and `inter-font`. Two more are optional:

- `ripgrep` lets you search inside file contents.
- `wl-clipboard` enables the *Copy file* action.

#raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")

= Update

Update with your AUR helper (for example `paru -Syu`), or repeat the archive steps with a newer release. Always update Core before Launcher.

Next: #link("/docs/launcher/shortcuts")[set up shortcuts].
