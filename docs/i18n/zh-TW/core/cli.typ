#import "/components.typ": *

#title[CLI 參考]

`top.remya.Core1` 上的每個 D-Bus 方法都有對應的 `remya` 子指令。輸出格式為 UTF-8 JSON。

#table(
  columns: 2,
  table.header([指令], [用途]),
  [`remya get <key>`], [讀取 `theme`、`catalog`、`page:<id>`、`system`、`display`、`display-brightness`、`display-gamma`、`night-light`、`hostname`、`date-time`、`network`、`proxy`、`airplane`、`bluetooth`、`sound`、`power`、`battery-saver`、`battery-history:<json>`、`cameras`、`account-information`、`google-account`、`storage`、`printers`、`cleanup`、`startup`、`background`、`accent`、`fonts`、`system-information`、`updates`、`about` 或 `<app-id>.<key>`。],
  [`remya set <id> <value|->`], [驗證、原子化持久化並套用系統、共用或應用程式設定（`-` 表示從 stdin 讀取數值）。包含 `google-account.connect`、`google-account.avatar-sync`、`google-account.disconnect` 與 `google-account.cancel`。],
  [`remya google-calendar <json|->`], [為已連結帳號讀取 Google 日曆與展開後的週期性活動（`-` 表示從 stdin 讀取 JSON）。],
  [`remya google-tasks <json|->`], [執行綁定帳號的 Google Tasks 操作（`-` 表示從 stdin 讀取 JSON）。],
  [`remya replace <app>.<key> <json|-> <rev>`], [對應用程式偏好設定進行帶修訂版本檢查的寫入（`-` 表示從 stdin 讀取 JSON）。],
  [`remya manage <feature>`], [擷取系統功能目前的即時快照並開始納管該功能。],
  [`remya resolve <feature> <source>`], [使用 `system` 或 `settings` 解決衝突（對於待確認的 `display` 模式變更則使用 `keep` 或 `revert`）。],
  [`remya install-appimage <path>`], [安裝 AppImage 並在 Settings 中顯示安裝進度。],
  [`remya list` / `remya search <query>`], [列出或搜尋目錄控制項與已註冊的應用程式設定。],
  [`remya open [page]` / `remya open-app <id> [page]`], [開啟 Settings，或透過 `--settings [page]` 啟動指定應用程式的 `[Desktop Action settings]`。],
  [`remya watch [theme|all]`], [以 JSON 行串流輸出 `Changed` 訊號。],
  [`remya reload` / `remya restart` / `remya close` / `remya quit`], [重新整理即時觀測狀態、重新啟動系統、關閉 Settings GUI，或關閉 `remyad`。],
)

`manage` 與 `resolve` 的詳細含義請參閱 #link("/docs/core/settings-model")[設定模型]。
