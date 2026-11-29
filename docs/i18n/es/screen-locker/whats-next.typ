#import "/components.typ": *

#title[Próximamente]

El bloqueo de sesión Wayland, el desbloqueo por contraseña con Linux-PAM, la integración con `hypridle` y una receta candidata para Arch Linux ya se han verificado en Hyprland anidado y en pruebas con máquinas virtuales desechables de Arch. Antes de que Screen Locker esté listo para el uso diario y un lanzamiento público, quedan estos requisitos:

+ *Piloto físico de suspensión y recuperación* — verificar `s2idle`, ACPI S3, eventos de tapa, reconexión multimonitor y recuperación de consola TTY en hardware físico.
+ *Cobertura de hardware, GPU y accesibilidad* — validar configuraciones multi-GPU (como un cliente NVIDIA en un compositor Intel), distribuciones físicas de teclado y lectores de pantalla.
+ *Inicio de sesión con huella dactilar* — un hito opcional posterior que requiere un dispositivo auditado, una política y una matriz de respaldo antes de activarlo en la vista segura.
+ *Aprobación de seguridad y lanzamiento público* — aprobación de seguridad de los mantenedores, repositorio público, paquetes AUR, archivos de lanzamiento y configuración de Hyprland (`loginctl lock-session` mediante #kbd("Super") + #kbd("L")).
