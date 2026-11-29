#import "/components.typ": *

#title[Командная строка]

Исполняемый файл — `remya_screen_capture`, устанавливается в `~/.local/bin`.

#table(
  columns: 2,
  table.header([Команда], [Действие]),
  [`remya_screen_capture`], [Открыть оверлей скриншота (область, окно, весь экран, прокрутка).],
  [`remya_screen_capture --record`], [Открыть выбор области записи или переключить активную сессию записи.],
  [`remya_screen_capture --color-picker` / `--mode color`], [Запустить сразу в режиме пипетки цвета.],
  [`remya_screen_capture --settings [page]`], [Открыть настройки, при необходимости на странице: `recording`, `color-picker`, `startup` или `material-theme`.],
  [`remya_screen_capture --background`], [Запустить резидентный прогретый процесс, используемый `top.remya.screen_capture.gui.service`, когда включён быстрый запуск.],
)
