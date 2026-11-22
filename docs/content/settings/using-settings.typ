#import "/components.typ": *

#title[Using Settings]

= Finding your way

- Press #kbd("Ctrl") + #kbd("F") or #kbd("Ctrl") + #kbd("E") to search all settings. Press #kbd("Esc") to clear the search.
- Press #kbd("Alt") + #kbd("Left") to go back to the previous page.
- The window opens at 1280 × 720 and can shrink to 360 × 600, unless your Hyprland tiling rules size it differently.

= What's available

Settings shows the full list of planned controls. Controls that aren't ready yet stay visible but disabled, marked as *planned*, so you can see what's coming. Today 454 of 764 controls work, across 51 of 72 pages.

#table(
  columns: 3,
  table.header([Category], [Working / total], [What you can do]),
  [AI], [1 / 1], [Shared AI providers and CodexBar integration.],
  [System], [146 / 167], [Display resolution, scale and orientation, Night Light, storage cleanup, device name and system information.],
  [Sound], [15 / 17], [Output and input devices, volume, mute, and per-app audio routing.],
  [Power & battery], [19 / 20], [Battery history, power draw, Energy Saver thresholds, and what happens when you're idle.],
  [Bluetooth & devices], [63 / 67], [Pair Bluetooth devices, mouse, touchpad, keyboard and shortcuts, which display a touchscreen controls, and a camera preview.],
  [Network & internet], [63 / 63], [Connections, Wi-Fi, VPN, proxy settings, and live traffic.],
  [Appearance], [92 / 206], [Shared Material theme, wallpapers, icon and cursor themes, fonts, window appearance, animations, workspaces, and the system bell.],
  [Apps], [32 / 37], [Default apps, installed applications, AppImages, startup apps, and Remy'a apps.],
  [Accounts], [2 / 46], [Your shared Remy'a profile picture and name.],
  [Time & language], [11 / 19], [Clock, time zone, automatic time, language, and region format.],
  [Accessibility], [1 / 106], [Text size. Other accessibility controls are planned.],
  [Privacy & security], [0 / 6], [All controls are still planned.],
  [System updates], [9 / 9], [Check for Arch package updates and install them.],
)

= Remy'a apps

The *Remy'a apps* page lists every Remy'a app you have installed and opens its own settings window. Bar, Launcher and Screen Capture keep their preferences in their own windows rather than inside Settings.

= When the system and your saved settings disagree

If the value you saved for a setting doesn't match what the system is actually using, Settings shows both. Choose *Adopt system* to keep the current system value, or *Apply saved* to restore your saved one.
