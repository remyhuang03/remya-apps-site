#import "/components.typ": *

#title[Settings verwenden]

= Zurechtfinden

- Drücke #kbd("Ctrl") + #kbd("F") oder #kbd("Ctrl") + #kbd("E"), um alle Einstellungen zu durchsuchen. Drücke #kbd("Esc"), um die Suche zu leeren.
- Drücke #kbd("Alt") + #kbd("Left"), um zur vorherigen Seite zurückzukehren.
- Das Fenster öffnet sich mit 1280 × 720 und lässt sich bis auf 360 × 600 verkleinern, sofern deine Hyprland-Tiling-Regeln keine andere Größe vorgeben.

= Was verfügbar ist

Settings zeigt die vollständige Liste geplanter Steuerelemente. Noch nicht fertige Steuerelemente bleiben sichtbar, sind aber deaktiviert und als *geplant* markiert, damit du siehst, was noch kommt. Heute funktionieren 454 von 764 Steuerelementen auf 51 von 72 Seiten.

#table(
  columns: 3,
  table.header([Kategorie], [Aktiv / gesamt], [Was du tun kannst]),
  [KI], [1 / 1], [Gemeinsame KI-Anbieter und CodexBar-Integration.],
  [System], [146 / 167], [Display-Auflösung, Skalierung und Ausrichtung, Nachtlicht, Speicherbereinigung, Gerätename und Systeminformationen.],
  [Ton], [15 / 17], [Ausgabe- und Eingabegeräte, Lautstärke, Stummschaltung und Audio-Routing pro App.],
  [Energie & Akku], [19 / 20], [Akkuverlauf, Leistungsaufnahme, Schwellenwerte für Energiesparen und Verhalten bei Inaktivität.],
  [Bluetooth & Geräte], [63 / 67], [Bluetooth-Geräte koppeln, Maus, Touchpad, Tastatur und Kürzel, Zuordnung eines Touchscreens zu einem Display und eine Kameravorschau.],
  [Netzwerk & Internet], [63 / 63], [Verbindungen, WLAN, VPN, Proxy-Einstellungen und Live-Datenverkehr.],
  [Erscheinungsbild], [92 / 206], [Gemeinsames Material-Design, Hintergrundbilder, Symbol- und Mauszeigerdesigns, Schriftarten, Fensterdarstellung, Animationen, Arbeitsbereiche und Systemglocke.],
  [Apps], [32 / 37], [Standard-Apps, installierte Anwendungen, AppImages, Autostart-Apps und Remy'a-Apps.],
  [Konten], [2 / 46], [Dein gemeinsames Remy'a-Profilbild und dein Name.],
  [Zeit & Sprache], [11 / 19], [Uhr, Zeitzone, automatische Uhrzeit, Sprache und Regionsformat.],
  [Barrierefreiheit], [1 / 106], [Textgröße. Weitere Barrierefreiheits-Steuerelemente sind geplant.],
  [Datenschutz & Sicherheit], [0 / 6], [Alle Steuerelemente sind noch geplant.],
  [System-Updates], [9 / 9], [Nach Arch-Paketupdates suchen und sie installieren.],
)

= Remy'a-Apps

Die Seite *Remy'a-Apps* listet jede installierte Remy'a-App auf und öffnet ihr eigenes Einstellungsfenster. Bar, Launcher und Screen Capture verwalten ihre Einstellungen in ihren eigenen Fenstern statt innerhalb von Settings.

= Wenn System und gespeicherte Einstellungen voneinander abweichen

Stimmt der von dir gespeicherte Wert einer Einstellung nicht mit dem aktuell vom System verwendeten Wert überein, zeigt Settings beide an. Wähle *System übernehmen*, um den aktuellen Systemwert zu behalten, oder *Gespeicherte anwenden*, um deinen gespeicherten Wert wiederherzustellen.
