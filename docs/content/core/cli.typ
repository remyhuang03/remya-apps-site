#import "/components.typ": *

#title[CLI reference]

Every D-Bus method on `top.remya.Core1` has a matching `remya` subcommand. Output is UTF-8 JSON.

#table(
  columns: 2,
  table.header([Command], [Purpose]),
  [`remya get <key>`], [Read `theme`, `catalog`, `page:<id>`, `configuration`, `display`, `night-light`, `hostname`, `date-time`, `network`, `background`, `fonts`, `system-information`, `about`, or `<app-id>.<key>`.],
  [`remya set <id> <value>`], [Validate, atomically persist, and apply a system, shared, or app setting.],
  [`remya replace <app>.<key> <json> <rev>`], [Revision-checked write for an app preference.],
  [`remya manage <feature>`], [Capture the current live snapshot of a system feature and start managing it.],
  [`remya resolve <feature> <source>`], [Resolve a conflict with `system` or `settings` (or `keep` / `revert` for pending display mode changes).],
  [`remya list` / `remya search <query>`], [List or search catalog controls and registered app settings.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Open Settings, or launch an app's `[Desktop Action settings]` with `--settings [page]`.],
  [`remya watch [theme|all]`], [Stream `Changed` signals as JSON lines.],
  [`remya reload` / `remya close` / `remya quit`], [Refresh live observations, close the Settings GUI, or shut down `remyad`.],
)

See #link("/docs/core/settings-model")[Settings model] for what `manage` and `resolve` mean.
