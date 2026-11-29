#import "/components.typ": *

#title[命令列]

執行檔名稱為 `remya_screen_capture`，安裝路徑位於 `~/.local/bin`。

#table(
  columns: 2,
  table.header([指令], [動作]),
  [`remya_screen_capture`], [開啟螢幕截圖覆蓋層（區域、視窗、全螢幕、捲動截圖）。],
  [`remya_screen_capture --record`], [開啟錄影區域設定，或切換停止目前進行中的錄影工作階段。],
  [`remya_screen_capture --color-picker` / `--mode color`], [直接以取色器模式啟動。],
  [`remya_screen_capture --settings [page]`], [開啟設定視窗，並可選填頁面 ID：`recording`、`color-picker`、`startup` 或 `material-theme`。],
  [`remya_screen_capture --background`], [啟動常駐預熱處理程序，供啟用快速啟動時的 `top.remya.screen_capture.gui.service` 使用。],
)
