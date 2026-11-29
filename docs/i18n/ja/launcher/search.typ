#import "/components.typ": *

#title[検索と起動]

Launcher は複数の *スコープ* に分かれています。#kbd("Ctrl") + 数字キーで切り替えるか、プレフィックス文字を先頭に入力することで、ホームポジションから手を離さずに切り替えられます。

#table(
  columns: 3,
  table.header([スコープ], [ショートカット], [プレフィックス]),
  [All（デフォルト）], [#kbd("Ctrl") + #kbd("1")], [—],
  [Apps], [#kbd("Ctrl") + #kbd("2")], [—],
  [Files], [#kbd("Ctrl") + #kbd("3")], [`/` または `~`],
  [Web], [#kbd("Ctrl") + #kbd("4")], [`?`],
  [#link("/docs/launcher/calculator")[電卓]], [#kbd("Ctrl") + #kbd("5")], [`=`],
  [#link("/docs/launcher/clipboard")[クリップボード]], [#kbd("Ctrl") + #kbd("6")], [`;`],
  [Windows], [#kbd("Ctrl") + #kbd("7")], [`#`],
  [#link("/docs/launcher/emoji")[文字（絵文字と記号）]], [#kbd("Ctrl") + #kbd("8")], [`:`],
)

= All と Apps

デフォルトの *All* スコープはインストール済みアプリを検索し、さらに簡単な計算結果、一致するファイル（最大 3 件）、ウェブ結果（最大 3 件）を表示し、直接入力した URL も開けます。*Apps* はインストール済みアプリケーションに特化しており、一致するアプリがない場合はローカルのパッケージメタデータからインストール可能なパッケージを提案します。

- #kbd("Enter") でアプリを起動します。
- #kbd("Ctrl") + #kbd("Right") でそのアプリの開いているウィンドウと追加アクションを表示します。

= Files

- ファイル名で検索し、#kbd("Right") を押してパスを補完します。
- #kbd("Ctrl") + #kbd("G") でファイルの内容を検索します。
- `ext:md` や `in:~/Documents` のようなフィルターで結果を絞り込みます。
- 選択したファイルのライブプレビューを表示し、#kbd("Ctrl") + #kbd("K") でアクションを開きます。
- 必要に応じて Launcher 自身の履歴、デスクトップの最近使ったファイル一覧、`zoxide`、または `memy` から最近使ったファイルを含められます。

= Web

- Firefox や Chromium のブックマークと履歴を検索できます（ファビコンはセッションをまたいで保持されます）。この機能は #link("/docs/launcher/settings")[設定] で対象ブラウザープロファイルを選択するまでオフになっています。
- #kbd("Alt") + #kbd("1")–#kbd("6") でよく使うサイトを開きます。
- GitHub なら `gh `、ArchWiki なら `aw `、YouTube なら `yt ` のように検索エンジンのキーワードの後にスペースを入力します。検索エンジンを選択した状態で #kbd("Tab") を押すとエンジンを巡回し、クエリが空のときに #kbd("Backspace") を押すとトークンを削除します。
- #kbd("Right") で URL 補完を確定し、#kbd("Enter") で入力した URL または選択行を開き、#kbd("Ctrl") + #kbd("Enter") で代わりにウェブ検索を実行します。
- #kbd("Ctrl") + #kbd("K") でアクションを開きます: プライベートウィンドウで開く、URL または Markdown リンクをコピー、ピン留め、非表示。

= Windows

開いている Hyprland のウィンドウをタイトルまたはアプリ名で絞り込みます。

- #kbd("Enter") でウィンドウにフォーカスします。
- #kbd("Ctrl") + #kbd("Enter") で現在のワークスペースへ移動します。
