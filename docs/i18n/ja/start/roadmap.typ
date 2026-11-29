#import "/components.typ": *

#title[ロードマップ]

各アプリの現在の状況と、次に取り組んでいる内容です。

= 現在のステータス

#table(
  columns: 4,
  table.header([アプリ], [ステージ], [最新リリース], [現在の注力領域]),
  [#link("/docs/core")[Core]], [#badge("beta", "Beta")], [`v0.3.0`], [残りのシステム設定統合と 1.0 に向けた API 安定化。],
  [#link("/docs/bar")[Bar]], [#badge("beta", "Beta")], [`v0.3.0`], [天気および Google カレンダー・ToDo リストリリース後の仕上げ、パフォーマンス改善、安定性向上。],
  [#link("/docs/screen-capture")[Screen Capture]], [#badge("beta", "Beta")], [`v0.4.0`], [録画および注釈エディターの仕上げとマルチディスプレイ周りの改善。],
  [#link("/docs/launcher")[Launcher]], [#badge("beta", "Beta")], [`v0.1.0`], [パフォーマンスの仕上げ、任意の FP8 精度、一般的なカレンダー計算。],
  [#link("/docs/settings")[Settings]], [#badge("dev", "Dev")], [`v0.1.0-dev.20261126.0`], [より多くのページを有効化（72 ページ中 51 ページ、764 コントロール中 454 個）し、Dev から Beta へ移行。],
  [#link("/docs/screen-locker")[Screen Locker]], [#badge("preview", "Preview")], [まだなし], [初回の公開リリースに向けた、オプトイン `--lock` 候補の実機パイロット、GPU、アクセシビリティ、セキュリティの検証。],
)

= 最近のリリース (2026-11-27)

- *Core `v0.3.0`* — 任意の Google アカウントサインイン（キーリング保存）、アバター同期、読み取り専用の Google カレンダーと Google ToDo リスト、安全な最低輝度を備えた出力ごとの減光、統一された MD3E 選択コントロール。
- *Bar `v0.3.0`* — 天気ピルと予報パネル、時計カード内の Google カレンダーと Google ToDo リスト、ドラッグ可能な音量・輝度 OSD スライダー、行ベースのレイアウト設定、再設計された通知、Launcher ショートカット。
- *Screen Capture `v0.4.0`* — オプションの常駐起動（`--background`）、より鮮明なマルチ出力プレビュー、専用のカラーピッカーモード、ディスプレイ内に制限された領域ドラッグ、選択時の Copy/Edit/Scan QR アクション。
- *Launcher `v0.1.0`* — 常駐起動、直接起動の Characters モード（`--characters`）、化学のモル質量・濃度計算を備えて Beta に昇格。

= 中長期的な計画

- *Screen Locker* — オプトインの `--lock`（`ext-session-lock-v1` + Linux-PAM）候補における実機パイロット、GPU、アクセシビリティ、セキュリティのゲートを完了し、最初の公開リリースを出すこと。
- *Settings* — プレビュー専用になっている残りのコントロール（特に現在 106 個中 1 個のアクセシビリティ、46 個中 2 個のアカウント、6 個中 0 個のプライバシーとセキュリティ、206 個中 92 個の外観）の有効化を進め、Dev から Beta へ昇格すること。
- *Launcher* — 電卓における任意の FP8 精度と一般的なカレンダー計算。
