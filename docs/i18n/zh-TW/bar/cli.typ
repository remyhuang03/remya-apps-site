#import "/components.typ": *

#title[命令列]

執行檔名稱為 `remya_bar`，安裝路徑位於 `~/.local/bin`。

= 指令與旗標

#table(
  columns: 2,
  table.header([指令], [行為]),
  [`remya_bar`], [在所有已連線的顯示器上啟動 Remy'a Bar，或喚起執行中的執行個體。],
  [`remya_bar --settings [page]`], [開啟獨立設定視窗，並可選擇直接跳轉至下方列出的特定頁面 ID。],
)

= 設定頁面 ID

#table(
  columns: 2,
  table.header([頁面 ID], [對應頁面]),
  [`layout`], [版面配置],
  [`osd`], [螢幕顯示（OSD，包含最低 `hyprsunset` Gamma 值設定）],
  [`weather`], [天氣],
  [`calendar`], [日曆],
  [`notifications`], [通知],
  [`ai-ring`], [AI 用量圓環],
  [`tasks`], [Tasks],
  [`material-theme`], [共用 Material 主題（透過 Core 同步）],
  [`account`], [Google 帳號與共用個人頭像],
)

= D-Bus 快捷鍵訊號

Bar 會在工作階段匯流排（session bus）的物件路徑 `/top/remya/bar` 監聽介面 `top.remya.bar.Shortcuts` 的訊號。每個訊號皆須傳入 Hyprland 執行個體簽章（`$HYPRLAND_INSTANCE_SIGNATURE`）作為引數：

#table(
  columns: 2,
  table.header([訊號], [效果]),
  [`ToggleSidebar`], [切換快速設定側邊欄],
  [`VolumeUp` / `VolumeDown`], [調整音量並顯示 OSD 提示],
  [`VolumeMute`], [切換靜音並顯示 OSD 提示],
  [`BrightnessUp` / `BrightnessDown`], [調整亮度並顯示 OSD 提示],
)

範例：

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

可直接複製使用的 Hyprland 快捷鍵設定請參閱 #link("/docs/bar/install")[安裝與更新]。
