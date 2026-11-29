#import "/components.typ": *

#title[Befehlszeile]

Die ausführbare Datei heißt `remya_launcher` und wird nach `~/.local/bin` installiert.

#table(
  columns: 2,
  table.header([Flag], [Verhalten]),
  [`--toggle`], [Zeigt Launcher an oder blendet ihn aus, wenn er bereits geöffnet ist.],
  [`--clipboard`], [Öffnet direkt im Bereich Zwischenablage.],
  [`--characters`], [Öffnet direkt im Bereich Zeichen (Emojis & Symbole).],
  [`--settings [page]`], [Öffnet die Einstellungen, optional auf einer bestimmten Seite (siehe #link("/docs/launcher/internals")[Konfiguration & Interna]).],
  [`--background`], [Startet einen vorgewärmten residenten Prozess, ausgeführt von `top.remya.launcher.gui.service`, wenn *Schnellstart* aktiviert ist.],
  [`--quit`], [Schließt ein bestehendes Launcher-Fenster oder eine residente Instanz.],
  [`--preview=<name>`], [Öffnet Design-Vorschauzustände mit Beispieldaten: `empty`, `results`, `calculator`, `files`, `web`, `actions`, `quick-pick`, `clipboard` oder `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`.],
)
