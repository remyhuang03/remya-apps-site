#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker 是一款专为 Hyprland 打造的 Material Design 3 Expressive 风格锁屏应用，设计目标是极速启动、色彩随您的 Material 主题自适应变化，以及流畅灵动的弹性动效。

#warning[
  Screen Locker 目前处于 *早期内部开发阶段*。默认构建仅为一个使用示例数据的 *界面预览（UI preview）*。虽然存在用于隔离测试的可选 `secure-lock` 候选版本，但 *请勿将其用于替换您日常使用的锁屏程序* ——真机休眠/唤醒试点测试与安全性签署尚未完成，目前也暂无任何公开软件包或下载渠道。
]

= 预览展示内容

默认构建会打开一个交互式预览窗口，用于演示锁屏的视觉外观与交互状态：

- 多种布局与色彩预设，包括居中的默认布局、分栏布局、极简布局以及调暗风格。
- 完整的登录认证状态：正在输入、大写锁定开启、正在校验、密码错误、指纹识别（含不匹配）、已锁定、关机界面、认证成功与正在解锁。
- 可隐藏天气、媒体与日历详情的隐私模式。
- 全屏、减弱动态效果、显示秒数以及 12 小时制时钟选项。

= 可选会话锁屏候选版本

当使用 `secure-lock` 特性构建并以 `--lock` 参数调用时，Screen Locker 支持隔离的 Wayland 会话锁定：

- *每台显示器独立锁屏表面* — 通过 Wayland `ext-session-lock-v1` 在每台 Hyprland 显示器上获取不透明的 Material Design 3 Expressive 锁屏表面。
- *Linux-PAM 密码解锁* — 通过专用的 `remya-screen-locker` PAM 服务校验您的密码，并仅在合成器确认后才解除锁定。
- *Hypridle 与 logind 集成* — 响应 `loginctl lock-session`，实现空闲锁屏与休眠前锁屏。
- *私有外观设置* — 在锁定确认后从 `remya-screen-locker/settings.json` 读取可选的 `theme`（`system`、`dark` 或 `light`）与 `reduced_motion` 偏好，同时保持日历、网络、通知、媒体与用户身份信息隐藏。

锁屏界面会使用来自 #link("/docs/core")[Remy'a Core] 的共享 Material 主题；若 Core 未运行，则会回退至不透明的深色配色方案。

有关公开发布前剩余的关卡条件，请参阅 #link("/docs/screen-locker/whats-next")[后续计划]。
