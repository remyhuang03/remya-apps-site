#import "/components.typ": *

#title[Usar Bar]

Bar aparece en cada monitor conectado, en el borde superior o inferior. Se ajusta automáticamente cuando conectas o desconectas un monitor o cambias su escala, y se oculta detrás de las ventanas en pantalla completa.

= Elementos de la barra

- *Espacios de trabajo*: muestra los espacios de trabajo activos y ocupados, las aplicaciones en ellos, la ventana enfocada y los espacios de trabajo que requieren atención. Haz scroll para cambiar de espacio de trabajo, usa el botón atrás para salir de un espacio de trabajo especial y haz clic derecho para abrir una vista general.
- *Ventana actual y multimedia*: el título y la aplicación de la ventana enfocada, además de controles multimedia para lo que se esté reproduciendo. Los títulos largos pueden desplazarse.
- *Recursos del sistema*: uso en vivo de CPU, memoria, red y GPU, incluidas tarjetas NVIDIA.
- *Reloj y notificaciones*: hora y fecha (segundos opcionales, siguiendo los formatos compartidos de Remy'a) y un contador de notificaciones sin leer.
- *Temporizadores*: la siguiente cuenta atrás, alarma o el cronómetro.
- *Estante*: archivos, texto y descargas nuevas. Arrastra elementos a la barra, o pega con #kbd("Ctrl") + #kbd("V") en el panel.
- *Bandeja*: iconos y menús de aplicaciones que se ejecutan en segundo plano. Las aplicaciones que rara vez necesitas pueden replegarse.
- *Clima*: icono del clima actual, temperatura o ambos, opcionalmente coloreado según las condiciones.
- *Batería y uso de IA*: estado de carga y anillos de uso para tus suscripciones de IA (requiere el paquete opcional `codexbar-cli`). La píldora compacta muestra cuánto falta para que se reinicie la ventana más ajustada cuando la cuota es baja.

= Paneles

Pasa el puntero sobre un elemento de la barra (o haz clic en él, si eliges abrir al hacer clic en la configuración de Diseño) para abrir un panel detallado junto a él:

- *Monitor del sistema*: uso de CPU, GPU y memoria, y un gráfico de tráfico de red con tasa de actualización e intervalo de historial configurables.
- *Fecha y hora*: un reloj grande, números de semana, calendarios mensual y semanal, una agenda opcional de solo lectura de Google Calendar con enlaces a reuniones, y Google Tasks opcional (vistas *Trabajando en*, *Hoy* y *Próximas* donde puedes marcar o deshacer tareas, o abrir Google Tasks en el navegador para editarlas por completo).
- *Tiempo*: cuentas atrás y alarmas (una duración o una hora del reloj), un cronómetro con vueltas y un temporizador fijado al escritorio.
- *Estante*: archivos y texto preparados. Las descargas nuevas pueden prepararse y luego salir una vez que se usan, o al cabo de un día.
- *Clima*: pronósticos por hora y de 7 días con ubicaciones guardadas, viento, precipitación y apariencia adaptada al tiempo.
- *Multimedia*: colores adaptados a la carátula del álbum, barra de búsqueda y deslizador de volumen.
- *Batería y energía*: nivel de carga, consumo eléctrico, salud de la batería y ciclos de carga, y cambio de perfil de energía.
- *Uso de IA*: límites de sesión y semanales por proveedor, tiempo restante hasta su reinicio y gráficos de uso diario.

= Configuración rápida

Pulsa #kbd("Super") + #kbd("A") (después de #link("/docs/bar/install#set-up-keyboard-bindings")[configurar los atajos de teclado]) para abrir la barra lateral de Configuración rápida. Incluye red, Bluetooth, audio, luz nocturna, modo oscuro, No molestar, modo avión, ahorro de energía, silenciar micrófono, acciones de energía, interruptor para mantener la pantalla activa, accesos directos para capturas de pantalla, grabación de pantalla, selector de color e historial del portapapeles de #link("/docs/launcher")[Launcher], y un teclado en pantalla (que también incluye los botones *Caracteres* y *Portapapeles* de Launcher).

= Volumen, brillo y notificaciones

- *Ventana emergente de volumen*: muestra cada cambio al pulsar las teclas de volumen, o arrastra el deslizador directamente con el ratón. Puedes amplificar el volumen hasta el 150%.
- *Ventana emergente de brillo*: funciona tanto con retroiluminación real de pantalla como con atenuación por software por salida, admite arrastre con el ratón y permanece visible sobre aplicaciones en pantalla completa.
- *Notificaciones*: tu historial se conserva entre reinicios en tarjetas agrupadas, las alertas pueden aparecer en el lado izquierdo o derecho de la pantalla, No molestar silencia las ventanas emergentes y Limpiar todo puede eliminar opcionalmente también las notificaciones críticas.
