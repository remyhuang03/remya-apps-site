#import "/components.typ": *

#title[Línea de comandos]

El ejecutable es `remya_launcher`, instalado en `~/.local/bin`.

#table(
  columns: 2,
  table.header([Opción], [Comportamiento]),
  [`--toggle`], [Muestra Launcher o lo oculta si ya está abierto.],
  [`--clipboard`], [Abre directamente en el ámbito Portapapeles.],
  [`--characters`], [Abre directamente en el ámbito Caracteres (Emoji y símbolos).],
  [`--settings [page]`], [Abre las preferencias, opcionalmente en una página (consulta #link("/docs/launcher/internals")[Configuración y detalles internos]).],
  [`--background`], [Inicia un proceso residente precalentado, ejecutado por `top.remya.launcher.gui.service` cuando *Inicio rápido* está activado.],
  [`--quit`], [Cierra una ventana de Launcher o instancia residente existente.],
  [`--preview=<name>`], [Abre estados de vista previa de diseño con datos de ejemplo: `empty`, `results`, `calculator`, `files`, `web`, `actions`, `quick-pick`, `clipboard`, o `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`.],
)
