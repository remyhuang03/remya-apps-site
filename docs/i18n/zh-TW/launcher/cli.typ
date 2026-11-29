#import "/components.typ": *

#title[命令列]

執行檔名稱為 `remya_launcher`，安裝路徑位於 `~/.local/bin`。

#table(
  columns: 2,
  table.header([旗標], [行為]),
  [`--toggle`], [顯示 Launcher；若已開啟則隱藏。],
  [`--clipboard`], [直接開啟剪貼簿作用域。],
  [`--characters`], [直接開啟字元（Emoji 與符號）作用域。],
  [`--settings [page]`], [開啟偏好設定視窗，並可選填要開啟的頁面 ID（見 #link("/docs/launcher/internals")[設定與內部架構]）。],
  [`--background`], [啟動預熱的常駐處理程序，在啟用 *快速啟動* 時由 `top.remya.launcher.gui.service` 執行。],
  [`--quit`], [關閉現有的 Launcher 視窗或常駐執行個體。],
  [`--preview=<name>`], [使用範例資料開啟設計預覽狀態：`empty`、`results`、`calculator`、`files`、`web`、`actions`、`quick-pick`、`clipboard`，或 `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`。],
)
