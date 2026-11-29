#import "/components.typ": *

#title[Detalles internos]

= Pila

A diferencia de las aplicaciones Remy'a basadas en Flutter, Screen Locker es un binario nativo independiente en Rust 2024 construido sobre GPUI `0.2.2` acelerado por GPU (con parches locales de `gpui` y `blade-graphics` para Wayland `ext-session-lock-v1`) y `gpui-m3` `0.2.4`, que proporcionan esquemas de color dinámicos Material 3, metamorfosis de formas y movimiento elástico.

Al iniciar, la vista previa consulta a #link("/docs/core")[Remy'a Core] con un tiempo límite de 2 segundos para leer el tema Material compartido, recurriendo a una paleta base oscura si Core no está disponible.

= Opciones de vista previa

La compilación predeterminada abre una ventana de vista previa alimentada con datos de ejemplo.

- `--preview <name>` con un preajuste de diseño o paleta: `split`, `minimal`, `secondary`, `teal`, `dimmed`. Sin `--preview`, se abre el diseño centrado predeterminado.
- `--preview <name>` con un estado de autenticación: `idle`, `typing`, `caps-lock`, `verifying`, `error`, `fingerprint`, `fingerprint-no-match`, `locked-out`, `power-off`, `success`, `unlocking`.
- Otras opciones: `--privacy`, `--fullscreen`, `--fixed-mask` (tres formas fijas de contraseña), `--no-fingerprint`, `--reduced-motion`, `--seconds`, `--12-hour`, `--help`.
- #kbd("Ctrl") + #kbd("Q") cierra la ventana de vista previa.

= Candidato de bloqueo de sesión seguro (`--lock`)

Compilar con `--features secure-lock` activa `gpui/session-lock` y `pam-development` (Linux-PAM `1.7.3`) y añade `--lock`:

- *Bloqueo de sesión Wayland*: adquiere `ext-session-lock-v1`, abre superficies opacas `WindowKind::SessionLock` por salida, gestiona el escalado fraccional y la conexión/desconexión en caliente de salidas y finaliza limpiamente ante `finished` del compositor.
- *PAM y endurecimiento de procesos*: autentica contra el servicio PAM `remya-screen-locker` (`/usr/lib/pam.d/remya-screen-locker`, sobrescribible en `/etc/pam.d/remya-screen-locker` usando `auth substack login` y `PAM_DISALLOW_NULL_AUTHTOK`), emite una única concesión de liberación autorizada seguida de `wl_display.sync`, desactiva volcados de memoria (`PR_SET_DUMPABLE = 0`), rechaza root/setuid y `WAYLAND_DEBUG`, y mantiene un bloqueo de instancia por socket en `XDG_RUNTIME_DIR`.
- *Hypridle y apariencia privada*: se integra con `hypridle` (`inhibit_sleep = 3`) y `loginctl lock-session`. Tras la confirmación de bloqueo del compositor, lee opcionalmente `${XDG_CONFIG_HOME:-$HOME/.config}/remya-screen-locker/settings.json` (`version: 1`, `theme`: `system` | `dark` | `light`, `reduced_motion`).

= Requisitos de lanzamiento pendientes

- *Piloto en hardware físico*: suspensión/reanudación física, eventos de tapa y recuperación tras conexión/desconexión en caliente de salidas externas en hardware aprobado.
- *Multi-GPU y accesibilidad*: presentación Vulkan entre GPUs (cliente NVIDIA en compositor Intel), distribuciones físicas de teclado y cualificación con lectores de pantalla.
- *Huella dactilar y empaquetado público*: hito opcional de huella dactilar, aprobación de seguridad de los mantenedores, código fuente público, paquetes AUR y archivos de lanzamiento.
