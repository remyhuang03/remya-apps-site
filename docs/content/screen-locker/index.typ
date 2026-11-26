#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker is a Material Design 3 Expressive lock screen for Hyprland, designed for fast startup, colors that follow your Material theme, and smooth, springy motion.

#warning[
  Screen Locker is in *early private development*. The default build is a *UI preview* with sample data. An opt-in `secure-lock` candidate exists for isolated testing, but *do not replace your daily-use locker yet* — physical suspend/resume pilot checks and security sign-off are still open, and there are no public packages or downloads.
]

= What the preview shows

The default build opens an interactive preview window demonstrating the lock screen's look and behavior:

- Several layouts and color presets, including a centered default, a split layout, a minimal one, and a dimmed style.
- Every sign-in state: typing, Caps Lock on, checking, wrong password, fingerprint (including no match), locked out, powering off, success, and unlocking.
- A privacy mode that hides weather, media and calendar details.
- Options for fullscreen, reduced motion, showing seconds, and a 12-hour clock.

= Opt-in session-lock candidate

When built with the `secure-lock` feature and invoked with `--lock`, Screen Locker supports isolated Wayland session locking:

- *Per-output lock surfaces* — acquires Wayland `ext-session-lock-v1` with opaque Material Design 3 Expressive surfaces across every Hyprland monitor.
- *Linux-PAM password unlock* — verifies your password through a dedicated `remya-screen-locker` PAM service and releases the lock only after compositor acknowledgment.
- *Hypridle & logind integration* — responds to `loginctl lock-session` for idle and pre-sleep locking.
- *Private appearance settings* — reads optional `theme` (`system`, `dark`, or `light`) and `reduced_motion` preferences from `remya-screen-locker/settings.json` after lock confirmation, while keeping calendar, network, notifications, media, and user identity hidden.

The lock screen uses your shared Material theme from #link("/docs/core")[Remy'a Core], and falls back to an opaque dark palette if Core isn't running.

See #link("/docs/screen-locker/whats-next")[What's next] for the remaining gates before a public release.
