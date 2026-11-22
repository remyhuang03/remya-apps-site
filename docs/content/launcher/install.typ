#import "/components.typ": *

#title[Install & update]

#app-meta("launcher")

Launcher requires #link("/docs/core")[Remy'a Core] `v0.2.0`.

#tabs(
  tab("AUR (git)", [
    Install Core and Launcher:
    #raw("paru -S remya-core-bin remya-launcher-git", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core `v0.2.0` first, then download `remya_launcher-0.1.0-dev.20261118.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[GitHub Releases], and run:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_launcher-0.1.0-dev.20261118.0-linux-x86_64.tar.zst\ncd remya_launcher-0.1.0-dev.20261118.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

= Turn on background helpers

Two small helpers run in the background: one keeps the list of installed apps up to date, the other records your clipboard history. Turn them on once:

#raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")

= System packages

Launcher needs `gtk-layer-shell` and `inter-font`. Two more are optional:

- `ripgrep` lets you search inside file contents.
- `wl-clipboard` enables the *Copy file* action.

#raw("sudo pacman -S gtk-layer-shell inter-font ripgrep wl-clipboard", block: true, lang: "fish")

= Update

Update with your AUR helper (for example `paru -Syu`), or repeat the archive steps with a newer release.

Next: #link("/docs/launcher/shortcuts")[set up shortcuts].
