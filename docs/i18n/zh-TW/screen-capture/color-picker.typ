#import "/components.typ": *

#title[螢幕取色]

按下您的取色器快捷鍵，將放大鏡移動到螢幕上的任何像素上方。

#table(
  columns: 2,
  table.header([按鍵], [動作]),
  [#kbd("Enter") 或 #kbd("Space")], [吸取放大鏡中心點的顏色。],
  [#kbd("F")], [切換至下一個色彩格式。],
  [#kbd("H")], [開啟已吸取過的顏色歷史記錄。],
)

= 格式與工具

- 支援九種色彩格式：HEX、RGB、HSL、HSV、OKLCH、Hypr、Float、CMYK 與 Lab。
- 可檢查對比度、產生同色系明暗調色盤、切換大寫格式輸出，並在 HSL 中微調色彩。

取色後的動作（複製、開啟編輯視窗或兩者皆執行）、預設色彩格式以及歷史記錄保留數量，皆可在 #link("/docs/screen-capture/settings")[設定] 中調整。
