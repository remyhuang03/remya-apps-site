#import "/components.typ": *

#title[設定]

Screen Capture のアプリエントリにある *Settings* アクションから設定を開くか、次のコマンドを実行します:

#raw("remya_screen_capture --settings", block: true, lang: "fish")

= 録画

システム音声、マイク、マウスカーソルをデフォルトで録画するかどうかを設定します。

= カラーピッカー

- *取得後の動作*: コピーして開く、コピーのみ、または開くのみ。
- *形式*: デフォルトの形式、循環切り替えに含める形式、および大文字出力。
- *履歴*: 取得した色を何件保持するか（0–128）。

= 起動

*Fast startup*（デフォルト）と *On demand* から選択します。Fast startup では Screen Capture がバックグラウンドで待機するため、キャプチャオーバーレイが即座に開きます。

= テーマ

Material テーマは #link("/docs/core")[Remy'a Core] を通じて他の Remy'a アプリと共有されます。
