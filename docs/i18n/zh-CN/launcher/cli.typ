#import "/components.typ": *

#title[命令行]

可执行文件为 `remya_launcher`，安装在 `~/.local/bin` 目录中。

#table(
  columns: 2,
  table.header([参数], [行为]),
  [`--toggle`], [显示 Launcher，如果已打开则隐藏。],
  [`--clipboard`], [直接打开“剪贴板”作用域。],
  [`--characters`], [直接打开“字符（表情与符号）”作用域。],
  [`--settings [page]`], [打开偏好设置，可选指定跳转页面（参见 #link("/docs/launcher/internals")[配置与内部机制]）。],
  [`--background`], [启动预热的常驻进程；启用 *快速启动* 时由 `top.remya.launcher.gui.service` 运行。],
  [`--quit`], [关闭已有的 Launcher 窗口或常驻实例。],
  [`--preview=<name>`], [使用示例数据打开设计预览状态：`empty`、`results`、`calculator`、`files`、`web`、`actions`、`quick-pick`、`clipboard`，或 `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`。],
)
