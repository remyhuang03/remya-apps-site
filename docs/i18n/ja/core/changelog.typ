#import "/components.typ": *

#title[変更履歴]

= v0.3.0 #release-date("2026-11-27") #badge("beta", "Beta")

- 共有 Google アカウントサービス: Secret Service キーリング（`libsecret`）にトークンを保存する PKCE S256 + OpenID Connect デスクトップ OAuth フロー、任意のプロフィール画像同期、読み取り専用 Google カレンダーのスナップショット、および Google ToDo リストの読み書き。
- `hyprsunset` を介した出力ごとのディスプレイ減光分離、および生のバックライト値 `1` での表示が確認されたパネル向けのオプトイン環境変数 `REMYA_BACKLIGHT_RAW_ONE`。
- `remya_ui` における統一された MD3E 選択コントロール（`SettingsSegmentedButton` および `SettingChoice`）。
- NixOS 開発シェル（`shell.nix`、`nix/flutter-shell.nix`）とデバッグガイド。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.3.0")[リリースノート]

= v0.2.0 #release-date("2026-11-18") #badge("beta", "Beta")

- 任意の Remy'a アプリから編集できる、共有 Material テーマとプロフィール画像。
- タッチスクリーンがどのディスプレイに属するかの選択。
- 各ディスクボリュームが暗号化されているかの表示（読み取り専用）。
- 信頼性の向上: 認証情報待ちのタイムアウト設定と、アプリのライブ更新への自動再接続。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.2.0")[リリースノート]

= v0.1.0 #release-date("2026-11-14") #badge("beta", "Beta")

- Settings から分離された初のスタンドアロンベータ版: バックグラウンドサービス、`remya` コマンドラインツール、アプリ環境設定ストレージ、システム設定の慎重なハンドリング、および任意のシステムアップデーター。
- #link("https://github.com/remyhuang03/remya-core/releases/tag/v0.1.0")[リリースノート]
