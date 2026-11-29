#import "/components.typ": *

#title[内部構造]

= 技術スタック

Flutter ベースの Remy'a アプリとは異なり、Screen Locker は GPU アクセラレーション対応の GPUI `0.2.2`（Wayland `ext-session-lock-v1` 向けにパッチを当てた vendored の `gpui` および `blade-graphics` を含む）と、動的な Material 3 カラースキーム、シェイプモーフィング、スプリングモーションを提供する `gpui-m3` `0.2.4` を基盤とした、スタンドアロンのネイティブ Rust 2024 バイナリです。

起動時、プレビューは 2 秒のタイムアウト付きで #link("/docs/core")[Remy'a Core] に問い合わせて共有 Material テーマを読み込み、Core が利用できない場合はダークのベースラインパレットにフォールバックします。

= プレビューフラグ

デフォルトビルドでは、サンプルフィクスチャで駆動されるプレビューウィンドウが開きます。

- レイアウトまたはパレットプリセットを指定する `--preview <name>`: `split`、`minimal`、`secondary`、`teal`、`dimmed`。`--preview` なしでは、デフォルトの中央レイアウトが開きます。
- 認証状態を指定する `--preview <name>`: `idle`、`typing`、`caps-lock`、`verifying`、`error`、`fingerprint`、`fingerprint-no-match`、`locked-out`、`power-off`、`success`、`unlocking`。
- その他のフラグ: `--privacy`、`--fullscreen`、`--fixed-mask`（3 つの固定パスワードシェイプ）、`--no-fingerprint`、`--reduced-motion`、`--seconds`、`--12-hour`、`--help`。
- #kbd("Ctrl") + #kbd("Q") でプレビューウィンドウを閉じます。

= セキュアセッションロック候補 (`--lock`)

`--features secure-lock` を付けてビルドすると、`gpui/session-lock` と `pam-development`（Linux-PAM `1.7.3`）が有効になり、`--lock` が追加されます:

- *Wayland セッションロック*: `ext-session-lock-v1` を取得し、出力ごとに不透明な `WindowKind::SessionLock` サーフェスを開き、分数スケーリングや出力のホットプラグ／削除を処理し、コンポジターの `finished` に応じてクリーンに終了します。
- *PAM とプロセス強化*: `remya-screen-locker` PAM サービス（`/usr/lib/pam.d/remya-screen-locker`、`/etc/pam.d/remya-screen-locker` で上書き可能、`auth substack login` および `PAM_DISALLOW_NULL_AUTHTOK` を使用）に対して認証を行い、1 回限りの認可済み解放グラントを発行してから `wl_display.sync` を行い、コアダンプを無効化（`PR_SET_DUMPABLE = 0`）し、root/setuid および `WAYLAND_DEBUG` を拒否し、ソケットごとの `XDG_RUNTIME_DIR` インスタンスガードを保持します。
- *Hypridle とプライベート外観設定*: `hypridle`（`inhibit_sleep = 3`）および `loginctl lock-session` と統合します。コンポジターのロック確認後、任意の `${XDG_CONFIG_HOME:-$HOME/.config}/remya-screen-locker/settings.json`（`version: 1`、`theme`: `system` | `dark` | `light`、`reduced_motion`）を読み込みます。

= 残りのリリースゲート

- *実機ハードウェアパイロット*: 承認済みハードウェア上での実機サスペンド／レジューム、リッドイベント、外部出力のホットプラグ復帰。
- *クロス GPU とアクセシビリティ*: クロス GPU Vulkan プレゼンテーション（Intel コンポジター上の NVIDIA クライアント）、物理キーボード配列、スクリーンリーダーの適格性確認。
- *指紋認証と公開パッケージング*: オプションの指紋認証マイルストーン、メンテナーのセキュリティ承認、公開ソース、AUR パッケージ、リリースアーカイブ。
