#import "/components.typ": *

#title[Konfiguration & Interna]

= Einstellungsseiten

Für `remya_launcher --settings <page>` registrierte Seiten (auch unter *Settings → Remy'a-Apps* angezeigt):

#table(
  columns: 2,
  table.header([Seiten-ID], [Optionen]),
  [`startup`], [Startmodus: *Bei Bedarf* (Beim Schließen beenden) oder *Schnellstart* (residentes Hintergrundfenster).],
  [`clipboard`], [Verlauf aktivieren, maximale nicht angeheftete Einträge (1–5000), Aufbewahrungstage (1–365).],
  [`emoji`], [`Ctrl+Enter`-Einfügen in das vorherige Hyprland-Fenster; Liste zuletzt verwendeter Emojis.],
  [`files-search`], [Such-Wurzelverzeichnisse und Ausschlüsse.],
  [`files-history`], [Externe Verlaufsanbieter (lokal, XBEL, `zoxide`, `memy`).],
  [`files-preview`], [Byte-Limits für die Vorschau.],
  [`files-actions`], [Eigene Befehle für Editor, Terminal und Dateimanager.],
  [`web`], [Aktivierte Browserprofile und Standardsuchmaschine.],
  [`apps`, `hidden-apps`], [App-Liste und ausgeblendete Apps.],
  [`material-theme`], [Gemeinsames Material-Design, synchronisiert über Core.],
)

= systemd-Benutzerdienste

#table(
  columns: 2,
  table.header([Unit], [Aufgabe]),
  [`top.remya.launcher.apps.service`], [Hintergrund-Index installierter Apps.],
  [`top.remya.launcher.clipboard.service`], [Wayland-Zwischenablage-Überwachung (`remya-launcher-clipboard`).],
  [`top.remya.launcher.gui.service`], [Vorgewärmte residente GUI (`--background`) für sofortiges Einblenden, gesteuert über die Einstellung `resident-startup`.],
)

= Zwischenablage-Daemon

- *Speicherung*: SQLite unter `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3`.
- *Grenzwerte*: standardmäßig 500 nicht angeheftete Einträge, 30 Tage (angeheftete ausgenommen); Auswahlen bis 64 MiB; dekodierte Bilder bis 24 MP (PNG, JPEG, WebP, GIF, BMP); Bilder über 20 MB behalten ein Vorschaubild.
- *Vertrauliche Einträge*: werden bis zu 45 Sekunden im Arbeitsspeicher maskiert und niemals auf den Datenträger geschrieben.
- *Richtlinien-Synchronisierung*: liest Einstellungen über D-Bus (`top.remya.Core1`) von Core; Aufzeichnung und Bereinigung pausieren, wenn Core nicht erreichbar ist oder ungültige Einstellungen liefert.
- *Bekannte Einschränkung*: `wlr-data-control` meldet die Quellanwendung nicht, daher lassen sich App-Kennzeichnungen und Ausschlusslisten nicht zuverlässig umsetzen.

= Such-Backends

- *Dateien*: die Inhaltssuche nutzt `ripgrep`; die Aktion *Datei kopieren* nutzt `wl-copy` aus `wl-clipboard`.
- *Web*: lokaler Index von Firefox- und Chromium-Verlauf sowie Lesezeichen (mit dauerhaften Favicons), nur für ausdrücklich gewählte Profile erstellt.
- *Taschenrechner*: `fend-core` mit chemischen Berechnungen zu molarer Masse und Konzentration; Wechselkurse von der EZB (Opt-in).
- *Zeichen*: Offline-Emoji-18.0-Daten in 7 Sprachen plus ein Symbole-Katalog.

= Abhängigkeiten

- *Erforderlich*: Remy'a Core `v0.3.0`, `gtk-layer-shell`, `inter-font`.
- *Optional*: `ripgrep`, `wl-clipboard`.

= Tech-Stack

Flutter 3.50.0 · Rust 2024 · SQLite · gtk-layer-shell. Lizenziert unter PolyForm Noncommercial 1.0.0.

Quellcode: #link("https://github.com/remyhuang03/remya-launcher")[remyhuang03/remya-launcher].
