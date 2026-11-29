#import "/components.typ": *

#title[更新日志]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 共享 Google 账号服务：基于 PKCE S256 + OpenID Connect 的桌面端 OAuth 流程，令牌存储在 Secret Service 密钥环（`libsecret`）中；支持可选头像同步、只读 Google 日历快照以及 Google Tasks 读写操作。
- 通过 `hyprsunset` 实现按显示器隔离的软件调暗，并为在原始背光 `1` 下已验证可见的面板提供可选的 `REMYA_BACKLIGHT_RAW_ONE` 环境变量。
- 在 `remya_ui` 中提供统一的 MD3E 选项控件（`SettingsSegmentedButton` 与 `SettingChoice`）。
- 新增 NixOS 开发 shell（`shell.nix`、`nix/flutter-shell.nix`）及调试指南。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[发布说明]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 共享 Material 主题与个人头像，可在任意 Remy'a 应用中编辑。
- 支持选择触摸屏所对应的显示器。
- 显示各磁盘卷是否已加密（只读）。
- 提高可靠性：为等待凭据增加超时限制，且应用会自动重新连接到实时更新流。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[发布说明]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 从 Settings 拆分后的首个独立 Beta 版本：包含后台守护服务、`remya` 命令行工具、应用偏好设置存储、稳妥的系统设置托管机制以及可选的系统更新器。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[发布说明]
