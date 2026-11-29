#import "/components.typ": *

#title[Screenshots & Bearbeitung]

= Screenshot aufnehmen

Drücke dein Screenshot-Tastenkürzel. Der Bildschirm friert sofort ein, sodass geöffnete Menüs und Hover-Effekte genau so bleiben, wie sie waren. Wähle dann aus, was aufgenommen werden soll:

- *Bereich*: mit gedrückter linker Maustaste ziehen, um einen beliebigen Bereich auszuwählen (bleibt auf den Startbildschirm begrenzt), oder klicken, um den gesamten Bildschirm aufzunehmen. Zeigerhinweise erscheinen neben der Farblupe.
- *Fenster*: ein einzelnes Fenster auswählen (drücke #kbd("Tab"), um zwischen Bereichs- und Fenstermodus zu wechseln).
- *Scrollen*: einen Bereich auswählen und dann *Scrollen* wählen; Screen Capture scrollt automatisch für dich nach unten und fügt die Einzelbilder zu einem langen Bild zusammen.

Nach dem Ziehen eines Bereichs mit der linken Maustaste wähle *Kopieren* (#kbd("Ctrl") + #kbd("C")), *Bearbeiten* (#kbd("Enter")) oder *Scrollen*.

Zur Feinabstimmung einer Auswahl halte beim Ziehen #kbd("Shift") gedrückt, um das Seitenverhältnis beizubehalten, verschiebe die Kanten um 1 Pixel mit den Pfeiltasten oder um 10 Pixel mit #kbd("Shift") + Pfeiltasten.

= Auswahlwerkzeuge & QR-Scan

Ziehe einen Bereich mit der rechten Maustaste auf (oder klicke rechts auf ein Fenster), um Auswahlwerkzeuge statt Kopieren oder Bearbeiten zu öffnen:

- *QR scannen* (#kbd("Enter")): dekodiert QR-Codes im ausgewählten Bereich, kopiert den dekodierten Text in die Zwischenablage und bietet eine Schaltfläche *Öffnen*, wenn das Ergebnis ein einzelner `http`- oder `https`-Link ist.

= Markieren und zuschneiden

Nach der Aufnahme öffnet sich das Bild im integrierten Editor. Zeichne Markierungen, schneide zu und kopiere das Ergebnis anschließend in die Zwischenablage oder speichere es in deinem Bilder-Ordner.

#table(
  columns: 2,
  table.header([Tastenkürzel], [Aktion]),
  [#kbd("Ctrl") + #kbd("Z") / #kbd("Ctrl") + #kbd("Y")], [Markierung oder Zuschnitt rückgängig machen / wiederherstellen.],
  [#kbd("Ctrl") + #kbd("C") / #kbd("Ctrl") + #kbd("S")], [Bild kopieren / im Bilder-Ordner speichern.],
  [#kbd("Ctrl") + #kbd("D")], [Auswahl duplizieren.],
  [#kbd("[") / #kbd("]")], [Pinsel oder Strichstärke verkleinern / vergrößern.],
  [#kbd("Ctrl") + #kbd("+") / #kbd("-") / #kbd("0") / #kbd("1")], [Hineinzoomen, herauszoomen, an Fenster anpassen oder in 100 % anzeigen.],
  [#kbd("Space") + Ziehen], [In einem vergrößerten Bild verschieben.],
  [#kbd("Enter") / #kbd("Delete")], [Zuschnitt anwenden / ausgewählte Markierung löschen.],
  [#kbd("Esc")], [Aktuelles Werkzeug abbrechen oder Editor schließen.],
)
