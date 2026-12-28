# セルと表

ブックは、XML のタグで書きます。`<book>` の中にシートを、シートの中にセルや表を書きます。

次のコードを `見積書.xml` という名前で、新しいフォルダーに保存します（[保存のしかた](/guide/beginner/02-title#step1)）。「ブックを作る」で選ぶと、「見積書」シートのあるブックができます。

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="14"/>
      <row address="1" height="24"/>
      <freeze address="A2"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
  </sheet>
</book>
```

## シート {#sheet}

`<sheet>` が、1枚のシートです。`name` に、シートの名前を書きます。`name` は省略できません。

シートの中の `<head>` には、シート全体の設定を書きます。

| タグ | 決めること | 書き方 |
|---|---|---|
| `<column>` | 列の幅（文字数） | `<column address="A" width="14"/>` |
| `<row>` | 行の高さ（ポイント） | `<row address="1" height="24"/>` |
| `<freeze>` | ウィンドウ枠の固定。`address` のセルより上と左が動かなくなります | `<freeze address="A2"/>` |
| `<print>` | 印刷の設定 | [印刷の設定](/xml/print) |

幅と高さは、Excel の「列の幅」「行の高さ」に出る数です。0にすると、その列や行は隠れます。

シート見出しの色は、`<sheet class="tab-[#C00000]">` のように付けます。`<sheet>` の `class` に書けるのは、この色だけです。

## セル {#cell}

1つのセルは、`<cell>` で書きます。場所は `address` で決めます。

```xml
<cell address="A1">御見積書</cell>
```

セルの中で改行するときは、`<br/>` と書きます。文字の一部だけ見た目を変えるときは、[`<span>`](/xml/class#span) で囲みます。

## 表 {#table}

表は、HTML と同じ形で書きます。`address` には、左上のセルを書きます。

```xml
<table address="A3" class="border">
  <tr><th>品名</th><th>金額</th></tr>
  <tr><td>部品A</td><td>1200</td></tr>
</table>
```

`<tr>` が1行、`<th>` が見出しのセル、`<td>` がふつうのセルです。`<tr>` は、`<table>` のすぐ下に書きます。

## セルを結合する {#merge}

HTML と同じように、横に広げるときは `colspan`、縦に広げるときは `rowspan` を書きます。

```xml
<cell address="A1" colspan="2">御見積書</cell>
```

表の中では、広がった分だけ、後ろのセルがずれます。

結合せずに、範囲へ線だけを引くときは、空のセルの表を使います（`<tr><td/><td/></tr>`）。

## 値の種類（type） {#type}

`type` を書かないと、Excel に手で入力したときと同じになります。言葉は文字、数字だけなら数値です。思ったとおりにならないときに、`type` を書きます。

| `type` | セルに入るもの | 例 |
|---|---|---|
| `text` | 文字 | `<td type="text">0012</td>` |
| `number` | 数値 | `<td type="number">1200</td>` |
| `date` | 日付 | `<td type="date">2027-01-31</td>` |
| `formula` | [Excel の式](/xml/formula) | `<td type="formula">=SUM(B4:B5)</td>` |
| `formula-r1c1` | Excel の式。番地を「何行・何列離れているか」で書きます（[書き方](/xml/formula#r1c1)） | `<td type="formula-r1c1">=RC[-2]*RC[-1]</td>` |

- `text` は、`0012` の先頭の0や、`1-2` のような番号を残したいときに使います。
- `number` と `date` は、数値や日付として読めないときに、ログで知らせます。
- 式の関数は、英語の名前で書きます。
- `type` を書かないと、`=` で始まるものも文字になります。式には、必ず `type` を書きます。

## 値の見せ方（format） {#format}

`format` は、値を変えずに、見せ方だけを変えます。Excel の「セルの書式設定 → 表示形式 → ユーザー定義」と同じ書き方です。

| `format` | 値 | 表示 |
|---|---|---|
| `format="#,##0"` | `1200` | 1,200 |
| `format="0.0%"` | `0.125` | 12.5% |
| `format="yyyy年m月d日"` | `2027-01-31` | 2027年1月31日 |
| `format='#,##0"円"'` | `1200` | 1,200円 |

最後の例のように `"` を含むときは、全体を `'` で囲みます。

## リンクを付ける（link） {#link}

`link` を書くと、セル全体がリンクになります。

| 行き先 | 書き方 |
|---|---|
| Web のページ | `link="https://example.com"` |
| メール | `link="mailto:info@example.com"` |
| ブックの中の場所 | `link="#'シート名'!A1"` |

空の `link=""` なら、リンクは付きません。

## 表の下に置く（address="A+2"） {#below}

表の行数が変わると、その下の行の番号も変わります。行の番号の代わりに `+` と数を書くと、いつも表の下に付いていきます。

```xml
<!-- 表の下.xml -->
<book>
  <sheet name="表の下">
    <table address="A3" class="border">
      <tr><td>部品A</td><td type="number">1200</td></tr>
      <tr><td>部品B</td><td type="number">800</td></tr>
    </table>
    <cell address="A+1">税別です</cell>
    <table address="A+2" class="border">
      <tr><td>送料</td><td type="number">500</td></tr>
    </table>
  </sheet>
</book>
```

`A+1` は、すぐ下の行です。ここでは A5 になります。`A+2` は1行空けた下で、A7 になります。最初の表の行を増やすと、2つとも一緒に下がります。

使えるのは、`<cell>`、`<table>`、シートに直接書く `<img>` です。`<row>` と `<freeze>` では使えません。

### 何の下になるか {#below-rule}

- 先に書いた `<cell>` と `<table>` の、一番下の行から数えます。後に書いたものは数えません。
- シートに直接書いた画像も数えません。
- 見るのは、置くものが広がる列だけです。3列の表を `A+2` に置くなら、A 列から C 列までを見ます。
- その列に何も書いていなければ、`A+1` は A1 です。

横に並べたいものは、1つの表にまとめると行がそろいます。

## 画像を置く {#img}

画像は、`<img>` で置きます。`src` に、画像のファイルの場所を書きます。`src` は省略できません。

試すときは、好きな画像を2つ、`photo.png` と `stamp.png` という名前で、XML と同じフォルダーに置きます。

```xml
<!-- 写真.xml -->
<book>
  <sheet name="写真">
    <table address="A3" class="border">
      <tr><th>品名</th><th class="w-20">写真</th></tr>
      <tr><td>部品A</td><td><img src="photo.png" height="2"/></td></tr>
    </table>
    <img address="A+2" src="stamp.png" width="2"/>
  </sheet>
</book>
```

書く場所は、2つから選べます。

| 書く場所 | 位置 | 使う場面 |
|---|---|---|
| `<cell>`・`<th>`・`<td>` の中 | セルの左上。行の高さは、画像に合わせて広がります | 行ごとの写真、下に文字や表が続く画像 |
| シートに直接 | `address` のセルの左上。行の高さは変わりません | ロゴ、文字に重ねる印影 |

どちらも、Excel の「セルの上に配置」と同じです。「セルに配置」ではありません。

### 大きさ {#img-size}

`width` と `height` は、cm で書きます。「図の書式設定」の「サイズ」に出る数です。片方だけ書くと、縦横の比を保ちます。

- 写真はもとが大きいことが多いので、どちらかを書いておきます。
- 行の高さは、409ポイント（約14.4cm）までです。
- 画像は、元のファイルのままブックに入ります。大きい写真をたくさん置くときは、先に縮小しておきます。

### 行の高さと列の幅 {#img-row}

- 画像の周りに余白が欲しいときは、`h-65` のように、画像より大きい高さを書きます。大きいほうを使います。
- 列の幅は広がりません。`w-20` などで決めます。
- `rowspan` のセルでは、行の高さも広がりません。

### 行ごとに違う写真を置く {#img-each}

`{{#each}}` の中で、`src` に YAML の値を入れます。

```xml
<td><img src="{{ item.photo }}" height="2"/></td>
```

写真がない項目もあるときは、`{{#if}}` で囲みます。

```xml
<td>{{#if item.photo}}<img src="{{ item.photo }}" height="2"/>{{/if}}</td>
```

セルの中に書いた画像は、フィルターで行を隠すと、一緒に隠れます。

### 文字と画像を同じセルに入れる {#img-text}

文字はセルの値になり、画像はその上に重なります。書く順番を変えても同じです。重ならないように、文字の位置を決めます。

```xml
<!-- 画像の下に文字。高さ2cmの画像は、57ポイント -->
<td class="align-bottom h-80">部品A<img src="a.png" height="2"/></td>

<!-- 画像の右に文字 -->
<td class="text-right">部品A<img src="a.png" height="2"/></td>
```

### 画像の下に続ける {#img-below}

`A+1` は、シートに直接書いた画像を数えません。画像が何行分になるかは、行の高さで変わるためです。下に文字や表を続けるときは、画像を `<cell>` の中に書きます。

```xml
<cell address="A+2"><img src="map.png" height="5"/></cell>
<cell address="A+1">案内図</cell>
```

「案内図」は、画像のすぐ下に入ります。

## 見出しにフィルターを付ける（filter） {#filter}

見出しの `<tr>` に `filter="true"` と書くと、Excel のフィルター（▼）が付きます。

```xml
<!-- 課題.xml -->
<book>
  <sheet name="課題">
    <table address="A3" class="border">
      <tr filter="true" class="font-bold"><th>課題</th><th>担当</th><th>状態</th></tr>
      <tr><td>画面が遅い</td><td>佐藤</td><td>対応中</td></tr>
      <tr><td>印刷がずれる</td><td>鈴木</td><td>完了</td></tr>
      <tr><td>文字が切れる</td><td>佐藤</td><td>未着手</td></tr>
    </table>
  </sheet>
</book>
```

「担当」の ▼ で「佐藤」だけを選ぶと、2行に絞り込めます。

- ▼ は、その行の全部の列に付きます。
- 絞り込むのは、その行の下から、表の一番下の行までです。
- フィルターは、1つのシートに1つだけです。Excel の決まりです。2つ書いたときは、最初のものを使います。

### 見出しが2行あるとき {#filter-two}

下の行に書きます。

```xml
<tr><th colspan="2">作業</th><th colspan="2">期間</th></tr>
<tr filter="true"><th>課題</th><th>担当</th><th>開始</th><th>終了</th></tr>
```

### 合計を置く場所 {#filter-total}

絞り込むと、行が丸ごと隠れます。表の横に置いたものも、一緒に隠れます。

合計は、表の上に置くか、`address="A+2"` で1行空けて下に置きます。絞り込んだ行だけを足すときは、`=SUM(…)` ではなく `=SUBTOTAL(109,…)` を使います。

データの行は、`rowspan` で結合しないでください。値があるのは一番上の行だけなので、正しく絞り込めません。

## 書ける属性の一覧 {#attributes}

| タグ | 属性 |
|---|---|
| `<sheet>` | `name`、`class` |
| `<column>` | `address`、`width` |
| `<row>` | `address`、`height` |
| `<freeze>` | `address` |
| `<cell>` | `address`、`colspan`、`rowspan`、`type`、`format`、`class`、`rule`、`condition`、`link`、`name` |
| `<table>` | `address`、`class` |
| `<tr>` | `class`、`filter` |
| `<th>`、`<td>` | `colspan`、`rowspan`、`type`、`format`、`class`、`rule`、`condition`、`link`、`name` |
| `<img>` | `address`、`src`、`width`、`height` |

`class` は[クラス](/xml/class)、`rule` は[入力規則](/xml/rule)、`condition` は[条件付き書式](/xml/condition)、`name` は[セルの名前](/xml/name)で説明しています。
