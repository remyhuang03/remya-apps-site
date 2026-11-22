#import "/components.typ": *

#title[Using Bar]

Bar appears on every connected monitor, at the top or bottom edge. It adjusts by itself when you plug in or remove a monitor or change its scale, and hides behind fullscreen windows.

= Bar items

- *Workspaces*: shows active and occupied workspaces, the apps on them, the focused window, and workspaces that need attention. Scroll to switch workspace, use the back button to leave a special workspace, and right-click for an overview.
- *Current window & media*: the title and app of the focused window, plus media controls for whatever is playing. Long titles can scroll.
- *System resources*: live CPU, memory, network and GPU usage, including NVIDIA cards.
- *Clock & notifications*: time and date (seconds optional) and a count of unread notifications.
- *Tray*: icons and menus from apps running in the background. Apps you rarely need can be folded away.
- *Battery & AI usage*: charge status and usage rings for your AI subscriptions (needs the optional `codexbar-cli`).

= Panels

Point at a bar item to open a detailed panel next to it:

- *System monitor*: CPU, GPU and memory use, and a 60-second network traffic graph.
- *Date & time*: a large clock, world time zones, week numbers and a monthly calendar.
- *Media*: colors matched to the album art, a seek bar and a volume slider.
- *Battery & power*: charge level, power draw, battery health and cycle count, and power-profile switching.
- *AI usage*: per-provider session and weekly limits, time until they reset, and daily usage charts.

= Quick Settings

Press #kbd("Super") + #kbd("A") (after you #link("/docs/bar/shortcuts")[set up shortcuts]) to open the Quick Settings sidebar. It has network, Bluetooth, audio, night light, Do Not Disturb, power actions, a keep-awake toggle, shortcuts for screenshots, screen recording and the color picker, and an on-screen keyboard.

= Volume, brightness & notifications

- *Volume pop-up*: shows each change as you press the volume keys. You can boost volume up to 150%.
- *Brightness pop-up*: works with both real screen backlights and software dimming, and stays visible over fullscreen apps.
- *Notifications*: your history is kept across restarts. Do Not Disturb silences pop-ups, and you can clear everything with one click.
