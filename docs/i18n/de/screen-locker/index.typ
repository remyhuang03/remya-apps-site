#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker ist ein Sperrbildschirm in Material Design 3 Expressive für Hyprland, entworfen für schnellen Start, Farben passend zu deinem Material-Design sowie flüssige, federnde Animationen.

#warning[
  Screen Locker befindet sich in der *frühen privaten Entwicklung*. Der Standard-Build ist eine *UI-Vorschau* mit Beispieldaten. Für isolierte Tests existiert ein Opt-in-Kandidat `secure-lock`, aber *ersetze deinen täglichen Sperrbildschirm noch nicht* — physische Suspend-/Resume-Pilot-Tests und die Sicherheitsfreigabe stehen noch aus, und es gibt keine öffentlichen Pakete oder Downloads.
]

= Was die Vorschau zeigt

Der Standard-Build öffnet ein interaktives Vorschaufenster, das Aussehen und Verhalten des Sperrbildschirms demonstriert:

- Mehrere Layouts und Farbvoreinstellungen, darunter ein zentrierter Standard, ein geteiltes Layout, ein minimalistisches Layout und ein abgedunkelter Stil.
- Jeder Anmeldezustand: Tippen, Feststelltaste aktiv, Prüfung, falsches Passwort, Fingerabdruck (einschließlich fehlender Übereinstimmung), gesperrt, Herunterfahren, Erfolg und Entsperren.
- Ein Privatsphäre-Modus, der Wetter-, Medien- und Kalenderdetails ausblendet.
- Optionen für Vollbild, reduzierte Bewegung, Sekundenanzeige und 12-Stunden-Uhr.

= Opt-in-Kandidat für Sitzungssperre

Wenn Screen Locker mit dem Feature `secure-lock` gebaut und mit `--lock` gestartet wird, unterstützt es eine isolierte Wayland-Sitzungssperre:

- *Sperrflächen pro Bildschirm* — fordert Wayland `ext-session-lock-v1` mit opaken Oberflächen in Material Design 3 Expressive auf jedem Hyprland-Monitor an.
- *Passwort-Entsperrung über Linux-PAM* — prüft dein Passwort über einen dedizierten PAM-Dienst `remya-screen-locker` und gibt die Sperre erst nach Bestätigung durch den Compositor frei.
- *Hypridle- & logind-Integration* — reagiert auf `loginctl lock-session` für Leerlauf- und Pre-Sleep-Sperren.
- *Private Darstellungseinstellungen* — liest optionale Einstellungen `theme` (`system`, `dark` oder `light`) und `reduced_motion` nach Sperrbestätigung aus `remya-screen-locker/settings.json`, während Kalender, Netzwerk, Benachrichtigungen, Medien und Benutzeridentität verborgen bleiben.

Der Sperrbildschirm nutzt dein gemeinsames Material-Design von #link("/docs/core")[Remy'a Core] und fällt auf eine opake dunkle Palette zurück, falls Core nicht läuft.

Die vor einem öffentlichen Release noch ausstehenden Kriterien findest du unter #link("/docs/screen-locker/whats-next")[Wie es weitergeht].
