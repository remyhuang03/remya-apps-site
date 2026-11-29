#import "/components.typ": *

#title[路线图]

各款应用当前的开发状态以及接下来的重点工作。

= 状态概览

#table(
  columns: 4,
  table.header([应用], [阶段], [最新版本], [当前重点]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.3.0`], [完善剩余系统设置集成，推进 1.0 版本的 API 稳定性。],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.3.0`], [继天气与 Google 日历/Tasks 发布后，持续打磨细节、性能与稳定性。],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.4.0`], [打磨录屏与标注编辑器体验，优化多显示器支持。],
  [#link("/docs/launcher")[Launcher]], [#badge("beta", "Beta")], [`v0.1.0`], [性能优化、可选的 FP8 精度以及通用日历算术运算。],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261126.0`], [启用更多设置页面（目前已启用 72 个页面中的 51 个页面、764 个控件中的 454 个），并准备从 Dev 过渡到 Beta。],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Preview")], [暂无], [对可选启用的 `--lock` 候选版本完成真机试点、GPU、无障碍与安全性验证，随后推出首个公开发布版本。],
)

= 近期已发布（2026-11-27）

- *Core `v0.3.0`* — 可选 Google 账号登录（由系统密钥环存储凭据）、头像同步、只读 Google 日历与 Google Tasks、带安全最低亮度下限的按显示器独立调暗，以及统一的 MD3E 选项控件。
- *Bar `v0.3.0`* — 天气胶囊与天气预报面板、时钟卡片中的 Google 日历与 Google Tasks、可拖拽音量/亮度 OSD 滑块、行式布局设置、重新设计的通知以及 Launcher 快捷入口。
- *Screen Capture `v0.4.0`* — 可选常驻后台启动（`--background`）、更清晰的多显示器预览、独立取色器模式、限制在当前显示器范围内的区域拖拽，以及选区后的复制/编辑/扫描二维码操作。
- *Launcher `v0.1.0`* — 正式进入 Beta 阶段，新增常驻后台启动、直达字符模式（`--characters`）以及化学摩尔质量与浓度计算。

= 长期规划

- *Screen Locker* — 为可选启用的 `--lock`（`ext-session-lock-v1` + Linux-PAM）候选功能完成真机试点、GPU、无障碍与安全关卡测试，随后发布首个公开版本。
- *Settings* — 持续启用剩余的仅预览控件，特别是辅助功能（当前可用 1/106）、账号（2/46）、隐私与安全（0/6）以及外观（92/206），逐步从 Dev 过渡到 Beta。
- *Launcher* — 在计算器中加入可选的 FP8 精度以及通用日历算术运算。
