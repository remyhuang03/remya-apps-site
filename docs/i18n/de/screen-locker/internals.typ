#import "/components.typ": *

#title[Interna]

= Stack

Im Gegensatz zu den Flutter-basierten Remy'a-Apps ist Screen Locker ein eigenständiges natives Rust-2024-Binary auf Basis des GPU-beschleunigten GPUI `0.2.2` (mit gevendorten `gpui`- und `blade-graphics`-Patches für Wayland `ext-session-lock-v1`) und `gpui-m3` `0.2.4`, die dynamische Material-3-Farbschemata, Form-Morphing und Federanimationen bereitstellen.

Beim Start fragt die Vorschau #link("/docs/core")[Remy'a Core] mit einem Zeitlimit von 2 Sekunden ab, um das gemeinsame Material-Design zu lesen, und fällt auf eine dunkle Basispalette zurück, falls Core nicht verfügbar ist.

= Vorschau-Flags

Der Standard-Build öffnet ein Vorschaufenster, das von Beispiel-Fixtures gespeist wird.

- `--preview <name>` mit einer Layout- oder Farbvoreinstellung: `split`, `minimal`, `secondary`, `teal`, `dimmed`. Ohne `--preview` öffnet sich das zentrierte Standardlayout.
- `--preview <name>` mit einem Authentifizierungszustand: `idle`, `typing`, `caps-lock`, `verifying`, `error`, `fingerprint`, `fingerprint-no-match`, `locked-out`, `power-off`, `success`, `unlocking`.
- Weitere Flags: `--privacy`, `--fullscreen`, `--fixed-mask` (drei feste Passwortformen), `--no-fingerprint`, `--reduced-motion`, `--seconds`, `--12-hour`, `--help`.
- #kbd("Ctrl") + #kbd("Q") schließt das Vorschaufenster.

= Sicherer Sitzungssperr-Kandidat (`--lock`)

Das Bauen mit `--features secure-lock` aktiviert `gpui/session-lock` und `pam-development` (Linux-PAM `1.7.3`) und fügt `--lock` hinzu:

- *Wayland-Sitzungssperre*: fordert `ext-session-lock-v1` an, öffnet opake `WindowKind::SessionLock`-Oberflächen pro Bildschirm, behandelt fraktionale Skalierung sowie das An- und Abstecken von Bildschirmen und beendet sich sauber beim Compositor-Ereignis `finished`.
- *PAM & Prozesshärtung*: authentifiziert gegen den PAM-Dienst `remya-screen-locker` (`/usr/lib/pam.d/remya-screen-locker`, überschreibbar unter `/etc/pam.d/remya-screen-locker` mittels `auth substack login` und `PAM_DISALLOW_NULL_AUTHTOK`), erteilt eine einzelne autorisierte Freigabe gefolgt von `wl_display.sync`, deaktiviert Core-Dumps (`PR_SET_DUMPABLE = 0`), verweigert Root/Setuid sowie `WAYLAND_DEBUG` und hält eine Socket-bezogene `XDG_RUNTIME_DIR`-Instanzsperre.
- *Hypridle & private Darstellung*: integriert sich mit `hypridle` (`inhibit_sleep = 3`) und `loginctl lock-session`. Nach der Sperrbestätigung durch den Compositor liest es optional `${XDG_CONFIG_HOME:-$HOME/.config}/remya-screen-locker/settings.json` (`version: 1`, `theme`: `system` | `dark` | `light`, `reduced_motion`).

= Verbleibende Release-Kriterien

- *Physischer Hardware-Pilot*: physisches Suspend/Resume, Deckelereignisse und Wiederherstellung beim An-/Abstecken externer Bildschirme auf freigegebener Hardware.
- *Cross-GPU & Barrierefreiheit*: Cross-GPU-Vulkan-Darstellung (NVIDIA-Client auf Intel-Compositor), physische Tastaturlayouts und Screenreader-Qualifizierung.
- *Fingerabdruck & öffentliche Paketierung*: optionaler Fingerabdruck-Meilenstein, Sicherheitsfreigabe durch den Maintainer, öffentlicher Quellcode, AUR-Pakete und Release-Archive.
