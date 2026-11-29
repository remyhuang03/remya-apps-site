#import "/components.typ": *

#title[カラーピッカー]

カラーピッカーのショートカットを押し、拡大鏡を画面上の任意のピクセルへ移動します。

#table(
  columns: 2,
  table.header([キー], [操作]),
  [#kbd("Enter") または #kbd("Space")], [拡大鏡の下にある色を取得します。],
  [#kbd("F")], [次のカラー形式に切り替えます。],
  [#kbd("H")], [これまでに取得した色の履歴を開きます。],
)

= 形式とツール

- 9 種類の形式: HEX、RGB、HSL、HSV、OKLCH、Hypr、Float、CMYK、Lab。
- コントラスト比の確認、濃淡パレットの生成、大文字表記への切り替え、HSL での微調整に対応しています。

色を取得した後の動作（コピー、開く、または両方）、デフォルト形式、履歴に保持する色数は #link("/docs/screen-capture/settings")[設定] で設定します。
