#import "/components.typ": *

#title[Командная строка]

Исполняемый файл — `remya_settings`, устанавливается в `~/.local/bin`.

= Команды и флаги

#table(
  columns: 2,
  table.header([Команда], [Поведение]),
  [`remya_settings`], [Открыть окно Remy'a Settings.],
  [`remya_settings --gui [page]`], [Открыть Settings сразу на конкретном идентификаторе страницы (используется `remyad` при запуске GUI).],
  [`gtk-launch top.remya.settings`], [Запустить Settings через его desktop-запись XDG.],
)

= Управление Settings через Remy'a Core

Settings — это лёгкий клиент-оболочка поверх #link("/docs/core")[Remy'a Core]. Окно также можно открывать и закрывать через CLI `remya`:

#table(
  columns: 2,
  table.header([Команда], [Поведение]),
  [`remya open [page]`], [Открыть Remy'a Settings, при необходимости на конкретной странице.],
  [`remya close`], [Закрыть окно Settings, не останавливая `remyad`.],
)

О чтении и записи настроек напрямую из командной строки см. в #link("/docs/core/cli")[справочнике CLI Remy'a Core].
