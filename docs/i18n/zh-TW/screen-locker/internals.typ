#import "/components.typ": *

#title[內部架構]

= 技術架構

與採用 Flutter 開發的其他 Remy'a 應用程式不同，Screen Locker 是一個獨立的原生 Rust 2024 二進位執行檔，建構於 GPU 加速的 GPUI `0.2.2`（搭配針對 Wayland `ext-session-lock-v1` 修補的內嵌版 `gpui` 與 `blade-graphics`）以及 `gpui-m3` `0.2.4` 之上，提供動態 Material 3 色彩配置、形狀變形與彈簧動態效果。

啟動時，預覽程式會向 #link("/docs/core")[Remy'a Core] 發出最長逾時 2 秒的查詢以讀取共用 Material 主題；若 Core 無法使用，則退回至深色基準調色盤。

= 預覽旗標

預設建置會開啟由範例測試資料驅動的預覽視窗。

- `--preview <name>` 指定版面配置或調色盤預設組：`split`、`minimal`、`secondary`、`teal`、`dimmed`。未指定 `--preview` 時會開啟預設的置中版面。
- `--preview <name>` 指定驗證狀態：`idle`、`typing`、`caps-lock`、`verifying`、`error`、`fingerprint`、`fingerprint-no-match`、`locked-out`、`power-off`、`success`、`unlocking`。
- 其他旗標：`--privacy`、`--fullscreen`、`--fixed-mask`（三個固定密碼形狀）、`--no-fingerprint`、`--reduced-motion`、`--seconds`、`--12-hour`、`--help`。
- #kbd("Ctrl") + #kbd("Q") 可關閉預覽視窗。

= 安全工作階段鎖定候選版（`--lock`）

使用 `--features secure-lock` 編譯時會啟用 `gpui/session-lock` 與 `pam-development`（Linux-PAM `1.7.3`），並新增 `--lock` 旗標：

- *Wayland 工作階段鎖定*：取得 `ext-session-lock-v1`、為每個輸出顯示器開啟不透明的 `WindowKind::SessionLock` 表面、處理分數縮放與顯示器熱插拔／移除，並在合成器發出 `finished` 時乾淨結束。
- *PAM 與處理程序強化*：對 `remya-screen-locker` PAM 服務（`/usr/lib/pam.d/remya-screen-locker`，可於 `/etc/pam.d/remya-screen-locker` 覆寫，採用 `auth substack login` 與 `PAM_DISALLOW_NULL_AUTHTOK`）進行驗證，核發單次授權釋放許可後執行 `wl_display.sync`、停用核心傾印（`PR_SET_DUMPABLE = 0`）、拒絕 root/setuid 與 `WAYLAND_DEBUG` 執行，並持有依 socket 區分的 `XDG_RUNTIME_DIR` 執行個體鎖。
- *Hypridle 與私密外觀*：與 `hypridle`（`inhibit_sleep = 3`）及 `loginctl lock-session` 整合。合成器確認鎖定後，會讀取選用的 `${XDG_CONFIG_HOME:-$HOME/.config}/remya-screen-locker/settings.json`（`version: 1`、`theme`：`system` | `dark` | `light`、`reduced_motion`）。

= 剩餘發布門檻

- *實體硬體測試*：在核可的硬體上測試實體睡眠／喚醒、筆電上蓋事件與外接螢幕熱插拔恢復。
- *跨 GPU 與無障礙支援*：跨 GPU Vulkan 畫面呈現（Intel 合成器上的 NVIDIA 用戶端）、實體鍵盤配置與螢幕報讀器驗證。
- *指紋辨識與公開打包*：選用的指紋辨識里程碑、維護者安全性簽核、公開原始碼、AUR 套件與發布封存檔。
