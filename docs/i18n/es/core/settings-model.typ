#import "/components.typ": *

#title[Modelo de configuración]

= Niveles

Core divide la configuración en tres niveles para que instalar una aplicación nunca modifique en silencio ajustes del escritorio no relacionados:

#table(
  columns: 3,
  table.header([Nivel], [Propietario], [Ruta de persistencia]),
  [Sistema], [Crates de funciones (`display`, `input`, `network`, `power`, `sound`, ...)], [`$XDG_CONFIG_HOME/remya/system/`],
  [Compartido], [Tema Material (`theme.toml`), formatos de hora y fecha (`formats.toml`), listas de fuentes (`typography.toml`), acento del fondo (`accent.toml`), puntos finales de IA (`ai.toml`), cliente Google OAuth opcional (`google-oauth-client.json`)], [`$XDG_CONFIG_HOME/remya/shared/`],
  [Aplicación], [Registros individuales de aplicaciones en `remya/apps/<id>.json`], [`$XDG_CONFIG_HOME/remya/<app>/settings.toml`],
)

= Gestionado bajo demanda

Una función del sistema pasa a estar *gestionada* solo cuando existe su archivo de instantánea guardado: tras `remya manage <feature>`, tras abrir su página en Settings o tras un `set` o `resolve` exitoso. Hasta entonces, `remyad` solo observa el estado en vivo y nunca escribe archivos de Hyprland o del sistema al arrancar.

Cuando la configuración guardada de una función gestionada difiere del estado en vivo del escritorio, Core conserva ambos valores, informa de un conflicto y espera una decisión explícita: `resolve <feature> system` (adoptar el valor vivo del sistema) o `resolve <feature> settings` (aplicar el valor guardado).

Los valores que cambian de forma natural siguen siempre el estado en vivo: volumen, silencio, dispositivos de audio predeterminados, radio Wi-Fi, estado de VPN/punto de acceso, colas CUPS y entradas de inicio automático.

= Preferencias propias de las aplicaciones

Las aplicaciones registran esquemas JSON estrictos Draft 2020-12 en `$XDG_DATA_HOME/remya/apps/<id>.json`. Core:

- valida las escrituras de forma atómica y rechaza valores JSON `null`;
- calcula una revisión SHA-256 para cada valor;
- admite `Replace(id, json, revision)`, para que editores concurrentes detecten conflictos en lugar de sobrescribir en silencio otra ventana.
