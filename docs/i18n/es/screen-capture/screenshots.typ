#import "/components.typ": *

#title[Capturas y edición]

= Hacer una captura de pantalla

Pulsa tu atajo de captura de pantalla. La pantalla se congela de inmediato, así que los menús abiertos y los efectos al pasar el puntero permanecen exactamente como estaban. Después elige qué capturar:

- *Región*: arrastra con el botón izquierdo para seleccionar cualquier área (permanece limitada a la pantalla inicial) o haz clic para capturar la pantalla completa. Junto a la lupa de color aparecen sugerencias de puntero.
- *Ventana*: elige una sola ventana (pulsa #kbd("Tab") para cambiar entre los modos Región y Ventana).
- *Desplazamiento*: selecciona una región y luego elige *Desplazamiento*; Screen Capture desplazará hacia abajo automáticamente y unirá las partes en una sola imagen larga.

Después de arrastrar una región con el botón izquierdo, elige *Copiar* (#kbd("Ctrl") + #kbd("C")), *Editar* (#kbd("Enter")) o *Desplazamiento*.

Para ajustar con precisión una selección, mantén #kbd("Shift") mientras arrastras para conservar la relación de aspecto, o mueve sus bordes 1 píxel con las teclas de flecha, o 10 píxeles con #kbd("Shift") + teclas de flecha.

= Herramientas de selección y escaneo QR

Arrastra una región con el botón derecho (o haz clic derecho en una ventana) para abrir las herramientas de selección en lugar de copiar o editar:

- *Escanear QR* (#kbd("Enter")): decodifica los códigos QR del área seleccionada, copia el texto decodificado al portapapeles y ofrece un botón *Abrir* cuando el resultado es un único enlace `http` o `https`.

= Anotar y recortar

Tras capturar, la imagen se abre en el editor integrado. Dibuja anotaciones, recorta y luego copia el resultado al portapapeles o guárdalo en tu carpeta Imágenes.

#table(
  columns: 2,
  table.header([Atajo], [Acción]),
  [#kbd("Ctrl") + #kbd("Z") / #kbd("Ctrl") + #kbd("Y")], [Deshacer / rehacer una anotación o recorte.],
  [#kbd("Ctrl") + #kbd("C") / #kbd("Ctrl") + #kbd("S")], [Copiar la imagen / guardarla en Imágenes.],
  [#kbd("Ctrl") + #kbd("D")], [Duplicar la selección.],
  [#kbd("[") / #kbd("]")], [Reducir / aumentar el grosor del pincel o trazo.],
  [#kbd("Ctrl") + #kbd("+") / #kbd("-") / #kbd("0") / #kbd("1")], [Acercar, alejar, ajustar a la ventana o mostrar al 100%.],
  [#kbd("Space") + arrastrar], [Desplazarse por una imagen ampliada.],
  [#kbd("Enter") / #kbd("Delete")], [Aplicar el recorte / eliminar la anotación seleccionada.],
  [#kbd("Esc")], [Cancelar la herramienta actual o cerrar el editor.],
)
