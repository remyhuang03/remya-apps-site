#import "/components.typ": *

#title[Usar Settings]

= Cómo moverte

- Pulsa #kbd("Ctrl") + #kbd("F") o #kbd("Ctrl") + #kbd("E") para buscar en toda la configuración. Pulsa #kbd("Esc") para limpiar la búsqueda.
- Pulsa #kbd("Alt") + #kbd("Left") para volver a la página anterior.
- La ventana se abre en 1280 × 720 y puede reducirse hasta 360 × 600, salvo que tus reglas de mosaico en Hyprland le asignen otro tamaño.

= Qué hay disponible

Settings muestra la lista completa de controles planeados. Los controles que aún no están listos siguen visibles pero desactivados, marcados como *planeado*, para que puedas ver lo que viene. Hoy funcionan 454 de 764 controles, en 51 de 72 páginas.

#table(
  columns: 3,
  table.header([Categoría], [Funcionales / total], [Qué puedes hacer]),
  [IA], [1 / 1], [Proveedores de IA compartidos e integración con CodexBar.],
  [Sistema], [146 / 167], [Resolución de pantalla, escala y orientación, Luz nocturna, limpieza de almacenamiento, nombre del dispositivo e información del sistema.],
  [Sonido], [15 / 17], [Dispositivos de salida y entrada, volumen, silencio y enrutamiento de audio por aplicación.],
  [Energía y batería], [19 / 20], [Historial de batería, consumo eléctrico, umbrales de ahorro de energía y qué ocurre cuando estás inactivo.],
  [Bluetooth y dispositivos], [63 / 67], [Emparejar dispositivos Bluetooth, ratón, panel táctil, teclado y atajos, qué pantalla controla una pantalla táctil y vista previa de cámara.],
  [Red e internet], [63 / 63], [Conexiones, Wi-Fi, VPN, configuración de proxy y tráfico en vivo.],
  [Apariencia], [92 / 206], [Tema Material compartido, fondos de pantalla, temas de iconos y cursor, fuentes, apariencia de ventanas, animaciones, espacios de trabajo y timbre del sistema.],
  [Aplicaciones], [32 / 37], [Aplicaciones predeterminadas, aplicaciones instaladas, AppImages, aplicaciones de inicio y aplicaciones Remy'a.],
  [Cuentas], [2 / 46], [Tu foto de perfil y nombre compartidos de Remy'a.],
  [Hora e idioma], [11 / 19], [Reloj, zona horaria, hora automática, idioma y formato regional.],
  [Accesibilidad], [1 / 106], [Tamaño del texto. Otros controles de accesibilidad están planeados.],
  [Privacidad y seguridad], [0 / 6], [Todos los controles siguen planeados.],
  [Actualizaciones del sistema], [9 / 9], [Buscar actualizaciones de paquetes de Arch e instalarlas.],
)

= Aplicaciones Remy'a

La página *Aplicaciones Remy'a* enumera cada aplicación Remy'a que tienes instalada y abre su propia ventana de configuración. Bar, Launcher y Screen Capture guardan sus preferencias en sus propias ventanas en lugar de hacerlo dentro de Settings.

= Cuando el sistema y tu configuración guardada no coinciden

Si el valor que guardaste para un ajuste no coincide con lo que el sistema está usando realmente, Settings muestra ambos. Elige *Adoptar sistema* para mantener el valor actual del sistema, o *Aplicar guardado* para restaurar el que tenías guardado.
