#import "/components.typ": *

#title[Internals]

= Stack

Unlike the Flutter-based Remy'a apps, Screen Locker is a standalone native Rust 2024 binary built on GPU-accelerated GPUI `0.2.2` (with vendored `gpui` and `blade-graphics` patches for Wayland `ext-session-lock-v1`) and `gpui-m3` `0.2.4`, which provide dynamic Material 3 color schemes, shape morphing and spring motion.

At startup, the preview queries #link("/docs/core")[Remy'a Core] with a 2-second timeout to read the shared Material theme, falling back to a dark baseline palette if Core is unavailable.

= Preview flags

The default build opens a preview window driven by sample fixtures.

- `--preview <name>` with a layout or palette preset: `split`, `minimal`, `secondary`, `teal`, `dimmed`. Without `--preview`, the default centered layout opens.
- `--preview <name>` with an authentication state: `idle`, `typing`, `caps-lock`, `verifying`, `error`, `fingerprint`, `fingerprint-no-match`, `locked-out`, `power-off`, `success`, `unlocking`.
- Other flags: `--privacy`, `--fullscreen`, `--fixed-mask` (three fixed password shapes), `--no-fingerprint`, `--reduced-motion`, `--seconds`, `--12-hour`, `--help`.
- #kbd("Ctrl") + #kbd("Q") closes the preview window.

= Secure session-lock candidate (`--lock`)

Building with `--features secure-lock` enables `gpui/session-lock` and `pam-development` (Linux-PAM `1.7.3`) and adds `--lock`:

- *Wayland session lock*: acquires `ext-session-lock-v1`, opens opaque `WindowKind::SessionLock` surfaces per output, handles fractional scaling and output hotplug/removal, and retires cleanly on compositor `finished`.
- *PAM & process hardening*: authenticates against the `remya-screen-locker` PAM service (`/usr/lib/pam.d/remya-screen-locker`, overridable at `/etc/pam.d/remya-screen-locker` using `auth substack login` and `PAM_DISALLOW_NULL_AUTHTOK`), issues a single authorized release grant followed by `wl_display.sync`, disables core dumps (`PR_SET_DUMPABLE = 0`), refuses root/setuid and `WAYLAND_DEBUG`, and holds a per-socket `XDG_RUNTIME_DIR` instance guard.
- *Hypridle & private appearance*: integrates with `hypridle` (`inhibit_sleep = 3`) and `loginctl lock-session`. After compositor lock confirmation, it reads optional `${XDG_CONFIG_HOME:-$HOME/.config}/remya-screen-locker/settings.json` (`version: 1`, `theme`: `system` | `dark` | `light`, `reduced_motion`).

= Remaining release gates

- *Physical hardware pilot*: physical suspend/resume, lid events, and external output hotplug recovery on approved hardware.
- *Cross-GPU & accessibility*: cross-GPU Vulkan presentation (NVIDIA client on Intel compositor), physical keyboard layouts, and screen-reader qualification.
- *Fingerprint & public packaging*: optional fingerprint milestone, maintainer security sign-off, public source, AUR packages, and release archives.
