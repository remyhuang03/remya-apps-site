#import "/components.typ": *

#title[後續規劃]

Wayland 工作階段鎖定、Linux-PAM 密碼解鎖、`hypridle` 整合以及 Arch Linux 候選套件配方皆已在巢狀 Hyprland 與一次性 Arch 虛擬機測試中通過驗證。在 Screen Locker 能夠用於日常使用並公開發布前，仍有下列門檻尚待完成：

+ *實體睡眠與恢復測試* — 在實體硬體上驗證 `s2idle`、ACPI S3、筆電上蓋開闔事件、多顯示器重新連線與 TTY 主控台恢復。
+ *硬體、GPU 與無障礙支援驗證* — 驗證跨 GPU 配置（例如在 Intel 合成器上執行 NVIDIA 用戶端）、實體鍵盤配置與螢幕報讀器相容性。
+ *指紋登入* — 選用的後續里程碑，需先完成經過稽核的裝置、原則與備援方案矩陣，才會在安全檢視中啟用。
+ *安全性簽核與公開發布* — 維護者安全性核准、公開原始碼儲存庫、AUR 套件、發布封存檔，以及 Hyprland 設定教學（透過 #kbd("Super") + #kbd("L") 執行 `loginctl lock-session`）。
