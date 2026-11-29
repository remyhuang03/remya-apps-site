#import "/components.typ": *

#title[Remy'a Screen Locker]

Remy'a Screen Locker は、Hyprland 向けの Material Design 3 Expressive ロック画面です。高速な起動、Material テーマに連動する配色、滑らかで弾むようなモーションを目指して設計されています。

#warning[
  Screen Locker は *非公開の開発初期段階* です。デフォルトビルドはサンプルデータを使った *UI プレビュー* です。分離されたテスト用にオプトインの `secure-lock` 候補が存在しますが、*日常利用のロッカーをまだ置き換えないでください* — 実機でのサスペンド／レジュームのパイロット確認とセキュリティ承認がまだ残っており、公開パッケージやダウンロードもありません。
]

= プレビューで確認できる内容

デフォルトビルドでは、ロック画面の見た目と動作を確認できるインタラクティブなプレビューウィンドウが開きます:

- いくつかレイアウトとカラープリセット（中央配置のデフォルト、分割レイアウト、ミニマル、減光スタイルなど）。
- すべてのサインイン状態: 入力中、Caps Lock オン、検証中、パスワード誤り、指紋認証（不一致を含む）、ロックアウト、電源オフ、成功、ロック解除。
- 天気、メディア、カレンダーの詳細を隠すプライバシーモード。
- フルスクリーン、モーション低減、秒表示、12 時間制時計のオプション。

= オプトインのセッションロック候補

`secure-lock` フィーチャーを有効にしてビルドし、`--lock` 付きで起動すると、Screen Locker は分離環境向けの Wayland セッションロックをサポートします:

- *出力ごとのロックサーフェス* — Hyprland の全モニターに対して不透明な Material Design 3 Expressive サーフェスで Wayland `ext-session-lock-v1` を取得します。
- *Linux-PAM パスワード解除* — 専用の `remya-screen-locker` PAM サービスを通じてパスワードを検証し、コンポジターの確認応答を得た後にのみロックを解除します。
- *Hypridle と logind の統合* — アイドル時およびスリープ前ロックのために `loginctl lock-session` に応答します。
- *プライベートな外観設定* — カレンダー、ネットワーク、通知、メディア、ユーザー識別情報を非表示に保ったまま、ロック確認後に `remya-screen-locker/settings.json` から任意の `theme`（`system`、`dark`、または `light`）と `reduced_motion` 設定を読み込みます。

ロック画面は #link("/docs/core")[Remy'a Core] の共有 Material テーマを使用し、Core が起動していない場合は不透明なダークパレットにフォールバックします。

公開リリース前に残っているゲートについては #link("/docs/screen-locker/whats-next")[今後の予定] を参照してください。
