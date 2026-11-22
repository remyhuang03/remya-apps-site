#import "/components.typ": *

#title[Internals]

= Stack

Unlike the Flutter-based Remy'a apps, Screen Locker is a standalone native Rust 2024 binary built on GPU-accelerated GPUI `0.2.2` and `gpui-m3` `0.2.4`, which provide dynamic Material 3 color schemes, shape morphing and spring motion.

At startup it queries #link("/docs/core")[Remy'a Core] with a 2-second timeout to read the shared Material theme. If Core is unavailable it falls back to a dark baseline palette.

= Preview flags

The private repository builds a preview window driven by sample fixtures.

- `--preview <name>` with a layout or palette preset: `split`, `minimal`, `secondary`, `teal`, `dimmed`. Without `--preview`, the default centered layout opens.
- `--preview <name>` with an authentication state: `idle`, `typing`, `caps-lock`, `verifying`, `error`, `fingerprint`, `fingerprint-no-match`, `locked-out`, `power-off`, `success`, `unlocking`.
- Other flags: `--privacy`, `--fullscreen`, `--fixed-mask` (three fixed password shapes), `--no-fingerprint`, `--reduced-motion`, `--seconds`, `--12-hour`, `--help`.
- #kbd("Ctrl") + #kbd("Q") closes the preview window.

= Missing for real locking

- *Session locking*: Wayland `ext-session-lock-v1` with a correct surface lifecycle and primary/secondary monitor layouts.
- *Authentication*: PAM password verification and fingerprint support to replace the preview fixtures.
- *Packaging*: public source, AUR packages and release archives, plus a Hyprland binding (`SUPER + L` → `remya_screen_locker`).
