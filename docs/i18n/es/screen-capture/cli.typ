#import "/components.typ": *

#title[Línea de comandos]

El ejecutable es `remya_screen_capture`, instalado en `~/.local/bin`.

#table(
  columns: 2,
  table.header([Comando], [Acción]),
  [`remya_screen_capture`], [Abre la superposición de captura de pantalla (región, ventana, pantalla completa, desplazamiento).],
  [`remya_screen_capture --record`], [Abre la configuración de región de grabación o alterna la sesión de grabación activa.],
  [`remya_screen_capture --color-picker` / `--mode color`], [Inicia directamente en el modo de selector de color.],
  [`remya_screen_capture --settings [page]`], [Abre la configuración, opcionalmente en una página: `recording`, `color-picker`, `startup` o `material-theme`.],
  [`remya_screen_capture --background`], [Inicia el proceso residente preparado utilizado por `top.remya.screen_capture.gui.service` cuando el inicio rápido está activado.],
)
