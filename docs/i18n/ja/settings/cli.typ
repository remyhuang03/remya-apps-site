#import "/components.typ": *

#title[コマンドライン]

実行ファイルは `remya_settings` で、`~/.local/bin` にインストールされます。

= コマンドとフラグ

#table(
  columns: 2,
  table.header([コマンド], [動作]),
  [`remya_settings`], [Remy'a Settings ウィンドウを開きます。],
  [`remya_settings --gui [page]`], [指定したページ ID で Settings を直接開きます（`remyad` が GUI を起動するときに使用します）。],
  [`gtk-launch top.remya.settings`], [XDG デスクトップエントリ経由で Settings を起動します。],
)

= Remy'a Core 経由での Settings 操作

Settings は #link("/docs/core")[Remy'a Core] 上の使い捨て可能なフロントエンドです。`remya` CLI からもウィンドウを開閉できます:

#table(
  columns: 2,
  table.header([コマンド], [動作]),
  [`remya open [page]`], [Remy'a Settings を開きます。任意で特定のページを指定できます。],
  [`remya close`], [`remyad` を停止させずに Settings ウィンドウを閉じます。],
)

コマンドラインから設定を直接読み書きする方法については #link("/docs/core/cli")[Remy'a Core CLI リファレンス] を参照してください。
