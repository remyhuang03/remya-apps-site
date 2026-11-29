#import "/components.typ": *

#title[設定と内部構造]

= 設定ページ

`remya_launcher --settings <page>` 用に登録されているページ（*Settings → Remy'a apps* 配下にも表示されます）:

#table(
  columns: 2,
  table.header([ページ ID], [オプション]),
  [`startup`], [起動モード: *On demand*（閉じると終了）または *Fast startup*（バックグラウンドにウィンドウを常駐）。],
  [`clipboard`], [履歴の有効化、ピン留めなしの最大件数（1–5000）、保持日数（1–365）。],
  [`emoji`], [直前の Hyprland ウィンドウへの `Ctrl+Enter` 貼り付け、最近使った絵文字一覧。],
  [`files-search`], [検索ルートと除外設定。],
  [`files-history`], [外部履歴プロバイダー（ローカル、XBEL、`zoxide`、`memy`）。],
  [`files-preview`], [プレビュー読み込みバイト数の上限。],
  [`files-actions`], [カスタムのエディター、ターミナル、ファイルマネージャーコマンド。],
  [`web`], [有効なブラウザープロファイルとデフォルトの検索エンジン。],
  [`apps`, `hidden-apps`], [アプリ一覧と非表示アプリ。],
  [`material-theme`], [Core 経由で同期される共有 Material テーマ。],
)

= systemd ユーザーサービス

#table(
  columns: 2,
  table.header([ユニット], [役割]),
  [`top.remya.launcher.apps.service`], [バックグラウンドのインストール済みアプリインデックス。],
  [`top.remya.launcher.clipboard.service`], [Wayland クリップボード監視（`remya-launcher-clipboard`）。],
  [`top.remya.launcher.gui.service`], [即座にトグル表示するための事前ウォームアップ済み常駐 GUI（`--background`）。`resident-startup` 設定で制御されます。],
)

= クリップボードデーモン

- *ストレージ*: `$XDG_STATE_HOME/remya/launcher/clipboard.sqlite3` の SQLite。
- *制限*: デフォルトでピン留めなし 500 件、30 日間（ピン留めは対象外）、最大 64 MiB の選択データ、最大 24 MP のデコード画像（PNG、JPEG、WebP、GIF、BMP）、20 MB 超の画像はサムネイルを保持。
- *機密エントリ*: メモリ内で最大 45 秒間マスクされ、ディスクには一切書き込まれません。
- *ポリシー同期*: D-Bus（`top.remya.Core1`）経由で Core から設定を読み取ります。Core が利用できないか無効な設定を返した場合、キャプチャと削除は一時停止します。
- *既知の制限*: `wlr-data-control` はコピー元のアプリケーションを通知しないため、アプリ別のラベル付けや除外リストを確実に実装することはできません。

= 検索バックエンド

- *Files*: 内容検索には `ripgrep` を使用し、*Copy file* アクションには `wl-clipboard` の `wl-copy` を使用します。
- *Web*: Firefox および Chromium の履歴とブックマークのローカルインデックス（永続的なファビコン付き）。オプトインされたプロファイルに対してのみ構築されます。
- *Calculator*: 化学のモル質量および濃度換算を備えた `fend-core`。為替レートは ECB から取得（オプトイン）。
- *Characters*: 7 言語対応のオフライン Emoji 18.0 データと記号カタログ。

= 依存関係

- *必須*: Remy'a Core `v0.3.0`、`gtk-layer-shell`、`inter-font`。
- *任意*: `ripgrep`、`wl-clipboard`。

= 技術スタック

Flutter 3.50.0 · Rust 2024 · SQLite · gtk-layer-shell。PolyForm Noncommercial 1.0.0 ライセンス。

ソース: #link("https://github.com/remyhuang03/remya-launcher")[remyhuang03/remya-launcher]。
