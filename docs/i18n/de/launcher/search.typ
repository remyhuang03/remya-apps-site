#import "/components.typ": *

#title[Suchen & Starten]

Launcher ist in *Bereiche* unterteilt. Wechsle zwischen ihnen mit #kbd("Ctrl") + einer Ziffer oder beginne deine Eingabe mit einem Präfixzeichen, sodass deine Hände die Grundreihe der Tastatur nie verlassen müssen.

#table(
  columns: 3,
  table.header([Bereich], [Tastenkürzel], [Präfix]),
  [Alle (Standard)], [#kbd("Ctrl") + #kbd("1")], [—],
  [Apps], [#kbd("Ctrl") + #kbd("2")], [—],
  [Dateien], [#kbd("Ctrl") + #kbd("3")], [`/` oder `~`],
  [Web], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[Taschenrechner]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[Zwischenablage]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [Fenster], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[Zeichen (Emojis & Symbole)]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

= Alle & Apps

Der Standardbereich *Alle* durchsucht installierte Apps und zeigt außerdem schnelle Berechnungen, bis zu 3 passende Dateien sowie bis zu 3 Web-Ergebnisse an und öffnet direkt eingegebene URLs. *Apps* konzentriert sich auf installierte Anwendungen; passt keine App, schlägt es Pakete vor, die du aus lokalen Paketmetadaten installieren könntest.

- #kbd("Enter") startet die App.
- #kbd("Ctrl") + #kbd("Right") zeigt die offenen Fenster der App und zusätzliche Aktionen.

= Dateien

- Suche nach Dateinamen und drücke #kbd("Right"), um Pfade zu vervollständigen.
- #kbd("Ctrl") + #kbd("G") durchsucht Dateiinhalte.
- Grenze Ergebnisse mit Filtern wie `ext:md` oder `in:~/Documents` ein.
- Sieh eine Live-Vorschau der ausgewählten Datei und drücke #kbd("Ctrl") + #kbd("K") für Aktionen.
- Beziehe optional zuletzt verwendete Dateien aus dem eigenen Verlauf von Launcher, der Liste zuletzt genutzter Dateien deines Desktops, `zoxide` oder `memy` mit ein.

= Web

- Durchsuche deine Firefox- und Chromium-Lesezeichen sowie den Verlauf — mit sitzungsübergreifend gespeicherten Favicons. Dies ist deaktiviert, bis du in den #link("/docs/launcher/settings")[Einstellungen] auswählst, welche Browserprofile einbezogen werden sollen.
- Öffne häufig besuchte Seiten mit #kbd("Alt") + #kbd("1")–#kbd("6").
- Tippe ein Suchmaschinen-Kürzel gefolgt von einem Leerzeichen, z. B. `gh ` für GitHub, `aw ` für ArchWiki oder `yt ` für YouTube. Ist eine Suchmaschine gewählt, wechselt #kbd("Tab") zwischen den Suchmaschinen und #kbd("Backspace") entfernt das Kürzel, wenn die Eingabe leer ist.
- #kbd("Right") übernimmt die URL-Vervollständigung, #kbd("Enter") öffnet die eingegebene URL oder ausgewählte Zeile und #kbd("Ctrl") + #kbd("Enter") sucht stattdessen im Web.
- #kbd("Ctrl") + #kbd("K") bietet Aktionen: in einem privaten Fenster öffnen, URL oder Markdown-Link kopieren, anheften oder ausblenden.

= Fenster

Filtere offene Hyprland-Fenster nach Titel oder App.

- #kbd("Enter") fokussiert das Fenster.
- #kbd("Ctrl") + #kbd("Enter") verschiebt es auf deinen aktuellen Arbeitsbereich.
