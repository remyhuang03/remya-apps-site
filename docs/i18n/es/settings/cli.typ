#import "/components.typ": *

#title[Línea de comandos]

El ejecutable es `remya_settings`, instalado en `~/.local/bin`.

= Comandos y opciones

#table(
  columns: 2,
  table.header([Comando], [Comportamiento]),
  [`remya_settings`], [Abre la ventana de Remy'a Settings.],
  [`remya_settings --gui [page]`], [Abre Settings directamente en un ID de página específico (usado por `remyad` al iniciar la interfaz).],
  [`gtk-launch top.remya.settings`], [Lanza Settings mediante su entrada de escritorio XDG.],
)

= Controlar Settings mediante Remy'a Core

Settings es una interfaz desechable sobre #link("/docs/core")[Remy'a Core]. También puedes abrir o cerrar la ventana mediante la CLI `remya`:

#table(
  columns: 2,
  table.header([Comando], [Comportamiento]),
  [`remya open [page]`], [Abre Remy'a Settings, opcionalmente en una página específica.],
  [`remya close`], [Cierra la ventana de Settings sin detener `remyad`.],
)

Consulta la #link("/docs/core/cli")[referencia de CLI de Remy'a Core] para leer y escribir ajustes directamente desde la línea de comandos.
