#import "/components.typ": *

#title[Notas de lanzamiento]

Historial de lanzamientos de toda la suite, del más reciente al más antiguo. Cada aplicación también tiene su propio registro de cambios: #link("/docs/core/changelog")[Core], #link("/docs/bar/changelog")[Bar], #link("/docs/screen-capture/changelog")[Screen Capture], #link("/docs/launcher/changelog")[Launcher], #link("/docs/settings/changelog")[Settings].

= 2026-11-27

== Remy'a Screen Capture v0.4.0 #badge("beta", "Beta")

- Arranque residente opcional (`--background`) y una nueva página de configuración de *Inicio*.
- Vistas previas multipantalla más nítidas, un modo dedicado de selector de color, arrastre de región limitado a la pantalla con sugerencias de puntero junto a la lupa, acciones rápidas de *Copiar* / *Editar* / *Escanear QR* tras seleccionar y un asa acoplada para la barra de grabación.
- Requiere Core `v0.3.0`. #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.4.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.1.0 #badge("beta", "Beta")

- Pasó de Dev a Beta, con paquetes AUR precompilados y desde fuente (`remya-launcher-bin`, `remya-launcher`).
- Arranque residente configurable (`top.remya.launcher.gui.service`), modo directo de Caracteres (`--characters`), cálculos químicos de masa molar y concentración, favicons persistentes en el historial web y controles de configuración MD3E unificados.
- Requiere Core `v0.3.0`. #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.3.0 #badge("beta", "Beta")

- Píldora del clima y panel de pronóstico, Google Calendar y Google Tasks de solo lectura dentro de la tarjeta del reloj, y sincronización opcional de cuenta y avatar de Google.
- Configuración de Diseño rediseñada por filas, opciones de actualización/historial en la tarjeta del Sistema, notificaciones agrupadas rediseñadas con elección del lado de alerta y acción para limpiar las críticas, deslizadores OSD de volumen/brillo arrastrables con atenuación por salida, y atajos de Configuración rápida / teclado en pantalla hacia Launcher.
- Requiere Core `v0.3.0`. #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Settings v0.1.0-dev.20261126.0 #badge("dev", "Dev")

- Adoptó controles de elección MD3E unificados de `remya_ui`, sincronizó las dependencias de vista previa de cámara con Core `v0.3.0` y añadió soporte de shell de desarrollo en NixOS.
- Requiere Core `v0.3.0`. #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261126.0")[Notas de lanzamiento], #link("/docs/settings")[Documentación de Settings]

== Remy'a Core v0.3.0 #badge("beta", "Beta")

- Autorización compartida de cuenta de Google almacenada en el depósito de claves del sistema, sincronización de avatar de Google y soporte de solo lectura para Google Calendar y Google Tasks en el demonio, la API D-Bus y la CLI.
- Atenuación de pantalla por salida con mínimos de brillo seguros y controles de elección MD3E unificados en `remya_ui`.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-11-18

== Remy'a Bar v0.2.1 #badge("beta", "Beta")

- Los indicadores de volumen, silencio y brillo ahora se muestran mientras una aplicación está en pantalla completa.
- Requiere Core `v0.2.0`. #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.1")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Screen Capture v0.3.0 #badge("beta", "Beta")

- El tema Material compartido ahora se aplica antes de que se abran las ventanas de captura, editor y configuración.
- Edición de imágenes más fluida, avance cuadro a cuadro y recorte en el editor de vídeo, interruptores de audio en los controles de grabación, arrastre de barra más rápido y límites de tiempo para que un paso de captura bloqueado no cuelgue la aplicación.
- Requiere Core `v0.2.0`. #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[Notas de lanzamiento], #link("/docs/screen-capture")[Documentación de Screen Capture]

== Remy'a Launcher v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Primer lanzamiento de desarrollo versionado: aplicaciones, búsqueda de archivos (por nombre y contenido, con vistas previas y acciones), búsqueda web con marcadores e historial del navegador opcionales, selector de ventanas, calculadora, emojis sin conexión (Emoji 18) y símbolos, e historial del portapapeles.
- Requiere Core `v0.2.0`. #link("https://github.com/remyhuang03/remya-launcher/releases/tag/v0.1.0-dev.20261118.0")[Notas de lanzamiento], #link("/docs/launcher")[Documentación de Launcher]

== Remy'a Bar v0.2.0 #badge("beta", "Beta")

- La barra ahora puede colocarse arriba o abajo de la pantalla (*Configuración de Bar → Diseño*), con cambios de diseño animados.
- Tema Material compartido y edición de foto de perfil, indicadores animados de volumen y brillo, y recuperación cuando se reconecta una pantalla.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.2.0")[Notas de lanzamiento], #link("/docs/bar")[Documentación de Bar]

== Remy'a Settings v0.1.0-dev.20261118.0 #badge("dev", "Dev")

- Tema Material compartido y edición de foto de perfil, elección de qué pantalla controla una pantalla táctil y una vista de solo lectura del estado de cifrado de disco.
- Actualización más fiable de los valores del sistema en vivo y de los iconos de aplicaciones.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261118.0")[Notas de lanzamiento], #link("/docs/settings")[Documentación de Settings]

== Remy'a Core v0.2.0 #badge("beta", "Beta")

- Tema Material compartido y foto de perfil para todas las aplicaciones, asignación de pantalla táctil a monitor, estado de cifrado de disco de solo lectura, límites de tiempo en solicitudes de credenciales y reconexión automática para las aplicaciones.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[Notas de lanzamiento], #link("/docs/core")[Documentación de Core]

= 2026-11-14

== Remy'a Screen Capture v0.2.0 #badge("beta", "Beta")

- Una ventana de configuración dedicada, y ahora la pantalla se congela mientras se abre la superposición de captura.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[Notas de lanzamiento]

== Remy'a Bar v0.1.0 #badge("beta", "Beta")

- Primera beta, ahora construida sobre Core, con su propia ventana de configuración e indicadores en pantalla para eventos del sistema.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261114.0 #badge("dev", "Dev")

- Reconstruida sobre Core: Settings es ahora una ventana ligera que puedes cerrar en cualquier momento y enumera tus aplicaciones Remy'a instaladas.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261114.0")[Notas de lanzamiento]

== Remy'a Core v0.1.0 #badge("beta", "Beta")

- Primera beta del servicio compartido en segundo plano, con la herramienta de línea de comandos `remya` y un asistente de actualización del sistema.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[Notas de lanzamiento]

= 2026-11-13

== Remy'a Screen Capture v0.1.0 #badge("beta", "Beta")

- Primera beta: capturas de región, ventana y desplazamiento, editor de anotaciones, grabación de pantalla con dibujo en vivo, recortador y exportación de vídeo, y selector de color.
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261113.0 #badge("dev", "Dev")

- Gestión de impresoras, reglas de ventana y variables de sesión de Hyprland, ubicación de indicadores en pantalla y configuración del portapapeles de Launcher.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261113.0")[Notas de lanzamiento]

= 2026-11-11

== Remy'a Bar v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Historial de notificaciones que sobrevive a reinicios, anillos y tarjeta de uso de IA de CodexBar, y recuperación tras cambios de pantalla o suspensión.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0-dev.20261111.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261111.0 #badge("dev", "Dev")

- Página de IA rediseñada, más controles de escritorio, apariencia e idioma, e instalación más segura de paquetes de temas.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261111.0")[Notas de lanzamiento]

= 2026-11-09

== Remy'a Bar v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- Primera vista previa de desarrollo: una barra en cada monitor con espacios de trabajo, multimedia, bandeja, reloj, tarjetas de energía y recursos, estadísticas de GPU NVIDIA y Configuración rápida.
- #link("https://github.com/remyhuang03/remya-bar/releases/tag/v0.1.0-dev.20261109.0")[Notas de lanzamiento]

== Remy'a Settings v0.1.0-dev.20261109.0 #badge("dev", "Dev")

- Primera vista previa de desarrollo que cubre pantallas, fondo, energía, dispositivos de entrada, temas y multitarea.
- #link("https://github.com/remyhuang03/remya-settings/releases/tag/v0.1.0-dev.20261109.0")[Notas de lanzamiento]
