#import "/components.typ": *

#title[Changelog]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Shared Google account service: PKCE S256 + OpenID Connect desktop OAuth flow with tokens stored in the Secret Service keyring (`libsecret`), optional profile picture sync, read-only Google Calendar snapshots, and Google Tasks read/write.
- Per-output display dimming isolation via `hyprsunset`, and an opt-in `REMYA_BACKLIGHT_RAW_ONE` environment variable for panels verified at raw backlight `1`.
- Unified MD3E choice controls (`SettingsSegmentedButton` and `SettingChoice`) in `remya_ui`.
- NixOS development shells (`shell.nix`, `nix/flutter-shell.nix`) and debugging guide.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[Release notes]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Shared Material theme and profile picture, editable from any Remy'a app.
- Choose which display a touchscreen belongs to.
- Shows whether each disk volume is encrypted (read-only).
- More reliable: time limits on waiting for credentials, and apps reconnect automatically to live updates.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[Release notes]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- First standalone beta, split out of Settings: the background service, the `remya` command-line tool, storage for app preferences, careful handling of system settings, and the optional system updater.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[Release notes]
