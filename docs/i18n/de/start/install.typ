#import "/components.typ": *

#title[Installation]

Alle Apps werden unter Arch Linux aus dem Arch User Repository (AUR) oder auf anderen Linux-Distributionen über ein Release-Archiv installiert. Core wird zusammen mit jeder App installiert — installiere oder aktualisiere es zuerst, damit die Apps kompatibel bleiben.

= Aktuelle Versionen

#release-table()

= Installationsbefehle

#tabs(
  tab("Arch Linux (AUR)", [
    Installiere Core, Bar, Screen Capture und Launcher als vorkompilierte Binärpakete:
    #raw("paru -S remya-core-bin remya-bar-bin remya-screen-capture-bin remya-launcher-bin", block: true, lang: "fish")
    Oder baue dieselben Beta-Releases aus dem Quellcode:
    #raw("paru -S remya-core remya-bar remya-screen-capture remya-launcher", block: true, lang: "fish")
    Um die neueste Entwicklungs-Vorschau von Settings zusammen mit Core auszuprobieren:
    #raw("paru -S remya-core-bin remya-settings-git", block: true, lang: "fish")
    Wenn du Launcher installierst, aktiviere dessen App-Index und Zwischenablageverlauf im Hintergrund mit:
    #raw("systemctl --user enable --now top.remya.launcher.apps.service top.remya.launcher.clipboard.service", block: true, lang: "fish")
  ]),
  tab("Anderes Linux (Release-Archiv)", [
    Lade zuerst für Core und danach für jede gewünschte App das `.tar.zst`-Archiv sowie die zugehörige `SHA256SUMS`-Datei über die Links in der Tabelle oben herunter. Prüfe und installiere jedes Archiv:
    #raw("sha256sum -c SHA256SUMS\ntar --zstd -xf remya_core-0.3.0-linux-x86_64.tar.zst\ncd remya_core-0.3.0-linux-x86_64\npython tool/install.py", block: true, lang: "fish")
    Du benötigst `tar`, `zstd` und `python`. Wenn du Core auf diesem Weg installierst und auch den System-Update-Helfer nutzen möchtest, führe im selben Ordner zusätzlich `sudo python tool/install_system_updater.py` aus.
  ]),
)

#tip[
  Die AUR-Pakete von Core (`remya-core` und `remya-core-bin`) enthalten den System-Update-Helfer bereits. Einige Apps benötigen zusätzliche Pakete wie `gpu-screen-recorder`, `ffmpeg`, `mpv` oder `ripgrep` — die Installationsseite der jeweiligen App listet sie auf.
]

= Hintergrunddienste

Einige Teile der Suite laufen nach der Anmeldung im Hintergrund weiter, damit Apps schnell starten und synchron bleiben:

- *Core* — immer aktiv; teilt dein Design, Konto und deine Einstellungen mit jeder App.
- *Bar* — die Leiste selbst läuft als Hintergrunddienst.
- *Launcher* — optionale Hilfsdienste halten die App-Liste und den Zwischenablageverlauf bereit (aktiviert über den Befehl im Tab *Arch Linux (AUR)*), plus ein optionaler residenter GUI-Dienst für schnelleren Start.
- *Screen Capture* — ein optionaler residenter Modus (`--background`) hält die App im Hintergrund bereit.

Diese Dienste starten mit deiner grafischen Sitzung; dein System benötigt daher eine reguläre `systemd`-Benutzersitzung (unter Arch Standard).

= Tastenkombinationen einrichten

Hyprland-Tastenkombinationen für Bar, Screen Capture, Launcher und Settings werden im letzten Schritt der Installationsanleitung der jeweiligen App eingerichtet:

- #link("/docs/bar/install")[Installation & Tastenkombinationen für Bar]
- #link("/docs/screen-capture/install")[Installation & Tastenkombinationen für Screen Capture]
- #link("/docs/launcher/install")[Installation & Tastenkombinationen für Launcher]
- #link("/docs/settings/install")[Installation & Tastenkombinationen für Settings]

= Installationsseiten der einzelnen Apps

- #link("/docs/core/install")[Core]
- #link("/docs/bar/install")[Bar]
- #link("/docs/screen-capture/install")[Screen Capture]
- #link("/docs/launcher/install")[Launcher]
- #link("/docs/settings/install")[Settings]
