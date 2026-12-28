# セルと表

次のコードを `見積書.xml` という名前で、新しいフォルダーに保存し、「ブックを作る」で選ぶと、「見積書」シートのあるブックができます（保存のしかたは[初級の2章](/guide/beginner/02-title#step1)）。

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="14"/>    <!-- 列の幅(文字数)。0で非表示 -->
      <row address="1" height="24"/>      <!-- 行の高さ(ポイント) -->
      <freeze address="A2"/>              <!-- ウィンドウ枠の固定（1行目） -->
    </head>
    <cell address="A1" colspan="2" class="font-bold">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
  </sheet>
</book>
```

| タグ | 属性 | 説明 |
|---|---|---|
| `<sheet>` | `name`(必須), `class` | シート。`class` に書けるのは、シート見出しの色の `tab-[#C00000]` だけです |
| `<head><column>` / `<row>` | `address`, `width` / `height` | 列の幅（文字数）・行の高さ（ポイント）。Excel の「列の幅」「行の高さ」に出る数値です |
| `<head><freeze>` | `address` | そのセルより上と左を固定 |
| `<head><print>` | `area`, `orientation`, `paper`, `scale`, `fit-width`, `fit-height`, `title-rows`, `title-columns`, `center`, `margin-…` | 印刷の設定。中に `<header>` / `<footer>` を書けます（[印刷の設定](/xml/print)） |
| `<cell>` | `address`, `colspan`, `rowspan`, `type`, `format`, `class`, `rule`, `condition`, `link`, `name` | 1つのセル。`<br/>` で改行、`<span>` で[文字の一部の書式](/xml/class#span) |
| `<table>` / `<tr>` | `address` / `class`, `filter` | 表。`address` は左上のセル。中に `<tr>` を直接書きます。`filter` は見出しの[フィルター](#filter) |
| `<th>` / `<td>` | `colspan`, `rowspan`, `type`, `format`, `class`, `rule`, `condition`, `link`, `name` | 表のセル |
| `<img>` | `address`, `src`(必須), `width`, `height` | [画像](#img)。`<cell>`・`<th>`・`<td>` の中にも書けます。幅と高さは cm（「図の書式設定」の「サイズ」に出る数値）。片方だけ書くと縦横比を保ちます |

**結合**は HTML と同じく `colspan` と `rowspan` で書きます。表の中では、広がった分だけ後ろのセルがずれます。結合せずに範囲へ罫線を付けるときは、空のセルの表（`<tr><td/><td/></tr>`）を使います。

### 値の種類（type） {#type}

| `type` | セルに入るもの | 例 |
|---|---|---|
| 書かない | Excel に手で入力したときと同じです。ふつうの言葉は文字、数字だけなら数値になります。ただし `=` で始まるものは、式ではなく文字になります | `<td>部品A</td>` |
| `text` | 文字。`0012` の先頭の0や、`1-2` のような番号を、そのまま残したいときに書きます | `<td type="text">0012</td>` |
| `number` | 数値。数字でないときは、ログで知らせます | `<td type="number">1200</td>` |
| `date` | 日付。日付でないときは、ログで知らせます | `<td type="date">2027-01-31</td>` |
| `formula` | Excel の式。関数は英語の名前で書きます | `<td type="formula">=SUM(B4:B5)</td>` |
| `formula-r1c1` | Excel の式。番地を「何行・何列離れているか」で書きます（[書き方](/template/#r1c1)） | `<td type="formula-r1c1">=RC[-2]*RC[-1]</td>` |

### 値の見せ方（format） {#format}

Excel の「セルの書式設定 → 表示形式 → ユーザー定義」と同じ書き方です。

| `format` | 値 | 表示 |
|---|---|---|
| `format="#,##0"` | `1200` | 1,200 |
| `format="0.0%"` | `0.125` | 12.5% |
| `format="yyyy年m月d日"` | `2027-01-31` | 2027年1月31日 |
| `format='#,##0"円"'` | `1200` | 1,200円 |

最後の例のように `"` を含むときは、全体を `'` で囲みます。

**link**: セル全体に付くリンク。URL（`https://example.com`）、メール（`mailto:info@example.com`）、ブックの中の場所（`#'シート名'!A1`）を書きます。空ならリンクを付けません。

## 表の下に置く（address="A+2"）

行数が変わる表の下にセルや表を置くときは、行の番号の代わりに `+` と数を書きます。

```xml
<!-- 表の下.xml -->
<book>
  <sheet name="表の下">
    <table address="A3" class="border">
      <tr><td>部品A</td><td type="number">1200</td></tr>
      <tr><td>部品B</td><td type="number">800</td></tr>
    </table>
    <cell address="A+1">税別です</cell>            <!-- 表のすぐ下（A5） -->
    <table address="A+2" class="border">           <!-- 1行空けて、その下（A7） -->
      <tr><td>送料</td><td type="number">500</td></tr>
    </table>
  </sheet>
</book>
```

`<table address="A3">` の行を増やすと、下の2つも一緒に下がります。

- 先に書いた `<cell>` と `<table>` の、一番下の行から数えます。後に書いたものと、シートに直接書いた画像は数えません。
- 見るのは、置くものが広がる列だけです（3列の表を `A+2` に置くなら A〜C列）。何も書いていない列では、`A+1` は A1 です。
- 横に並べたいものは、1つの表にまとめると行がそろいます。
- `<cell>`、`<table>`、シートに直接書く `<img>` で使えます。`<row>` と `<freeze>` では使えません。

## 画像を置く {#img}

`<cell>`・`<th>`・`<td>` の中か、`<sheet>` に直接書きます。どちらも、Excel の「セルの上に配置」と同じく、セルの左上に合わせてシートの上に置きます（「セルに配置」ではありません）。

試すときは、好きな画像を2つ、`photo.png` と `stamp.png` という名前で、XML と同じフォルダーに置きます。

```xml
<!-- 写真.xml -->
<book>
  <sheet name="写真">
    <table address="A3" class="border">
      <tr><th>品名</th><th class="w-20">写真</th></tr>
      <tr><td>部品A</td><td><img src="photo.png" height="2"/></td></tr>   <!-- セルの中 -->
    </table>
    <img address="A+2" src="stamp.png" width="2"/>                        <!-- 表の下に置く -->
  </sheet>
</book>
```

YAML の値を使うときは、`{{#each}}` の中に `<img src="{{ item.photo }}" height="2"/>` と書くと、行ごとに違う写真を置けます。

| 書く場所 | 位置 | 使う場面 |
|---|---|---|
| `<cell>`・`<th>`・`<td>` の中 | セルの左上。行の高さは画像に合わせて広がります | 行ごとの写真、下に文字や表が続く画像 |
| シートに直接 | `address` のセルの左上。行の高さは変わりません | ロゴ、文字に重ねる印影 |

- 画像の周りに余白が欲しいときは、`h-65` のように画像より大きい高さを書きます。大きいほうを使います。
- 列の幅は広がりません。`w-20` などで決めます。`rowspan` のセルでは、行の高さも広がりません。
- セルのタグの中に書いた画像は、フィルターで行を隠すと一緒に隠れます。
- 行の高さは409ポイント（約14.4cm）までです。写真は大きいことが多いので、`height` か `width` を書きます。
- 画像は元のファイルのまま、ブックに入ります。大きい写真をたくさん置くときは、先に縮小しておきます。
- 写真がない項目は、`{{#if item.photo}}<img src="{{ item.photo }}" height="2"/>{{/if}}` と書きます。

文字と画像を同じセルに書くと、文字はセルの値になり、画像はその上に重なります。書く順番では変わりません。重ならないようにするには、文字の位置を決めます。

```xml
<td class="align-bottom h-80">部品A<img src="a.png" height="2"/></td>   <!-- 画像の下に文字（画像は57ポイント） -->
<td class="text-right">部品A<img src="a.png" height="2"/></td>          <!-- 画像の右に文字 -->
```

> [!NOTE]
> **画像の下に続けて置く**
>
> `A+1` は、シートに直接書いた画像を数えません。画像が何行分になるかは、行の高さで変わるためです。画像の下に文字や表を続けるときは、画像を `<cell>` の中に書きます。
>
> ```xml
> <cell address="A+2"><img src="map.png" height="5"/></cell>
> <cell address="A+1">案内図</cell>                             <!-- 画像のすぐ下 -->
> ```

## 見出しにフィルターを付ける（filter） {#filter}

▼ を付けたい見出しの `<tr>` に `filter="true"` と書くと、その行から表の一番下の行までに、Excel のフィルター（▼ボタン）を付けます。**▼ は、その行の全部の列に付きます。**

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

3行目の見出しに ▼ が付きます。「担当」の ▼ で「佐藤」だけを選ぶと、2行に絞り込めます。

- `<table>` ではなく `<tr>` に書くのは、見出しが2行ある表でも、▼ を付ける行を選べるようにするためです。見出しが2行あるときは、下の行に書きます。

  ```xml
  <tr><th colspan="2">作業</th><th colspan="2">期間</th></tr>
  <tr filter="true"><th>課題</th><th>担当</th><th>開始</th><th>終了</th></tr>   <!-- ▼ はこの行に付く -->
  ```

- フィルターは、1つのシートに1つだけです（Excel の決まり）。2つ書いたときは、最初のものを使います。
- 絞り込むと、行が丸ごと隠れます。表の横に置いたものも隠れるので、集計などは表の上に置きます。
- 合計の行は、表の中に入れると一緒に隠れます。表の上に置くか、`address="A+2"` で1行空けて下に置きます。絞り込んだ行だけを足すときは、`=SUM(…)` ではなく `=SUBTOTAL(109,…)` を使います。
- データの行を `rowspan` で結合すると、値があるのは一番上の行だけなので、正しく絞り込めません。
