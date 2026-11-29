#import "/components.typ": *

#title[コマンドライン]

実行ファイルは `remya_launcher` で、`~/.local/bin` にインストールされます。

#table(
  columns: 2,
  table.header([フラグ], [動作]),
  [`--toggle`], [Launcher を表示します。すでに開いている場合は非表示にします。],
  [`--clipboard`], [Clipboard スコープを直接開きます。],
  [`--characters`], [Chars（絵文字と記号）スコープを直接開きます。],
  [`--settings [page]`], [環境設定を開きます。任意でページを指定できます（#link("/docs/launcher/internals")[設定と内部構造] を参照）。],
  [`--background`], [*Fast startup* が有効な場合に `top.remya.launcher.gui.service` によって実行される、事前ウォームアップ済みの常駐プロセスを起動します。],
  [`--quit`], [既存の Launcher ウィンドウまたは常駐インスタンスを閉じます。],
  [`--preview=<name>`], [サンプルデータを使ってデザインプレビュー状態を開きます: `empty`、`results`、`calculator`、`files`、`web`、`actions`、`quick-pick`、`clipboard`、または `clipboard-text` / `code` / `image` / `link` / `color` / `files` / `hidden`。],
)
