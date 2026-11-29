#import "/components.typ": *

#title[Referencia de CLI]

Cada método D-Bus en `top.remya.Core1` tiene un subcomando `remya` equivalente. La salida es JSON en UTF-8.

#table(
  columns: 2,
  table.header([Comando], [Propósito]),
  [`remya get <key>`], [Lee `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about` o `<app-id>.<key>`.],
  [`remya set <id> <value|->`], [Valida, persiste de forma atómica y aplica una configuración del sistema, compartida o de aplicación (`-` lee el valor desde stdin). Incluye `google-account.connect`, `google-account.avatar-sync`, `google-account.disconnect` y `google-account.cancel`.],
  [`remya google-calendar <json|->`], [Lee calendarios de Google y eventos recurrentes expandidos para la cuenta conectada (`-` lee JSON desde stdin).],
  [`remya google-tasks <json|->`], [Ejecuta una operación de Google Tasks vinculada a la cuenta (`-` lee JSON desde stdin).],
  [`remya replace <app>.<key> <json|-> <rev>`], [Escritura con comprobación de revisión para una preferencia de aplicación (`-` lee JSON desde stdin).],
  [`remya manage <feature>`], [Captura la instantánea en vivo actual de una función del sistema y comienza a gestionarla.],
  [`remya resolve <feature> <source>`], [Resuelve un conflicto con `system` o `settings` (o `keep` / `revert` para cambios pendientes de modo de `display`).],
  [`remya install-appimage <path>`], [Instala una AppImage y muestra su progreso en Settings.],
  [`remya list` / `remya search <query>`], [Lista o busca controles del catálogo y configuraciones de aplicaciones registradas.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Abre Settings o lanza `[Desktop Action settings]` de una aplicación con `--settings [page]`.],
  [`remya watch [theme|all]`], [Transmite señales `Changed` como líneas JSON.],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [Actualiza observaciones en vivo, reinicia el sistema, cierra la GUI de Settings o apaga `remyad`.],
)

Consulta #link("/docs/core/settings-model")[Modelo de configuración] para saber qué significan `manage` y `resolve`.
