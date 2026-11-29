#import "/components.typ": *

#title[命令列]

執行檔名稱為 `remya_settings`，安裝路徑位於 `~/.local/bin`。

= 指令與旗標

#table(
  columns: 2,
  table.header([指令], [行為]),
  [`remya_settings`], [開啟 Remy'a Settings 視窗。],
  [`remya_settings --gui [page]`], [直接開啟 Settings 並跳轉至指定的頁面 ID（由 `remyad` 啟動 GUI 時使用）。],
  [`gtk-launch top.remya.settings`], [透過其 XDG 桌面項目啟動 Settings。],
)

= 透過 Remy'a Core 控制 Settings

Settings 是建立在 #link("/docs/core")[Remy'a Core] 之上的可隨時關閉式前端視窗。您也可以透過 `remya` CLI 開啟或關閉此視窗：

#table(
  columns: 2,
  table.header([指令], [行為]),
  [`remya open [page]`], [開啟 Remy'a Settings，並可選填要跳轉的特定頁面。],
  [`remya close`], [關閉 Settings 視窗，且不會停止 `remyad` 背景服務。],
)

若要直接從命令列讀寫設定，請參閱 #link("/docs/core/cli")[Remy'a Core CLI 參考]。
