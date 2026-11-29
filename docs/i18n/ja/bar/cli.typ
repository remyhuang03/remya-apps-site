#import "/components.typ": *

#title[コマンドライン]

実行ファイルは `remya_bar` で、`~/.local/bin` にインストールされます。

= コマンドとフラグ

#table(
  columns: 2,
  table.header([コマンド], [動作]),
  [`remya_bar`], [接続されているすべてのモニターで Remy'a Bar を起動するか、すでに実行中のインスタンスをアクティブ化します。],
  [`remya_bar --settings [page]`], [スタンドアロン設定ウィンドウを開きます。任意で下記のページ ID を指定して直接そのページへ移動できます。],
)

= 設定ページ ID

#table(
  columns: 2,
  table.header([ページ ID], [ページ]),
  [`layout`], [Layout],
  [`osd`], [On-screen display（最小 `hyprsunset` ガンマ値を含む）],
  [`weather`], [Weather],
  [`calendar`], [Calendar],
  [`notifications`], [Notifications],
  [`ai-ring`], [AI quota rings],
  [`tasks`], [Tasks],
  [`material-theme`], [共有 Material テーマ（Core 経由で同期）],
  [`account`], [Google アカウントと共有プロフィール画像],
)

= D-Bus ショートカットシグナル

Bar はセッションバス上のオブジェクトパス `/top/remya/bar` で、`top.remya.bar.Shortcuts` インターフェースのシグナルを待ち受けます。各シグナルは引数として Hyprland インスタンスシグネチャ（`$HYPRLAND_INSTANCE_SIGNATURE`）を受け取ります:

#table(
  columns: 2,
  table.header([シグナル], [効果]),
  [`ToggleSidebar`], [クイック設定サイドバーを切り替え],
  [`VolumeUp` / `VolumeDown`], [音量を変更し OSD を表示],
  [`VolumeMute`], [ミュートを切り替え OSD を表示],
  [`BrightnessUp` / `BrightnessDown`], [輝度を変更し OSD を表示],
)

例:

#raw("gdbus emit --session --object-path /top/remya/bar --signal top.remya.bar.Shortcuts.ToggleSidebar \"$HYPRLAND_INSTANCE_SIGNATURE\"", block: true, lang: "fish")

すぐに使える Hyprland キーバインドについては #link("/docs/bar/install")[インストールと更新] を参照してください。
