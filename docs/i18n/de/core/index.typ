#import "/components.typ": *

#title[Remy'a Core]

Remy'a Core ist der Hintergrunddienst, den jede Remy'a-App benötigt. Einmal installieren und vergessen: Es gibt kein Fenster, das geöffnet werden müsste. Er startet mit deiner Sitzung und hält dein Design, Profilbild und deine Einstellungen zwischen #link("/docs/bar")[Bar], #link("/docs/screen-capture")[Screen Capture], #link("/docs/launcher")[Launcher] und #link("/docs/settings")[Settings] synchron.

#warning[
  Core befindet sich in der *Beta*. Installiere oder aktualisiere Core immer vor jeder anderen Remy'a-App.
]

= Warum es benötigt wird

Jede Remy'a-App kommuniziert mit Core statt direkt mit den anderen Apps. So kannst du nur die Apps installieren, die du möchtest: Bar funktioniert ohne Settings, Screen Capture funktioniert ohne Bar und so weiter — während alle ein gemeinsames Design und denselben Satz an Einstellungen teilen.

= Was es für dich übernimmt

- *Ein Design überall*: Ändere das Material-Design oder dein Profilbild in einer App, und jede Remy'a-App zieht nach.
- *Gemeinsame Schriftarten und Zeitformate*: Anzeige-, Monospace- und Emoji-Schriftarten sowie 12- oder 24-Stunden-Zeit, ein kurzes Datum und der erste Wochentag gelten für jede Remy'a-App und lassen andere Programme unverändert.
- *Gemeinsame Schriftarten und Zeitformate*: Anzeige-, Monospace- und Emoji-Schriftarten sowie 12- oder 24-Stunden-Zeit, kurze Datumsangaben und der erste Wochentag. Sie gelten für Remy'a-Apps und ändern andere Programme nicht.
- *Gemeinsames Google-Konto (optional)*: Einmal verbinden und Anmeldung, Profilbild-Synchronisierung, schreibgeschützte Kalender-Snapshots sowie Tasks über alle Remy'a-Apps hinweg teilen — Tokens werden im System-Schlüsselbund gespeichert.
- *Lässt deinen Desktop in Ruhe*: Core fasst keine Desktop-Einstellung an, bevor du nicht in einer Remy'a-App damit arbeitest, etwa durch Öffnen ihrer Seite in Settings. Wenn deine gespeicherte Einstellung später vom aktuellen Desktop-Zustand abweicht, fragt Core dich, welchen Wert du behalten möchtest, statt einfach einen zu überschreiben.
- *Sichere System-Updates (optional)*: Ein optionaler Updater ermöglicht es Remy'a-Apps, nach Passwortabfrage ein vollständiges System-Update auszuführen. Er kann ausschließlich dieses eine Update ausführen, sonst nichts.

= Nächste Schritte

#link("/docs/core/install")[Installiere Core] und danach die gewünschten Apps über die #link("/docs/start")[Startseite].
