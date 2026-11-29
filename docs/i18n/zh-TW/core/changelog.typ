#import "/components.typ": *

#title[更新日誌]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 共用 Google 帳號服務：採用 PKCE S256 + OpenID Connect 桌面 OAuth 流程，權杖儲存於 Secret Service 金鑰圈（`libsecret`），支援選用的個人頭像同步、唯讀 Google 日曆快照以及 Google Tasks 讀寫功能。
- 透過 `hyprsunset` 實作依輸出螢幕隔離的顯示器調暗功能，並為已驗證在原始背光值 `1` 時仍清晰可見的面板新增選用環境變數 `REMYA_BACKLIGHT_RAW_ONE`。
- 在 `remya_ui` 中提供統一的 MD3E 選擇控制項（`SettingsSegmentedButton` 與 `SettingChoice`）。
- 新增 NixOS 開發環境 shell（`shell.nix`、`nix/flutter-shell.nix`）與除錯指南。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[版本說明]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共用 Material 主題與個人頭像，可在任一款 Remy'a 應用程式中編輯並同步。
- 支援指定觸控螢幕所屬的顯示器。
- 顯示各磁碟區是否已加密（唯讀）。
- 提升穩定性：為等待憑證輸入加上逾時限制，且各應用程式在服務重連後會自動恢復即時更新訂閱。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[版本說明]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 從 Settings 獨立拆分出來的首個 Beta 版本：包含背景服務、`remya` 命令列工具、應用程式偏好設定儲存機制、謹慎的系統設定管理，以及選用的系統更新輔助程式。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[版本說明]
