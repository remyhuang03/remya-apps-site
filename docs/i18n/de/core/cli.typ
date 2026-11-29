#import "/components.typ": *

#title[CLI-Referenz]

Jede D-Bus-Methode auf `top.remya.Core1` besitzt einen passenden `remya`-Unterbefehl. Die Ausgabe erfolgt als UTF-8-JSON.

#table(
  columns: 2,
  table.header([Befehl], [Zweck]),
  [`remya get <key>`], [Liest `theme`, `catalog`, `page:<id>`, `system`, `display`, `display-brightness`, `display-gamma`, `night-light`, `hostname`, `date-time`, `network`, `proxy`, `airplane`, `bluetooth`, `sound`, `power`, `battery-saver`, `battery-history:<json>`, `cameras`, `account-information`, `google-account`, `storage`, `printers`, `cleanup`, `startup`, `background`, `accent`, `fonts`, `system-information`, `updates`, `about` oder `<app-id>.<key>`.],
  [`remya set <id> <value|->`], [Validiert, speichert atomar und wendet eine System-, Shared- oder App-Einstellung an (`-` liest den Wert von stdin). Enthält `google-account.connect`, `google-account.avatar-sync`, `google-account.disconnect` und `google-account.cancel`.],
  [`remya google-calendar <json|->`], [Liest Google-Kalender und aufgelöste wiederkehrende Termine für das verbundene Konto (`-` liest JSON von stdin).],
  [`remya google-tasks <json|->`], [Führt eine kontogebundene Google-Tasks-Operation aus (`-` liest JSON von stdin).],
  [`remya replace <app>.<key> <json|-> <rev>`], [Revisionsgeprüfter Schreibvorgang für eine App-Einstellung (`-` liest JSON von stdin).],
  [`remya manage <feature>`], [Erfasst den aktuellen Live-Snapshot einer Systemfunktion und beginnt mit deren Verwaltung.],
  [`remya resolve <feature> <source>`], [Löst einen Konflikt mit `system` oder `settings` auf (oder `keep` / `revert` für ausstehende `display`-Modusänderungen).],
  [`remya install-appimage <path>`], [Installiert ein AppImage und zeigt den Fortschritt in Settings an.],
  [`remya list` / `remya search <query>`], [Listet Katalog-Steuerelemente und registrierte App-Einstellungen auf oder durchsucht sie.],
  [`remya open [page]` / `remya open-app <id> [page]`], [Öffnet Settings oder startet `[Desktop Action settings]` einer App mit `--settings [page]`.],
  [`remya watch [theme|all]`], [Streamt `Changed`-Signale als JSON-Zeilen.],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [Aktualisiert Live-Beobachtungen, startet das System neu, schließt die Settings-GUI oder beendet `remyad`.],
)

Was `manage` und `resolve` bedeuten, erfährst du unter #link("/docs/core/settings-model")[Einstellungsmodell].
