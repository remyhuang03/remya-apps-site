#import "/components.typ": *

#title[命令行]

可执行文件为 `remya_screen_capture`，安装在 `~/.local/bin` 目录中。

#table(
  columns: 2,
  table.header([命令], [操作]),
  [`remya_screen_capture`], [打开截图遮罩层（区域、窗口、全屏、滚动截图）。],
  [`remya_screen_capture --record`], [打开录屏区域选择界面，或切换当前正在进行的录制会话。],
  [`remya_screen_capture --color-picker` / `--mode color`], [直接以取色器模式启动。],
  [`remya_screen_capture --settings [page]`], [打开设置窗口，可选直接跳转到指定页面：`recording`、`color-picker`、`startup` 或 `material-theme`。],
  [`remya_screen_capture --background`], [在启用快速启动时，启动由 `top.remya.screen_capture.gui.service` 管理的常驻预热进程。],
)
