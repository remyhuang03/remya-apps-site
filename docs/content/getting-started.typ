#import "../components.typ": *

#title[Getting started]

Remy'a Apps is a suite of Material Design 3 Expressive desktop applications built for Arch Linux (`x86_64`) and Hyprland. Every GUI application depends only on #link("/docs/core")[Remy'a Core], so you can install and run each app independently.

= Requirements

- Arch Linux (`x86_64`) or a compatible distribution.
- A running Hyprland Wayland session.
- `systemd` user session (`graphical-session.target`) for resident daemons (`top.remya.core.service`, `top.remya.bar.service`, and Launcher's clipboard/apps services).
- An AUR helper such as `paru` or `yay`, or tools to extract `.tar.zst` archives (`tar`, `zstd`, `python`).

#note[
  Maturity varies across the suite. Core, Bar, and Screen Capture are in *Beta*; Launcher and Settings are *Dev* previews; Screen Locker is a private *Preview*. Always install or upgrade Core first so shared schemas and the `top.remya.Core1` D-Bus service stay compatible.
]

= Current versions and packages

#release-table()

= Installation

#tabs(
  tab("Beta apps (prebuilt)", [
    Install Core, Bar, and Screen Capture using prebuilt `x86_64` AUR packages:
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin", block: true, lang: "fish")
  ]),
  tab("Beta apps (source)", [
    Build the same beta releases from tagged source via AUR:
    #raw("paru -S remya-core remya-bar remya-screen-capture", block: true, lang: "fish")
  ]),
  tab("Dev previews (git)", [
    Install Launcher and Settings development snapshots alongside Core:
    #raw("paru -S remya-core-bin remya-launcher-git remya-settings-git", block: true, lang: "fish")
    For Launcher's background index and Wayland clipboard history, enable its user units:
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("Manual release archive", [
    Download the `.tar.zst` archive and `SHA256SUMS` for Core first, then for each app from its GitHub Releases page:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_core-0.2.0-linux-x86_64.tar.zst\ncd remya_core-0.2.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
    When installing Core manually outside pacman, run `sudo python tool/install_system_updater.py` separately if you want the privileged `remya-core-update` helper.
  ]),
)

#tip[
  The AUR packages for `remya-core` and `remya-core-bin` automatically install the `remya-core-update` binary and polkit rule. Individual app documentation pages list app-specific runtime packages such as `gpu-screen-recorder`, `ffmpeg`, `mpv`, or `ripgrep`.
]

= XDG directories and shared state

Remy'a follows XDG base directories (using absolute paths only; relative XDG variables fall back to defaults under `$HOME`):

#table(
  columns: 2,
  table.header([Purpose], [Default location]),
  [System settings], [`~/.config/remya/system/`],
  [Shared theme, accent & AI config], [`~/.config/remya/shared/`],
  [App preferences (Core-managed)], [`~/.config/remya/<app>/settings.toml`],
  [App preference registrations], [`~/.local/share/remya/apps/<id>.json`],
  [Daemon state & SQLite databases], [`~/.local/state/remya/`],
  [Cache (avatars, previews, Calendar)], [`~/.cache/remya/`],
)

= Explore the suite

Each application has a dedicated documentation page covering installation, shortcuts, features, settings, changelog, and upcoming work:

- #link("/docs/core")[Remy'a Core] — shared `remyad` daemon, `remya` CLI, `top.remya.Core1` D-Bus API, and system updater.
- #link("/docs/bar")[Remy'a Bar] — status bar, workspaces, media, system monitor, AI quota, notifications, OSD, and Quick Settings.
- #link("/docs/screen-capture")[Remy'a Screen Capture] — screenshots, scrolling capture, annotation editor, recording, and color picker.
- #link("/docs/launcher")[Remy'a Launcher] — keyboard-first app/file/web search, calculator, Emoji 18, and clipboard history.
- #link("/docs/settings")[Remy'a Settings] — disposable MD3E settings GUI for system and Remy'a app preferences.
- #link("/docs/screen-locker")[Remy'a Screen Locker] — early GPUI + `gpui-m3` lock screen UI preview.

Suite-wide release notes and forward plans are maintained in #link("/docs/changelog")[Changelog] and #link("/docs/roadmap")[Roadmap].
