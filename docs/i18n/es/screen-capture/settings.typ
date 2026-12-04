#import "/components.typ": *

#title[Configuración]

Abre la configuración de Screen Capture desde la acción *Configuración* de su entrada de aplicación, o ejecuta:

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= Grabación

Si el audio del sistema, el micrófono y el cursor del ratón se graban de forma predeterminada.

= Selector de color

- *Después de elegir*: copiar y abrir, solo copiar o solo abrir.
- *Formatos*: el formato predeterminado, por qué formatos puedes rotar y salida en mayúsculas.
- *Historial*: cuántos colores elegidos conservar (0–128).

= Reconocimiento de texto

- *Después del reconocimiento*: copiar y mostrar el resultado, solo copiar o abrir el panel sin copiar.
- *Disposición del texto*: Auto, Líneas, Párrafo o Código. Auto usa Código para texto monoespaciado y Líneas en los demás casos.
- *Restaurar símbolos de código*: en la disposición Código, vuelve a convertir ligaduras y puntuación de ancho completo en ASCII.
- *Modelo*: Fast, Balanced (predeterminado) o Accurate. Los modelos se descargan cuando hacen falta.
- *Origen de descarga*: Hugging Face o ModelScope. Si no se puede alcanzar un origen, se usa el otro.

= Inicio

Elige entre *Inicio rápido* (predeterminado) y *Bajo demanda*. Inicio rápido mantiene Screen Capture listo en segundo plano para que las superposiciones de captura se abran al instante.

= Tema

El tema Material se comparte con tus otras aplicaciones Remy'a mediante #link("/docs/core")[Remy'a Core].
