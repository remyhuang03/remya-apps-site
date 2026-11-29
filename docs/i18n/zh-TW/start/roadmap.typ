#import "/components.typ": *

#title[開發藍圖]

各款應用程式目前的進度以及接下來的開發重點。

= 目前狀態

#table(
  columns: 4,
  table.header([應用程式], [階段], [最新版本], [目前開發重點]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.3.0`], [完成剩餘系統設定整合，並朝向 1.0 穩定 API 邁進。],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.3.0`], [在推出天氣與 Google 日曆／Tasks 後，進行細節打磨、效能優化與穩定度提升。],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.4.0`], [精進錄影與標註編輯器體驗，並持續優化多螢幕顯示支援。],
  [#link("/docs/launcher")[Launcher]], [#badge("beta", "Beta")], [`v0.1.0`], [效能微調、選用的 FP8 浮點精度支援，以及通用日曆日期運算。],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261126.0`], [啟用更多設定頁面（目前於 72 個頁面中已啟用 51 頁、764 個控制項中已啟用 454 個），準備從 Dev 邁向 Beta。],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Preview")], [尚無發布], [針對選用啟用的 `--lock` 候選版本進行實體測試、GPU、無障礙與安全性驗證，完成後方進行首次公開發布。],
)

= 近期已發布（2026-11-27）

- *Core `v0.3.0`* — 選用 Google 帳號登入（金鑰圈儲存）、個人頭像同步、唯讀 Google 日曆與 Google Tasks、依輸出螢幕調整的調暗下限控制，以及統一的 MD3E 選擇控制項。
- *Bar `v0.3.0`* — 天氣膠囊與預報面板、時鐘卡片內的 Google 日曆與 Google Tasks、可拖曳音量／亮度 OSD 滑桿、列式版面配置設定、新版通知中心，以及 Launcher 捷徑。
- *Screen Capture `v0.4.0`* — 選用常駐啟動（`--background`）、更清晰的多螢幕預覽、專屬取色器模式、限於單一顯示器的區域拖曳，以及選取後複製／編輯／掃描 QR 碼動作。
- *Launcher `v0.1.0`* — 正式進入 Beta 階段，支援常駐啟動、直接開啟字元模式（`--characters`）以及化學莫耳質量與濃度計算。

= 長期規劃

- *Screen Locker* — 完成選用 `--lock`（`ext-session-lock-v1` + Linux-PAM）候選版的實體測試、GPU、無障礙與安全性驗證門檻，並發布首個公開版本。
- *Settings* — 持續啟用剩餘僅供預覽的控制項，特別是無障礙（目前 106 項中已啟用 1 項）、帳號（46 項中 2 項）、隱私與安全（6 項中 0 項）與外觀（206 項中 92 項），並從 Dev 推進至 Beta。
- *Launcher* — 在計算機中加入選用的 FP8 精度支援與通用日曆日期運算。
