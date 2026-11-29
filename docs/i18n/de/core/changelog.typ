#import "/components.typ": *

#title[Änderungsprotokoll]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Gemeinsamer Google-Konto-Dienst: PKCE-S256- + OpenID-Connect-Desktop-OAuth-Flow mit Token-Speicherung im Secret-Service-Schlüsselbund (`libsecret`), optionaler Profilbild-Synchronisierung, schreibgeschützten Google-Kalender-Snapshots sowie Google Tasks mit Lese-/Schreibzugriff.
- Bildschirmspezifische Display-Abdunklung über `hyprsunset` sowie eine optionale Umgebungsvariable `REMYA_BACKLIGHT_RAW_ONE` für Panels, die für Rohhelligkeit `1` verifiziert sind.
- Vereinheitlichte MD3E-Auswahlsteuerelemente (`SettingsSegmentedButton` und `SettingChoice`) in `remya_ui`.
- NixOS-Entwicklungsshells (`shell.nix`, `nix/flutter-shell.nix`) und Debugging-Anleitung.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[Versionshinweise]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Gemeinsames Material-Design und Profilbild, bearbeitbar aus jeder Remy'a-App heraus.
- Auswahl, zu welchem Display ein Touchscreen gehört.
- Zeigt an, ob ein Datenträger verschlüsselt ist (schreibgeschützt).
- Zuverlässiger: Zeitlimits beim Warten auf Zugangsdaten und automatische Wiederverbindung von Apps für Live-Updates.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[Versionshinweise]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Erste eigenständige Beta, aus Settings ausgegliedert: der Hintergrunddienst, das Befehlszeilenwerkzeug `remya`, Speicherung von App-Einstellungen, sorgfältige Verwaltung von Systemeinstellungen und der optionale System-Updater.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[Versionshinweise]
