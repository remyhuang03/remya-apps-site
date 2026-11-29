#import "/components.typ": *

#title[Wie es weitergeht]

Wayland-Sitzungssperre, Passwort-Entsperrung über Linux-PAM, `hypridle`-Integration und ein Arch-Linux-Kandidaten-Rezept wurden in verschachtelten Hyprland- und Wegwerf-Arch-VM-Tests verifiziert. Bevor Screen Locker für den täglichen Einsatz und ein öffentliches Release bereit ist, stehen diese Kriterien noch aus:

+ *Physischer Suspend- & Wiederherstellungs-Pilot* — Überprüfung von `s2idle`, ACPI S3, Deckelereignissen, Wiederverbindung mehrerer Monitore und TTY-Konsolen-Wiederherstellung auf physischer Hardware.
+ *Hardware-, GPU- und Barrierefreiheits-Abdeckung* — Qualifizierung von Cross-GPU-Setups (z. B. ein NVIDIA-Client auf einem Intel-Compositor), physischen Tastaturlayouts und Screenreadern.
+ *Fingerabdruck-Anmeldung* — ein optionaler späterer Meilenstein, der ein geprüftes Gerät, eine Richtlinie und eine Fallback-Matrix erfordert, bevor er in der sicheren Ansicht aktiviert wird.
+ *Sicherheitsfreigabe und öffentliches Release* — Sicherheitsfreigabe durch den Maintainer, öffentliches Repository, AUR-Pakete, Release-Archive und Hyprland-Einrichtung (`loginctl lock-session` per #kbd("Super") + #kbd("L")).
