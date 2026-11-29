#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker es una pantalla de bloqueo con Material Design 3 Expressive para Hyprland, diseñada para un arranque rápido, colores que siguen tu tema Material y movimiento fluido y elástico.

#warning[
  Screen Locker se encuentra en *desarrollo privado temprano*. La compilación predeterminada es una *vista previa de UI* con datos de ejemplo. Existe un candidato opcional `secure-lock` para pruebas aisladas, pero *no reemplaces todavía tu pantalla de bloqueo de uso diario* — aún quedan pendientes las comprobaciones piloto de suspensión/reanudación en hardware físico y la aprobación de seguridad, y no hay paquetes ni descargas públicas.
]

= Qué muestra la vista previa

La compilación predeterminada abre una ventana de vista previa interactiva que demuestra el aspecto y el comportamiento de la pantalla de bloqueo:

- Varios diseños y preajustes de color, incluidos uno centrado predeterminado, un diseño dividido, uno minimalista y un estilo atenuado.
- Cada estado de inicio de sesión: escribiendo, Bloq Mayús activado, comprobando, contraseña incorrecta, huella dactilar (incluida sin coincidencia), bloqueado temporalmente, apagando, éxito y desbloqueando.
- Un modo de privacidad que oculta los detalles del clima, multimedia y calendario.
- Opciones para pantalla completa, movimiento reducido, mostrar segundos y reloj de 12 horas.

= Candidato opcional de bloqueo de sesión

Cuando se compila con la función `secure-lock` y se invoca con `--lock`, Screen Locker admite bloqueo aislado de sesión Wayland:

- *Superficies de bloqueo por salida* — adquiere Wayland `ext-session-lock-v1` con superficies opacas de Material Design 3 Expressive en cada monitor de Hyprland.
- *Desbloqueo con contraseña Linux-PAM* — verifica tu contraseña mediante un servicio PAM dedicado `remya-screen-locker` y libera el bloqueo solo tras la confirmación del compositor.
- *Integración con Hypridle y logind* — responde a `loginctl lock-session` para el bloqueo por inactividad y antes de suspender.
- *Ajustes privados de apariencia* — lee preferencias opcionales `theme` (`system`, `dark` o `light`) y `reduced_motion` de `remya-screen-locker/settings.json` tras confirmar el bloqueo, manteniendo ocultos el calendario, la red, las notificaciones, la multimedia y la identidad del usuario.

La pantalla de bloqueo usa tu tema Material compartido desde #link("/docs/core")[Remy'a Core], y recurre a una paleta oscura opaca si Core no está en ejecución.

Consulta #link("/docs/screen-locker/whats-next")[Próximamente] para ver los requisitos restantes antes de un lanzamiento público.
