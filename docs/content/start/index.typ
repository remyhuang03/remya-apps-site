#import "/components.typ": *

#title[Get started]

Remy'a Apps is a suite of Material Design 3 Expressive desktop apps for Hyprland on Arch Linux. Each app is installed and runs on its own, so you can pick only the ones you want.

= The apps

- #link("/docs/bar")[*Bar*] — a status bar with workspaces, media, system monitor, timers, a shelf, AI usage, notifications, on-screen volume and brightness indicators, and Quick Settings.
- #link("/docs/screen-capture")[*Screen Capture*] — screenshots (including scrolling capture and the current screen), offline text recognition, QR scanning, an annotation editor, screen recording with a trimmer, and a color picker.
- #link("/docs/launcher")[*Launcher*] — a keyboard-first launcher for apps, files, web search, open windows, a calculator, emoji, and clipboard history.
- #link("/docs/settings")[*Settings*] — a system settings app for your desktop, plus a shortcut to every installed Remy'a app's own settings.
- #link("/docs/screen-locker")[*Screen Locker*] — a lock screen that is still an early design preview and not available yet.

Every app also needs *Remy'a Core*. You don't choose it like the apps above: it is a small background service installed once alongside any app, and it keeps your theme, account and settings in sync between them. See #link("/docs/core")[Core] for details.

= Requirements

- Arch Linux on a 64-bit PC (`x86_64`), or a compatible distribution.
- A Hyprland session.
- An AUR helper such as `paru` or `yay` — or, if you prefer, you can install from the downloadable release archives instead.

= Maturity

#note[
  The suite is young and maturity varies by app. Core, Bar, Screen Capture and Launcher are in *Beta*. Settings is a *Dev* preview. Screen Locker is a private *Preview* with no public release. Expect rough edges, and always install or update Core before the apps.
]

= Next steps

- #link("/docs/start/install")[Install] the apps you want.
- Read the #link("/docs/start/release-notes")[release notes] for what changed recently.
