#import "/components.typ": *

#title[更新日誌]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 透過 `top.remya.screen_capture.gui.service`（`--background`）提供選用的快速啟動模式（`resident-startup`，預設啟用），讓擷取覆蓋層立即彈出。
- 左鍵拖曳選取現在同時提供 *複製*（`Ctrl+C`）與 *編輯*（`Enter`）；右鍵拖曳選取與右鍵點擊則會開啟選取工具，支援 *掃描 QR 碼*（複製解碼文字並提供開啟 `http`/`https` 連結選項）。
- 更清晰的多螢幕輸出預覽、獨立的取色器模式，以及限制在起始顯示器內的區域拖曳操作。
- 區域選取模式下放大鏡旁顯示操作提示、覆蓋層取得焦點時立即回應 `Esc` 關閉、編輯器選取控點支援調整大小游標樣式、支援 Hyprland 具名工作區，並為停靠的錄影工具列新增手把。
- 設定介面改採來自 `remya_ui` 的統一 MD3E 選擇控制項（需要 Remy'a Core `v0.3.0`）。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.4.0")[GitHub 版本說明]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共用 Material 主題現在會在擷取、編輯器與設定視窗出現前套用完成。
- 更流暢的影像編輯操作，並在影片編輯器時間軸新增逐格步進與剪輯控點。
- 錄影工具列提供更清楚的音訊切換開關，工具列拖曳也更順暢。
- 輔助程式無回應時能更可靠地恢復。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[GitHub 版本說明]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 新增獨立設定視窗（`remya_screen_capture --settings`）；錄影與取色器偏好設定改由 Remy'a Core 管理。
- 擷取覆蓋層啟動時會立即凍結螢幕畫面。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[GitHub 版本說明]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- 首個 Beta 版本：支援區域、視窗與捲動截圖、標註編輯器、附帶即時繪圖的螢幕錄影、影片剪輯與匯出，以及取色器。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[GitHub 版本說明]
