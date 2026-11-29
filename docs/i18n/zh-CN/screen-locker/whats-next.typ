#import "/components.typ": *

#title[后续计划]

Wayland 会话锁定、Linux-PAM 密码解锁、`hypridle` 集成以及 Arch Linux 候选打包配方已在嵌套 Hyprland 与一次性 Arch 虚拟机测试中通过验证。在 Screen Locker 准备好投入日常使用并公开发布之前，仍需完成以下关卡：

+ *物理休眠与恢复试点* — 在实体硬件上验证 `s2idle`、ACPI S3、合盖事件、多显示器重连以及 TTY 控制台恢复。
+ *硬件、GPU 与无障碍覆盖* — 验证跨 GPU 组合（例如在 Intel 合成器下运行 NVIDIA 客户端）、实体键盘布局以及屏幕阅读器支持。
+ *指纹登录* — 作为后续可选里程碑，在安全锁屏视图中启用前需完成经过审计的硬件设备、策略及回退矩阵验证。
+ *安全性签署与公开发布* — 维护者安全性审批、公开仓库、AUR 软件包、发布归档包以及 Hyprland 集成配置（通过 #kbd("Super") + #kbd("L") 触发 `loginctl lock-session`）。
