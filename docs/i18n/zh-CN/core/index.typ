#import "/components.typ": *

#title[Remy'a Core]

Remy'a Core 是每款 Remy'a 应用所需的共享后台服务。只需安装一次，平时无需操心——它没有需要手动打开的窗口。它会随桌面会话自动启动，并在 #link("/docs/bar")[Bar]、#link("/docs/screen-capture")[Screen Capture]、#link("/docs/launcher")[Launcher] 与 #link("/docs/settings")[Settings] 之间保持主题、个人头像和设置的同步。

#warning[
  Core 目前处于 *Beta* 阶段。请始终先安装或更新 Core，再安装或更新其他 Remy'a 应用。
]

= 为什么需要 Core

每款 Remy'a 应用都直接与 Core 通信，而不是互相依赖。这意味着您可以只安装自己需要的应用：没有 Settings 时 Bar 依然能正常工作，没有 Bar 时 Screen Capture 也能独立运行，同时它们又能共享同一套主题和偏好设置。

= Core 为您提供的能力

- *全域统一主题*：在任意一个应用中更改 Material 主题或您的个人头像，所有 Remy'a 应用都会同步跟随。
- *共享字体与时间格式*：显示字体、等宽字体与表情字体，以及 12 小时或 24 小时时间、短日期和一周的第一天，会应用到每一款 Remy'a 应用，并保持其他程序不变。
- *共享字体与时间格式*：显示字体、等宽字体与表情字体，以及 12 小时或 24 小时时间、短日期和一周的第一天。这些设置应用于 Remy'a 应用，不会改变其他程序。
- *共享 Google 账号（可选）*：连接一次即可在各个 Remy'a 应用间共享登录状态、头像同步、只读日历快照与 Tasks 数据，令牌会安全保存在系统密钥环中。
- *不主动打扰桌面配置*：在您通过 Remy'a 应用实际操作某项桌面设置之前（例如在 Settings 中打开对应页面），Core 不会触碰它。如果之后您保存的设置与当前桌面状态出现冲突，它会询问您要保留哪一方，而不会擅自覆盖。
- *安全的系统更新（可选）*：可选的系统更新器允许 Remy'a 应用在经您输入密码确认后执行完整系统更新，且仅能执行该更新操作，不会执行其他任何命令。

= 下一步

请先 #link("/docs/core/install")[安装 Core]，然后前往 #link("/docs/start")[快速开始页面] 安装您需要的应用。
