#import "/components.typ": *

#title[Install]

All apps install from the Arch User Repository (AUR) or from a release archive. Core is pulled in alongside every app — install or update it first so the apps stay compatible.

= Current versions

#release-table()

= Install commands

#tabs(
  tab("Beta apps (prebuilt)", [
    Install Core, Bar, Screen Capture and Launcher as ready-made packages:
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    If you install Launcher, turn on its background app index and clipboard history with:
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("Beta apps (from source)", [
    Build the same beta releases from source:
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
  ]),
  tab("Dev previews", [
    Install the latest Settings development build alongside Core:
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
  ]),
  tab("Release archive", [
    Download the `.tar.zst` archive and its `SHA256SUMS` file for Core first, then for each app, from the links in the table above. Check and install each one:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_core-0.3.0-linux-x86_64.tar.zst\ncd remya_core-0.3.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
    You need `tar`, `zstd` and `python`. If you install Core this way and want the system update helper too, also run `sudo python tool/install_system_updater.py` from the same folder.
  ]),
)

#tip[
  The AUR Core packages (`remya-core` and `remya-core-bin`) already include the system update helper. Some apps need extra packages, such as `gpu-screen-recorder`, `ffmpeg`, `mpv` or `ripgrep` — each app's install page lists them.
]

= Background services

A few parts of the suite keep running in the background after login, so apps open quickly and stay in sync:

- *Core* — always on; shares your theme, account and settings with every app.
- *Bar* — the bar itself runs as a background service.
- *Launcher* — optional helpers keep the app list and clipboard history ready (turned on with the command in the *Beta apps (prebuilt)* tab), plus an optional resident GUI service for faster startup.
- *Screen Capture* — optional resident mode (`--background`) keeps the app ready in the background.

These start with your graphical session, so your system needs a normal `systemd` user session (the default on Arch).

= Per-app install pages

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]
