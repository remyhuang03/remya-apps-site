#import "/components.typ": *

#title[Roadmap]

Wo jede App heute steht und woran als Nächstes gearbeitet wird.

= Status

#table(
  columns: 4,
  table.header([App], [Phase], [Neuestes Release], [Aktueller Fokus]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.3.0`], [Verbleibende Integrationen für Systemeinstellungen und API-Stabilität Richtung 1.0.],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.3.0`], [Feinschliff, Performance und Stabilitätsverbesserungen nach dem Wetter- und Google-Kalender/Tasks-Release.],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.4.0`], [Feinschliff an Aufnahme- und Markierungseditor sowie Verbesserungen für Multi-Display-Setups.],
  [#link("/docs/launcher")[Launcher]], [#badge("beta", "Beta")], [`v0.1.0`], [Performance-Feinschliff, optionale FP8-Genauigkeit und allgemeine Kalenderarithmetik.],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261126.0`], [Weitere Seiten aktivieren (454 von 764 Steuerelementen auf 51 von 72 Seiten) und Übergang von Dev zu Beta.],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Vorschau")], [Noch keines], [Physische Pilot-Tests sowie GPU-, Barrierefreiheits- und Sicherheitsprüfung für den Opt-in-Kandidaten `--lock` vor einer ersten öffentlichen Veröffentlichung.],
)

= Kürzlich veröffentlicht (2026-11-27)

- *Core `v0.3.0`* — optionale Google-Konto-Anmeldung (im Schlüsselbund gespeichert), Profilbild-Synchronisierung, schreibgeschützter Google Kalender und Google Tasks, bildschirmspezifische Abdunklung mit sicheren Helligkeitsuntergrenzen sowie vereinheitlichte MD3E-Auswahlsteuerelemente.
- *Bar `v0.3.0`* — Wetter-Pill und Vorhersagebereich, Google Kalender und Google Tasks in der Uhr-Karte, ziehbare OSD-Regler für Lautstärke/Helligkeit, zeilenbasierte Layout-Einstellungen, neu gestaltete Benachrichtigungen und Launcher-Verknüpfungen.
- *Screen Capture `v0.4.0`* — optionaler residenter Start (`--background`), schärfere Vorschauen auf mehreren Bildschirmen, eigener Farbwähler-Modus, auf den Bildschirm begrenztes Bereichsziehen sowie Kopieren/Bearbeiten/QR scannen nach der Auswahl.
- *Launcher `v0.1.0`* — zu Beta aufgestiegen mit residentem Start, direktem Zeichen-Modus (`--characters`) sowie Berechnungen für molare Masse und Konzentration in der Chemie.

= Längerfristig

- *Screen Locker* — physische Pilot-Tests sowie GPU-, Barrierefreiheits- und Sicherheitsfreigaben für den Opt-in-Kandidaten `--lock` (`ext-session-lock-v1` + Linux-PAM) abschließen und ein erstes öffentliches Release veröffentlichen.
- *Settings* — verbleibende reine Vorschau-Steuerelemente schrittweise aktivieren, insbesondere in Barrierefreiheit (heute 1 von 106 verfügbar), Konten (2 von 46), Datenschutz & Sicherheit (0 von 6) und Erscheinungsbild (92 von 206), und von Dev zu Beta übergehen.
- *Launcher* — optionale FP8-Genauigkeit und allgemeine Kalenderarithmetik im Taschenrechner.
