#import "/components.typ": *

#title[Registro de cambios]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- Servicio compartido de cuenta de Google: flujo OAuth de escritorio con PKCE S256 + OpenID Connect y tokens almacenados en el depósito de claves Secret Service (`libsecret`), sincronización opcional de foto de perfil, instantáneas de solo lectura de Google Calendar y lectura/escritura de Google Tasks.
- Aislamiento de atenuación de pantalla por salida mediante `hyprsunset`, y una variable de entorno opcional `REMYA_BACKLIGHT_RAW_ONE` para paneles verificados con retroiluminación sin procesar en `1`.
- Controles de elección MD3E unificados (`SettingsSegmentedButton` y `SettingChoice`) en `remya_ui`.
- Shells de desarrollo para NixOS (`shell.nix`, `nix/flutter-shell.nix`) y guía de depuración.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[Notas de lanzamiento]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- Tema Material y foto de perfil compartidos, editables desde cualquier aplicación Remy'a.
- Elección de a qué pantalla pertenece una pantalla táctil.
- Muestra si cada volumen de disco está cifrado (solo lectura).
- Más fiable: límites de tiempo al esperar credenciales y las aplicaciones se reconectan automáticamente a las actualizaciones en vivo.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[Notas de lanzamiento]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Primera beta independiente, separada de Settings: el servicio en segundo plano, la herramienta de línea de comandos `remya`, el almacenamiento para preferencias de aplicaciones, el manejo cuidadoso de la configuración del sistema y el actualizador opcional del sistema.
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[Notas de lanzamiento]
