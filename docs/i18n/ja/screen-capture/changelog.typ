#import "/components.typ": *

#title[変更履歴]

= v0.4.0 #release-date("2026-11-27") #badge("beta", "Beta")

- キャプチャオーバーレイを即座に開くため、`top.remya.screen_capture.gui.service`（`--background`）経由のオプションの高速起動（`resident-startup`、デフォルトで有効）を追加しました。
- 左ドラッグ選択で *Copy*（`Ctrl+C`）と *Edit*（`Enter`）の両方を選べるようになり、右ドラッグ選択と右クリックでは *Scan QR*（デコード済みテキストをコピーし、`http`/`https` リンクを開くボタンを提示）を含む選択ツールが開くようになりました。
- 鮮明なマルチ出力プレビュー、独立したカラーピッカーモード、開始ディスプレイに制限された領域ドラッグを追加しました。
- 領域モードでのルーペ横のポインターヒント、オーバーレイフォーカス時の即座の `Esc` 応答、エディター選択ハンドル上のリサイズカーソル、Hyprland の名前付きワークスペース対応、ドッキング中の録画ツールバー用ハンドルを追加しました。
- `remya_ui` の統一された MD3E 選択コントロールを使用するように設定を更新しました（Remy'a Core `v0.3.0` が必要）。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.4.0")[GitHub のリリースノート]

= v0.3.0 #release-date("2026-11-18") #badge("beta", "Beta")

- キャプチャ、エディター、設定ウィンドウが表示される前に共有 Material テーマが適用されるようになりました。
- より滑らかな画像編集に加え、動画エディターのタイムラインにコマ送りとトリムハンドルを追加しました。
- 録画ツールバーの音声スイッチを分かりやすくし、ツールバーのドラッグを滑らかにしました。
- ヘルパーが応答しなくなった際のキャプチャ復旧をより確実に行えるようにしました。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.3.0")[GitHub のリリースノート]

= v0.2.0 #release-date("2026-11-14") #badge("beta", "Beta")

- 新しい専用設定ウィンドウ（`remya_screen_capture --settings`）を追加し、録画およびカラーピッカーの環境設定を Remy'a Core で保持するようになりました。
- キャプチャオーバーレイの起動中に画面が静止するようになりました。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.2.0")[GitHub のリリースノート]

= v0.1.0 #release-date("2026-11-13") #badge("beta", "Beta")

- 初のベータ版: 領域・ウィンドウ・スクロールのスクリーンショット、注釈エディター、ライブ描画付き画面録画、動画トリマーと書き出し、カラーピッカーを搭載。
- #link("https://github.com/remyhuang03/remya-screen-capture/releases/tag/v0.1.0")[GitHub のリリースノート]
