#import "/components.typ": *

#title[What's next]

Active work on `main` and `feat/google-calendar` after `v0.2.0`, not yet tagged:

- *Shared Google account service*: PKCE S256 + OpenID Connect desktop OAuth flow, with tokens stored in the Secret Service keyring (`libsecret`). Supports identity-only sign-in (`openid email`), optional `profile` avatar sync, incremental `calendar.readonly` snapshots, and `tasks` read/write. See the #link("/privacy")[Privacy policy].
- *Display dimming & safe brightness floors*: per-output `hyprsunset` dimming isolation, and an opt-in `REMYA_BACKLIGHT_RAW_ONE` environment variable for panels verified at raw backlight `1`.
- *Unified MD3E choice controls*: shared `SettingsSegmentedButton` and `SettingsChoice` controls in `remya_ui`, adopted across Settings, Bar, Launcher and Screen Capture.

See the #link("/docs/start/roadmap")[overall roadmap] for other apps.
