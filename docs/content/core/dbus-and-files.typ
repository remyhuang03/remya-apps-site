#import "/components.typ": *

#title[D-Bus & files]

= D-Bus

- *Interface*: `top.remya.Core1` on the session bus, object path `/top/remya/Core1`.
- *Activation*: `$XDG_DATA_HOME/dbus-1/services/top.remya.Core1.service` starts `remyad` on demand.
- *systemd*: `$XDG_DATA_HOME/systemd/user/top.remya.core.service` is enabled under `graphical-session.target`.

= Installed files

- `remyad`, `remya-core-update` and `remya` are installed into `$XDG_DATA_HOME/remya/remya_core/`, with `~/.local/bin/remya` symlinked.
- Configuration lives under `$XDG_CONFIG_HOME/remya/` (see #link("/docs/core/settings-model")[Settings model]); app schemas under `$XDG_DATA_HOME/remya/apps/`.

= Hyprland files

Core writes only these documented files under `$XDG_CONFIG_HOME/hypr/`, and refuses to modify any that fail strict parsing:

- `remya-settings/*.lua`
- `monitors.lua`
- `hyprsunset.conf`
- `hypridle.conf`
- `hyprpaper.conf`

= System updater

- *Packaged installs*: `/usr/lib/remya-core/remya-core-update`.
- *Source installs* (`sudo python tool/install_system_updater.py`): `/usr/local/libexec/remya-core-update`, with a per-user polkit rule.

#note[
  Core performs no automatic migration from the pre-split all-in-one Settings package. See #link("https://github.com/remyhuang03/remya-core/blob/v0.1.0/docs/xdg-layout.md#moving-existing-configuration")[Moving existing configuration] for the exact file paths.
]
