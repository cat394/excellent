# 例

マクロ（`CreateBook`）でファイルを選ぶと、同じフォルダーにブックができます。

| フォルダー | 選ぶファイル | できるもの |
|---|---|---|
| `basics-1` | `今日の献立.xml` | 絵と時間の入った、1枚の献立。[基礎①](https://cat394.github.io/excellent/courses/basics-1/01-open)で作ります |
| `basics-2` | `今日の献立.xml` | 日にちと料理を作る順番も入った献立。料理を1行書くだけで、表と合計が増えます。[基礎②](https://cat394.github.io/excellent/courses/basics-2/01-open)で作ります |
| `basics-3` | `今日の献立.xml` | 献立と、買う物の2枚のシート。買った物に線を引けます。[基礎③](https://cat394.github.io/excellent/courses/basics-3/01-open)で作ります |
| `basics-4` | `春の献立.yaml` | 値を YAML に分けた献立。一週間の予定のシートもあります。[基礎④](https://cat394.github.io/excellent/courses/basics-4/01-open)で作ります |
| `applied-1` | `春の献立.yaml` | 料理の作り方のシートが5枚付いた、8枚のブック。[応用①](https://cat394.github.io/excellent/courses/applied-1/01-open)で作ります |
| `applied-2` | `春の献立.yaml` | タイトルをコンポーネントにした、8枚のブック。[応用②](https://cat394.github.io/excellent/courses/applied-2/01-open)で作ります |
| `applied-3` | `春の献立.yaml` | シートの形もコンポーネントにした、9枚のブック。[応用③](https://cat394.github.io/excellent/courses/applied-3/01-open)で作ります |
| `applied-4` | `春の献立.yaml` | YAML の書き間違いが分かるようにした、9枚のブック。[応用④](https://cat394.github.io/excellent/courses/applied-4/01-open)で作ります |
| `applied-5` | `献立/春の献立.yaml` | タイトルの印と料理の写真を入れた、10枚のブック。[応用⑤](https://cat394.github.io/excellent/courses/applied-5/01-open)で作ります |
| `applied-6` | `献立/春の献立.yaml` | 作り方のシートだけ色を変えて、担当を選べるようにした、10枚のブック。[応用⑥](https://cat394.github.io/excellent/courses/applied-6/01-open)で作ります |
| `household` | `4月の家計.yaml` | 分類ごとの合計と、3つのグラフの入った家計簿。[グラフ](https://cat394.github.io/excellent/courses/chart/01-open)で作ります |
| `trip` | `春の京都.yaml` | 3日間の予定が写真と一緒に並ぶ、旅のしおり。行き先から地図を開けます。[見せ方](https://cat394.github.io/excellent/courses/layout/01-open)で作ります |
| `basic` | `見積書.xml` | 表とロゴの画像がある、いちばん簡単な見積書 |
| `template` | `見積書_A社.yaml` / `見積書_B社.yaml` | 同じテンプレート（`見積書.xml`）に、会社ごとの値を埋め込んだ見積書。単価で「区分」の色が変わり、1行おきに背景色が付きます |
| `template` | `見積書_打ち間違い.yaml` | わざと間違えた値。ブックはでき、間違いが「ログ」シートに残ります |
| `component` | `report.yaml` | コンポーネント（`components/price-sheet.xml`）で作った「売上」と「経費」の2つのシート |
| `chart` | `第1四半期.yaml` / `上期.yaml` | 表とグラフの入った業績報告書。同じテンプレートで、月の数と経費の件数が変わります |
| `chart` | `店舗別売上_上期.yaml` | 月が横に並ぶ表と、折れ線・横棒のグラフの入った店舗別売上 |
| `gantt` | `予定表.yaml` | 1つの作業の一覧を、担当者別と工程別にまとめた2枚のガントチャート。作業が重なる日が赤くなります |
| `callout` | `見積書.yaml` | 確認のコメントを、吹き出しで付けた見積書。吹き出しの見た目は、コンポーネント（`components/fix-comment.xml`）で決めます |

## `trip` の写真

`trip/images` の写真は、撮った人が[CC0](https://creativecommons.org/publicdomain/zero/1.0/deed.ja)（著作権を放棄し、だれでも自由に使える）で公開しているものです。切り抜いて縮めてあります。

| ファイル | 写真 | 撮った人 |
|---|---|---|
| `fuji.jpg` | [車窓から見た富士山](https://www.flickr.com/photos/jessedyck/48972196577) | jessedyck |
| `kamogawa.jpg` | [鴨川](https://www.flickr.com/photos/sayotsu/33157707630) | sayo ts |
| `kiyomizu.jpg` | [清水寺](https://www.flickr.com/photos/clvs7/50504726457) | clvs7 |
| `togetsukyo.jpg` | [渡月橋](https://www.flickr.com/photos/lumoplankter/53400676418) | lumoplank |
| `tenryuji.jpg` | [天龍寺](https://www.flickr.com/photos/lumoplankter/53399557512) | lumoplank |
| `toji.jpg` | [東寺と新幹線](https://www.flickr.com/photos/jessedyck/48972187706) | jessedyck |
