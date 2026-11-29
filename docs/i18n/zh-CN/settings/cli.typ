#import "/components.typ": *

#title[命令行]

可执行文件为 `remya_settings`，安装在 `~/.local/bin` 目录中。

= 命令与参数

#table(
  columns: 2,
  table.header([命令], [行为]),
  [`remya_settings`], [打开 Remy'a Settings 窗口。],
  [`remya_settings --gui [page]`], [直接在指定页面 ID 上打开 Settings（由 `remyad` 启动 GUI 时调用）。],
  [`gtk-launch top.remya.settings`], [通过 XDG 桌面条目启动 Settings。],
)

= 通过 Remy'a Core 控制 Settings

Settings 是构建在 #link("/docs/core")[Remy'a Core] 之上的可随时销毁的前端窗口。您也可以通过 `remya` CLI 打开或关闭该窗口：

#table(
  columns: 2,
  table.header([命令], [行为]),
  [`remya open [page]`], [打开 Remy'a Settings，可选跳转到指定页面。],
  [`remya close`], [关闭 Settings 窗口，但不停止后台 `remyad`。],
)

如需从命令行直接读写设置项，请参阅 #link("/docs/core/cli")[Remy'a Core CLI 参考]。
