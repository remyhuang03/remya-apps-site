#import "/components.typ": *

#title[内部机制]

= 技术栈

与基于 Flutter 的其他 Remy'a 应用不同，Screen Locker 是一个独立的原生 Rust 2024 二进制程序，基于 GPU 加速的 GPUI `0.2.2`（附带针对 Wayland `ext-session-lock-v1` 的本地 vendored `gpui` 与 `blade-graphics` 补丁）和 `gpui-m3` `0.2.4` 构建，从而实现动态 Material 3 配色方案、形状变形与弹性动画。

启动时，预览窗口会以 2 秒超时向 #link("/docs/core")[Remy'a Core] 查询共享 Material 主题；若 Core 不可用，则回退至深色基准配色。

= 预览参数

默认构建会打开一个由示例数据驱动的预览窗口。

- `--preview <name>` 指定布局或调色板预设：`split`、`minimal`、`secondary`、`teal`、`dimmed`。不传 `--preview` 时打开默认的居中布局。
- `--preview <name>` 指定认证状态：`idle`、`typing`、`caps-lock`、`verifying`、`error`、`fingerprint`、`fingerprint-no-match`、`locked-out`、`power-off`、`success`、`unlocking`。
- 其他参数：`--privacy`、`--fullscreen`、`--fixed-mask`（固定显示三个密码图形）、`--no-fingerprint`、`--reduced-motion`、`--seconds`、`--12-hour`、`--help`。
- #kbd("Ctrl") + #kbd("Q") 关闭预览窗口。

= 安全会话锁屏候选版本（`--lock`）

使用 `--features secure-lock` 构建会启用 `gpui/session-lock` 与 `pam-development`（Linux-PAM `1.7.3`），并提供 `--lock` 参数：

- *Wayland 会话锁定*：获取 `ext-session-lock-v1`，为每个输出打开不透明的 `WindowKind::SessionLock` 表面，妥善处理分数缩放和显示器热插拔/移除，并在收到合成器 `finished` 事件时干净退出。
- *PAM 与进程加固*：通过 `remya-screen-locker` PAM 服务进行认证（`/usr/lib/pam.d/remya-screen-locker`，可在 `/etc/pam.d/remya-screen-locker` 覆盖，使用 `auth substack login` 与 `PAM_DISALLOW_NULL_AUTHTOK`），仅签发一次已授权的释放许可并随后执行 `wl_display.sync`，禁用核心转储（`PR_SET_DUMPABLE = 0`），拒绝以 root/setuid 或携带 `WAYLAND_DEBUG` 运行，并在 `XDG_RUNTIME_DIR` 中持有按套接字隔离的单实例锁。
- *Hypridle 与私有外观配置*：与 `hypridle`（`inhibit_sleep = 3`）和 `loginctl lock-session` 集成。在合成器确认锁定后，读取可选的 `${XDG_CONFIG_HOME:-$HOME/.config}/remya-screen-locker/settings.json`（`version: 1`，`theme`: `system` | `dark` | `light`，`reduced_motion`）。

= 剩余发布关卡

- *物理硬件试点*：在获批硬件上验证物理休眠/唤醒、合盖事件以及外接显示器热插拔恢复。
- *跨 GPU 与无障碍支持*：跨 GPU Vulkan 渲染输出（Intel 合成器下的 NVIDIA 客户端）、实体键盘布局以及屏幕阅读器验证。
- *指纹识别与公开打包*：可选的指纹识别里程碑、维护者安全性签署、公开源码仓库、AUR 软件包与发布归档包。
