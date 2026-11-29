#import "/components.typ": *

#title[屏幕取色]

按下您的取色器快捷键，将放大镜移动到屏幕上的任意像素上方。

#table(
  columns: 2,
  table.header([按键], [操作]),
  [#kbd("Enter") 或 #kbd("Space")], [拾取放大镜中心的颜色。],
  [#kbd("F")], [切换到下一个颜色格式。],
  [#kbd("H")], [打开历史取色记录。],
)

= 颜色格式与辅助工具

- 支持九种颜色格式：HEX、RGB、HSL、HSV、OKLCH、Hypr、Float、CMYK 与 Lab。
- 支持对比度检查、生成明暗色阶调色板、切换大写字母输出以及在 HSL 空间中微调颜色。

取色后的动作（复制、打开详情页或两者兼有）、默认格式以及历史记录保留数量均可在 #link("/docs/screen-capture/settings")[设置] 中调整。
