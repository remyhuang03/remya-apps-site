#import "/components.typ": *

#title[Einstellungsmodell]

= Ebenen

Core teilt die Konfiguration in drei Ebenen auf, damit die Installation einer App niemals unbemerkt unabhängige Desktop-Einstellungen verändert:

#table(
  columns: 3,
  table.header([Ebene], [Zuständigkeit], [Speicherpfad]),
  [System], [Feature-Crates (`display`, `input`, `network`, `power`, `sound`, ...)], [`$XDG_CONFIG_HOME/remya/system/`],
  [Shared], [Material-Design (`theme.toml`), Zeit- und Datumsformate (`formats.toml`), Schriftlisten (`typography.toml`), Hintergrundbild-Akzent (`accent.toml`), KI-Endpunkte (`ai.toml`), optionaler Google-OAuth-Client (`google-oauth-client.json`)], [`$XDG_CONFIG_HOME/remya/shared/`],
  [App], [Einzelne App-Registrierungen in `remya/apps/<id>.json`], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= Verwaltung bei Bedarf

Eine Systemfunktion wird erst dann *verwaltet*, wenn ihre gespeicherte Snapshot-Datei existiert: nach `remya manage <feature>`, nach dem Öffnen der zugehörigen Seite in Settings oder nach einem erfolgreichen `set` bzw. `resolve`. Bis dahin beobachtet `remyad` nur den Live-Zustand und schreibt beim Start niemals Hyprland- oder Systemdateien.

Weicht die gespeicherte Konfiguration einer verwalteten Funktion vom aktuellen Desktop-Zustand ab, behält Core beide Werte, meldet einen Konflikt und wartet auf eine ausdrückliche Entscheidung: `resolve <feature> system` (Live-Systemwert übernehmen) oder `resolve <feature> settings` (gespeicherten Wert anwenden).

Werte, die sich naturgemäß laufend ändern, folgen immer dem Live-Zustand: Lautstärke, Stummschaltung, Standard-Audiogeräte, WLAN-Funkmodul, VPN-/Hotspot-Status, CUPS-Warteschlangen und Autostart-Einträge.

= App-eigene Einstellungen

Apps registrieren strikte Draft-2020-12-JSON-Schemas unter `$XDG_DATA_HOME/remya/apps/<id>.json`. Core:

- validiert Schreibvorgänge atomar und lehnt JSON-`null`-Werte ab;
- berechnet für jeden Wert eine SHA-256-Revision;
- unterstützt `Replace(id, json, revision)`, sodass konkurrierende Editoren Konflikte erkennen, statt ein anderes Fenster stillschweigend zu überschreiben.
