#import "/components.typ": *

#title[更新日志]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 通过 `top.remya.screen_capture.gui.service`（`--background`）提供可选的快速启动模式（`resident-startup`，默认开启），让截图遮罩层得以瞬间打开。
- 左键拖拽选区现同时提供 *复制*（`Ctrl+C`）与 *编辑*（`Enter`）；右键拖拽选区与右键点击会打开包含 *扫描二维码*（复制解码文本并支持一键打开 `http`/`https` 链接）的选区工具。
- 更清晰的多显示器预览、独立的取色器模式，以及将区域拖拽限制在起始显示器范围内。
- 区域模式下放大镜旁显示指针操作提示、遮罩层获得焦点时立即响应 `Esc`、编辑器选区手柄显示缩放光标、支持 Hyprland 命名工作区，以及为停靠的录屏工具栏添加拖出手柄。
- 设置界面更新为使用来自 `remya_ui` 的统一 MD3E 选项控件（需要 Remy'a Core `v0.3.0`）。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.4.0")[GitHub 发布说明]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共享 Material 主题现会在截图、编辑器和设置窗口显示前预先生效。
- 更流畅的图像编辑体验，并在视频编辑器时间轴中新增逐帧步进与裁剪手柄。
- 录屏工具栏中的音频开关更清晰直观，工具栏拖拽也更加跟手流畅。
- 当辅助进程停止响应时，截图流程能够更可靠地恢复。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[GitHub 发布说明]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 新增独立的设置窗口（`remya_screen_capture --settings`）；录屏与取色器偏好设置现由 Remy'a Core 托管保存。
- 打开截图遮罩时立即冻结屏幕画面。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[GitHub 发布说明]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- 首个 Beta 版本：区域、窗口与滚动长截图、标注编辑器、带实时涂鸦的屏幕录制、视频裁剪与导出，以及取色器。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[GitHub 发布说明]
