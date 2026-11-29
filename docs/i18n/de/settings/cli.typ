#import "/components.typ": *

#title[Befehlszeile]

Die ausführbare Datei heißt `remya_settings` und wird nach `~/.local/bin` installiert.

= Befehle und Flags

#table(
  columns: 2,
  table.header([Befehl], [Verhalten]),
  [`remya_settings`], [Öffnet das Fenster von Remy'a Settings.],
  [`remya_settings --gui [page]`], [Öffnet Settings direkt auf einer bestimmten Seiten-ID (wird von `remyad` beim Starten der GUI verwendet).],
  [`gtk-launch top.remya.settings`], [Startet Settings über seinen XDG-Desktop-Eintrag.],
)

= Settings über Remy'a Core steuern

Settings ist ein schließbares Frontend über #link("/docs/core")[Remy'a Core]. Du kannst das Fenster auch über die `remya`-CLI öffnen oder schließen:

#table(
  columns: 2,
  table.header([Befehl], [Verhalten]),
  [`remya open [page]`], [Öffnet Remy'a Settings, optional auf einer bestimmten Seite.],
  [`remya close`], [Schließt das Settings-Fenster, ohne `remyad` zu beenden.],
)

Wie du Einstellungen direkt über die Befehlszeile liest und schreibst, erfährst du in der #link("/docs/core/cli")[Remy'a-Core-CLI-Referenz].
