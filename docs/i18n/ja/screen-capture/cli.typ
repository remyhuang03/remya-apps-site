#import "/components.typ": *

#title[コマンドライン]

実行ファイルは `remya_screen_capture` で、`~/.local/bin` にインストールされます。

#table(
  columns: 2,
  table.header([コマンド], [動作]),
  [`remya_screen_capture`], [スクリーンショットオーバーレイ（領域、ウィンドウ、全画面、スクロール）を開きます。],
  [`remya_screen_capture --record`], [録画領域の設定を開くか、実行中の録画セッションを切り替えます。],
  [`remya_screen_capture --color-picker` / `--mode color`], [カラーピッカーモードで直接起動します。],
  [`remya_screen_capture --settings [page]`], [設定を開きます。任意でページを指定できます: `recording`、`color-picker`、`startup`、`material-theme`。],
  [`remya_screen_capture --background`], [高速起動が有効な場合に `top.remya.screen_capture.gui.service` が使用する常駐ウォームプロセスを起動します。],
)
