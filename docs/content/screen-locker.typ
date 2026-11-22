#import "../components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker is a Material Design 3 Expressive lock screen for Hyprland built natively in Rust using GPUI and `gpui-m3`.

#app-meta("screen-locker")

#warning[
  Remy'a Screen Locker is currently an *early UI preview* using sample data in private development. *Do not rely on it to lock your screen yet*: Wayland session-locking (`ext-session-lock-v1`), PAM authentication, AUR packages, and public release archives are not implemented yet.
]

= Overview and architecture

Unlike the Flutter-based Remy'a apps, Screen Locker is built as a standalone native Rust binary using GPU-accelerated GPUI (`0.2.2`) and `gpui-m3` (`0.2.4`) for fast startup, dynamic Material 3 color schemes, shape morphing, and spring motion.

At startup, it queries #link("/docs/core")[Remy'a Core] (with a 2-second timeout) to read the user's shared Material theme and falls back cleanly to a dark baseline palette if Core is unavailable.

= Current UI preview

The current repository builds an interactive preview window supporting layout presets, authentication visual states, idle dimming, and privacy masking:

- *Layout & palette presets (`--preview <name>`)*: `split`, `minimal`, `secondary`, `teal`, and `dimmed` (running without `--preview` opens the default centered layout).
- *Authentication state previews (`--preview <name>`)*: `idle`, `typing`, `caps-lock`, `verifying`, `error`, `fingerprint`, `fingerprint-no-match`, `locked-out`, `power-off`, `success`, and `unlocking`.
- *Standalone CLI flags*: `--privacy` (hide sample weather, media, and calendar details), `--fullscreen`, `--fixed-mask` (show three fixed password shapes), `--no-fingerprint`, `--reduced-motion`, `--seconds`, `--12-hour`, and `--help`.
- *Preview exit*: Press `Ctrl` + `Q` to close the preview window.

= Planned features and roadmap

1. *Wayland `ext-session-lock-v1`*: Native multi-monitor session locking with proper surface lifecycle and primary/secondary screen layouts.
2. *PAM & biometric authentication*: Real password verification and fingerprint support replacing the current UI preview fixtures.
3. *Live desktop status widgets*: Real clock, battery, media, and privacy-aware notification/weather summaries synced safely.
4. *Public source & AUR release*: Once session locking and PAM verification pass security and multi-monitor checks, Screen Locker will be published alongside a Hyprland binding (`SUPER + L` → `remya_screen_locker`).
