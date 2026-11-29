#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker 是專為 Hyprland 設計、採用 Material Design 3 Expressive 的鎖定畫面，著重於快速啟動、跟隨您 Material 主題的動態色彩，以及流暢彈性的動畫表現。

#warning[
  Screen Locker 目前處於 *早期私人開發* 階段。預設建置僅為帶有範例資料的 *UI 預覽*。雖然已提供可選用啟用的 `secure-lock` 候選版供隔離測試，但 *請勿將其替換為您日常使用的鎖定程式*——實體機器睡眠／喚醒測試與安全性審查簽核尚未完成，且目前沒有公開套件或下載檔案。
]

= 預覽視窗展示內容

預設建置會開啟一個互動式預覽視窗，展示鎖定畫面的視覺外觀與互動行為：

- 多種版面配置與色彩預設組，包含預設置中版面、分割版面、極簡版面與調暗樣式。
- 完整的登入狀態展示：輸入中、Caps Lock 開啟、驗證中、密碼錯誤、指紋辨識（含不相符狀態）、鎖定停用中、關機選項、驗證成功與解鎖動畫。
- 隱藏天氣、媒體與日曆詳細資訊的隱私模式。
- 全螢幕、減少動態效果、顯示秒數與 12 小時制時鐘選項。

= 選用的工作階段鎖定候選版

使用 `secure-lock` 功能編譯並加上 `--lock` 參數執行時，Screen Locker 支援隔離環境下的 Wayland 工作階段鎖定：

- *各輸出顯示器獨立鎖定表面* — 取得 Wayland `ext-session-lock-v1` 協議鎖定，並在每台 Hyprland 顯示器上顯示不透明的 Material Design 3 Expressive 鎖定表面。
- *Linux-PAM 密碼解鎖* — 透過專屬的 `remya-screen-locker` PAM 服務驗證您的密碼，並僅在合成器確認後才解除鎖定。
- *Hypridle 與 logind 整合* — 回應 `loginctl lock-session`，支援閒置自動鎖定與休眠前鎖定。
- *私密外觀設定* — 在鎖定確認後從 `remya-screen-locker/settings.json` 讀取選用的 `theme`（`system`、`dark` 或 `light`）與 `reduced_motion` 偏好設定，同時保持日曆、網路、通知、媒體與使用者身分資訊隱藏。

鎖定畫面會使用來自 #link("/docs/core")[Remy'a Core] 的共用 Material 主題；若 Core 未執行，則會退回至不透明的深色調色盤。

公開發布前仍待完成的驗證門檻請參閱 #link("/docs/screen-locker/whats-next")[後續規劃]。
