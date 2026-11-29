#import "/components.typ": *

#title[Befehlszeile]

Die ausführbare Datei heißt `remya_bar` und wird nach `~/.local/bin` installiert.

= Befehle und Flags

#table(
  columns: 2,
  table.header([Befehl], [Verhalten]),
  [`remya_bar`], [Startet Remy'a Bar auf allen angeschlossenen Monitoren oder aktiviert die bereits laufende Instanz.],
  [`remya_bar --settings [page]`], [Öffnet das eigenständige Einstellungsfenster und springt optional direkt zu einer der unten aufgeführten Seiten-IDs.],
)

= Seiten-IDs der Einstellungen

#table(
  columns: 2,
  table.header([Seiten-ID], [Seite]),
  [`layout`], [Layout],
  [`osd`], [Bildschirmanzeige (inklusive minimalem `hyprsunset`-Gammawert)],
  [`weather`], [Wetter],
  [`calendar`], [Kalender],
  [`notifications`], [Benachrichtigungen],
  [`ai-ring`], [KI-Kontingentringe],
  [`tasks`], [Aufgaben],
  [`material-theme`], [Gemeinsames Material-Design (über Core synchronisiert)],
  [`account`], [Google-Konto und gemeinsames Profilbild],
)

= D-Bus-Tastenkürzelsignale

Bar lauscht auf dem Sitzungsbus am Objektpfad `/top/remya/bar` auf Signale der Schnittstelle `top.remya.bar.Shortcuts`. Jedes Signal erwartet die Hyprland-Instanzsignatur (`$HYPRLAND_INSTANCE_SIGNATURE`) als Argument:

#table(
  columns: 2,
  table.header([Signal], [Wirkung]),
  [`ToggleSidebar`], [Seitenleiste für Schnelleinstellungen ein-/ausblenden],
  [`VolumeUp` / `VolumeDown`], [Lautstärke ändern und OSD anzeigen],
  [`VolumeMute`], [Stummschaltung umschalten und OSD anzeigen],
  [`BrightnessUp` / `BrightnessDown`], [Helligkeit ändern und OSD anzeigen],
)

Beispiel:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

Einsatzbereite Hyprland-Tastenkombinationen findest du unter #link("/docs/bar/install")[Installation & Updates].
