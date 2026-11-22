#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker is a Material Design 3 Expressive lock screen for Hyprland, designed for fast startup, colors that follow your Material theme, and smooth, springy motion.

#warning[
  Screen Locker is an *early design preview* in private development. *Don't rely on it to lock your screen yet* — it can't actually lock your session or check your password, it shows sample data, and there are no public packages or downloads.
]

= What the preview shows

The current preview is an interactive window that demonstrates the lock screen's look and behavior:

- Several layouts and color presets, including a centered default, a split layout, a minimal one, and a dimmed style.
- Every sign-in state: typing, Caps Lock on, checking, wrong password, fingerprint (including no match), locked out, powering off, success, and unlocking.
- A privacy mode that hides weather, media and calendar details.
- Options for fullscreen, reduced motion, showing seconds, and a 12-hour clock.

The lock screen uses your shared Material theme from #link("/docs/core")[Remy'a Core], and falls back to a dark palette if Core isn't running.

See #link("/docs/screen-locker/whats-next")[What's next] for the road to a real release.
