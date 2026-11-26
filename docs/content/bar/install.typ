#import "/components.typ": *

#title[Install & update]

#app-meta("bar")

#note[
  Bar `v0.3.0` requires #link("/docs/core")[Remy'a Core] `v0.3.0`. Install or update Core first, then Bar.
]

= Install

#tabs(
  tab("AUR (prebuilt)", [
    #raw("paru -S remya-core-bin remya-bar-bin", block: true, lang: "fish")
  ]),
  tab("AUR (source)", [
    #raw("paru -S remya-core remya-bar", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Install Core first, then download `remya_bar-0.3.0-linux-x86_64.tar.zst` and `SHA256SUMS` from #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.3.0")[GitHub Releases]. Check the download, unpack it and run the installer:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_bar-0.3.0-linux-x86_64.tar.zst\ncd remya_bar-0.3.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
  ]),
)

For GPU usage on NVIDIA cards, also install `nvidia-utils`. For AI subscription usage rings, install `codexbar-cli`. Both are optional.

= Update

If you installed from the AUR, update with your AUR helper as usual. Always update Core before Bar.

= Start automatically

After installing, Bar starts on its own whenever you log in to your graphical session. To turn that off and stop Bar now:

#raw("systemctl --user disable --now top.remya.bar.service", block: true, lang: "fish")

To turn it back on:

#raw("systemctl --user enable --now top.remya.bar.service", block: true, lang: "fish")

Next: #link("/docs/bar/shortcuts")[set up shortcuts].
