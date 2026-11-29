#import "/components.typ": *

#title[Befehlszeile]

Die ausführbare Datei heißt `remya_screen_capture` und wird nach `~/.local/bin` installiert.

#table(
  columns: 2,
  table.header([Befehl], [Aktion]),
  [`remya_screen_capture`], [Öffnet das Screenshot-Overlay (Bereich, Fenster, Vollbild, Scrollen).],
  [`remya_screen_capture --record`], [Öffnet die Einrichtung des Aufnahmebereichs oder schaltet die laufende Aufnahmesitzung um.],
  [`remya_screen_capture --color-picker` / `--mode color`], [Startet direkt im Farbwähler-Modus.],
  [`remya_screen_capture --settings [page]`], [Öffnet die Einstellungen, optional auf einer bestimmten Seite: `recording`, `color-picker`, `startup` oder `material-theme`.],
  [`remya_screen_capture --background`], [Startet den vorgewärmten residenten Prozess, der von `top.remya.screen_capture.gui.service` genutzt wird, wenn Schnellstart aktiviert ist.],
)
