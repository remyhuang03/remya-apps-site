#import "/components.typ": *

#title[設定]

您可以透過應用程式項目中的 *Settings* 動作開啟 Screen Capture 設定視窗，或執行以下指令：

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= 錄影

設定預設是否錄製系統音訊、麥克風與滑鼠游標。

= 取色器

- *取色後動作*：複製並開啟、僅複製或僅開啟。
- *色彩格式*：設定預設格式、可循環切換的格式清單，以及是否以大寫輸出。
- *歷史記錄*：要保留的已吸取色彩數量（0–128）。

= 啟動

選擇 *快速啟動*（預設）或 *隨需啟動*。快速啟動會在背景保持 Screen Capture 待命，使截圖與擷取覆蓋層能立即開啟。

= 主題

Material 主題會透過 #link("/docs/core")[Remy'a Core] 與您的其他 Remy'a 應用程式保持同步。
