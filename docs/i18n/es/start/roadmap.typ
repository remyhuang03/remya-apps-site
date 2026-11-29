#import "/components.typ": *

#title[Hoja de ruta]

En qué punto se encuentra hoy cada aplicación y en qué se está trabajando a continuación.

= Estado

#table(
  columns: 4,
  table.header([Aplicación], [Etapa], [Último lanzamiento], [Enfoque actual]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.3.0`], [Integraciones de configuración del sistema restantes y estabilidad de la API hacia la 1.0.],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.3.0`], [Pulido, rendimiento y mejoras de estabilidad tras el lanzamiento de Clima y Google Calendar/Tasks.],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.4.0`], [Pulido del editor de grabación y anotaciones y refinamientos multipantalla.],
  [#link("/docs/launcher")[Launcher]], [#badge("beta", "Beta")], [`v0.1.0`], [Pulido de rendimiento, precisión FP8 opcional y aritmética general de calendario.],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261126.0`], [Más páginas habilitadas (454 de 764 controles en 51 de 72 páginas) y paso de Dev a Beta.],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Vista previa")], [Ninguno aún], [Prueba piloto física, verificación de GPU, accesibilidad y seguridad para el candidato opcional `--lock` antes del primer lanzamiento público.],
)

= Lanzado recientemente (2026-11-27)

- *Core `v0.3.0`* — inicio de sesión opcional con cuenta de Google (respaldado por el depósito de claves), sincronización de avatar, Google Calendar y Google Tasks de solo lectura, atenuación por salida con mínimos de brillo seguros y controles de elección MD3E unificados.
- *Bar `v0.3.0`* — píldora del clima y panel de pronóstico, Google Calendar y Google Tasks en la tarjeta del reloj, deslizadores OSD de volumen/brillo arrastrables, configuración de Diseño por filas, notificaciones rediseñadas y atajos hacia Launcher.
- *Screen Capture `v0.4.0`* — arranque residente opcional (`--background`), vistas previas multipantalla más nítidas, modo dedicado de selector de color, arrastre de región limitado a la pantalla y acciones de selección Copiar/Editar/Escanear QR.
- *Launcher `v0.1.0`* — pasó a Beta con arranque residente, modo directo de Caracteres (`--characters`) y cálculos químicos de masa molar y concentración.

= A más largo plazo

- *Screen Locker* — completar la prueba piloto física y los controles de GPU, accesibilidad y seguridad del candidato opcional `--lock` (`ext-session-lock-v1` + Linux-PAM) y publicar un primer lanzamiento público.
- *Settings* — seguir habilitando los controles restantes de solo vista previa, especialmente en Accesibilidad (1 de 106 disponibles hoy), Cuentas (2 de 46), Privacidad y seguridad (0 de 6) y Apariencia (92 de 206), y pasar de Dev a Beta.
- *Launcher* — precisión FP8 opcional y aritmética general de calendario en la calculadora.
