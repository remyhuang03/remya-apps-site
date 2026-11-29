#import "/components.typ": *

#title[设置]

通过应用启动器中该应用条目的 *Settings* 操作打开 Screen Capture 设置，或直接运行：

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= 录制

设置默认是否录制系统音频、麦克风和鼠标光标。

= 取色器

- *取色后操作*：复制并打开、仅复制或仅打开。
- *格式*：默认格式、可循环切换的格式列表以及是否输出大写字符。
- *历史记录*：最多保留多少条取色记录（0–128）。

= 启动方式

可在 *快速启动（Fast startup）*（默认）与 *按需启动（On demand）* 之间切换。快速启动会让 Screen Capture 在后台保持就绪状态，使截图/取色遮罩能够瞬间打开。

= 主题

Material 主题通过 #link("/docs/core")[Remy'a Core] 与您的其他 Remy'a 应用共享同步。
