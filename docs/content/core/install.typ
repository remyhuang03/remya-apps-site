#import "/components.typ": *

#title[Install & update]

#app-meta("core")

= Install

#tabs(
  tab("Arch Linux (AUR)", [
    Install the prebuilt binary package:
    #raw("paru -S remya-core-bin", block: true, lang: "fish")
    Or build from source:
    #raw("paru -S remya-core", block: true, lang: "fish")
  ]),
  tab("Other Linux (Release archive)", [
    Download `remya_core-0.3.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[GitHub Releases]. Check the download, unpack it and run the installer:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_core-0.3.0-linux-x86_64.tar.zst\ncd remya_core-0.3.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
    To also install the optional system updater:
    #raw("sudo python tool/install_system_updater.py", block: true, lang: "fish")
  ]),
)

Core starts automatically with your session. There is nothing else to set up.

= Update

If you installed from the AUR, update with your AUR helper as usual. Update Core first, before any other Remy'a app.

#note[
  *Coming from the old all-in-one Settings package?* Your existing configuration is not moved over automatically. Follow #link("https://github.com/remyhuang03/remya-core/blob/v0.3.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] to move the files by hand.
]
