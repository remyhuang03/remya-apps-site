#import "/components.typ": *

#title[Командная строка]

Исполняемый файл — `remya_launcher`, устанавливается в `~/.local/bin`.

#table(
  columns: 2,
  table.header([Флаг], [Поведение]),
  [`--toggle`], [Показать Launcher или скрыть его, если он уже открыт.],
  [`--clipboard`], [Открыть сразу в области «Буфер обмена».],
  [`--characters`], [Открыть сразу в области «Символы (эмодзи и знаки)».],
  [`--settings [page]`], [Открыть настройки, при необходимости на определённой странице (см. #link("/docs/launcher/internals")[Конфигурация и устройство]).],
  [`--background`], [Запустить предварительно прогретый резидентный процесс, управляемый `top.remya.launcher.gui.service`, когда включён *Быстрый запуск*.],
  [`--quit`], [Закрыть существующее окно Launcher или резидентный экземпляр.],
  [`--preview=<name>`], [Открыть состояния превью дизайна с тестовыми данными: `empty`, `results`, `calculator`, `files`, `web`, `actions`, `quick-pick`, `clipboard` или `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`.],
)
