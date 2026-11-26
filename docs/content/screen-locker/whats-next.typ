#import "/components.typ": *

#title[What's next]

Wayland session locking, Linux-PAM password unlock, `hypridle` integration, and an Arch Linux candidate recipe have been verified in nested Hyprland and disposable Arch VM tests. Before Screen Locker is ready for daily use and public release, these gates remain:

+ *Physical suspend & recovery pilot* — verify `s2idle`, ACPI S3, lid events, multi-monitor reconnect, and TTY console recovery on physical hardware.
+ *Hardware, GPU, and accessibility coverage* — qualify cross-GPU setups (such as an NVIDIA client on an Intel compositor), physical keyboard layouts, and screen readers.
+ *Fingerprint sign-in* — an optional later milestone requiring an audited device, policy, and fallback matrix before enabling it in the secure view.
+ *Security sign-off and public release* — maintainer security approval, public repository, AUR packages, release archives, and Hyprland setup (`loginctl lock-session` via #kbd("Super") + #kbd("L")).
