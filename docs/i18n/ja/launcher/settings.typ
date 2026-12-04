#import "/components.typ": *

#title[設定]

*Settings → Remy'a apps* から Launcher の設定を開くか、次のコマンドを実行します:

#raw("remya_launcher --settings", block: true, lang: "fish")

= 起動

*On demand*（閉じると終了、デフォルト）または *Fast startup*（`top.remya.launcher.gui.service` 経由でバックグラウンドに常駐し即座に開く）から選択します。

= クリップボード

履歴のオン／オフ、ピン留めされていない項目の最大件数（1–5000）、保持日数（1–365）を設定します。

= 絵文字

#kbd("Ctrl") + #kbd("Enter") による直前のウィンドウへの貼り付けを有効にしたり、最近使った絵文字を管理したりします。

= ファイル

- *Search*: 検索対象のフォルダーと除外するフォルダー。
- *History*: ファイル履歴が検索に影響するか（デフォルトはオン）、Launcher が開いたものを記録するか、読み取る他のツール（デフォルトではファイルは `memy`、フォルダーは `zoxide`）。他のツールのデータは、書き込みモードを変えない限り読み取りのみです。Launcher 自身の履歴をどれだけ保持するかも設定でき、消去もできます。
- *Preview*: プレビュー用にファイルをどこまで読み込むか。
- *Actions*: エディター、ターミナル、ファイルマネージャー用の独自コマンド。

= その他のページ

- *Web*: 検索に含めるブラウザープロファイルとデフォルトの検索エンジン。
- *Apps* と *Hidden apps*: 検索に表示するアプリを管理します。
- *Theme*: #link("/docs/core")[Remy'a Core] を通じて他の Remy'a アプリと共有される Material テーマ。

`remya_launcher --settings <page>` を使うと、`startup`、`clipboard`、`emoji`、`files-search`、`files-history`、`files-preview`、`files-actions`、`web`、`apps`、`hidden-apps`、`material-theme` などの任意のページを直接開けます。
