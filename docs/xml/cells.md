# セルと表

`<book>` の中にシートを、シートの中にセルや表を書きます。

```xml
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="14"/>
      <row address="1" height="24"/>
      <freeze address="A2"/>
    </head>
    <cell address="A1" colspan="2">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
  </sheet>
</book>
```

| タグ | 書くもの | 属性 |
|---|---|---|
| `<sheet>` | シート。`name` は省略できません | `name`、`class` |
| `<cell>` | 1つのセル | `address`、[セルの属性](#attributes) |
| `<table>` | 表。`address` は左上のセル | `address`、`class` |
| `<tr>` | 表の行。`<table>` のすぐ下に書きます | `class`、[`filter`](#filter) |
| `<th>`、`<td>` | 表のセル | [セルの属性](#attributes) |
| `<img>` | [画像](#img)。`src` は省略できません | `address`、`src`、`width`、`height` |

シートの `<head>` には、次のものを書きます。

| タグ | 決めること |
|---|---|
| `<column address="A" width="14"/>` | 列の幅（文字数）。0で隠します |
| `<row address="1" height="24"/>` | 行の高さ（ポイント）。0で隠します |
| `<freeze address="A2"/>` | ウィンドウ枠の固定。そのセルより上と左 |
| `<print>` | [印刷の設定](/xml/print) |

## セルの属性 {#attributes}

`<cell>`、`<th>`、`<td>` に書けます。

| 属性 | 決めること |
|---|---|
| `colspan`、`rowspan` | 結合する列と行の数。表の中では、後ろのセルがずれます |
| `type` | [値の種類](#type) |
| `format` | [値の見せ方](#format) |
| `class` | [見た目](/xml/class) |
| `rule` | [入力規則](/xml/rule) |
| `condition` | [条件付き書式](/xml/condition) |
| `link` | [リンク](#link) |
| `name` | [セルの名前](/xml/name) |

セルの中の改行は `<br/>`、文字の一部の見た目は [`<span>`](/xml/class#span) で書きます。

## 値の種類（type） {#type}

書かないと、Excel に手で入力したときと同じになります。ただし、`=` で始まるものは文字になります。

| `type` | セルに入るもの |
|---|---|
| `text` | 文字。`0012` や `1-2` を、そのまま残します |
| `number` | 数値。読めないときは、ログに残します |
| `date` | 日付。読めないときは、ログに残します |
| `formula`、`formula-r1c1` | [Excel の式](/xml/formula) |

## 値の見せ方（format） {#format}

Excel の「表示形式 → ユーザー定義」と同じ書き方です。

| `format` | 値 | 表示 |
|---|---|---|
| `format="#,##0"` | `1200` | 1,200 |
| `format="0.0%"` | `0.125` | 12.5% |
| `format="yyyy年m月d日"` | `2027-01-31` | 2027年1月31日 |
| `format='#,##0"円"'` | `1200` | 1,200円 |

## リンク（link） {#link}

| 行き先 | 書き方 |
|---|---|
| Web のページ | `link="https://example.com"` |
| メール | `link="mailto:info@example.com"` |
| ブックの中 | `link="#'シート名'!A1"` |

セル全体に付きます。空の `link=""` なら付きません。

## 表の下に置く（address="A+2"） {#below}

行数が変わる表の下に置くときは、行の番号の代わりに `+` と数を書きます。

```xml
<table address="A3">…</table>
<cell address="A+1">表のすぐ下</cell>
<table address="A+2">…</table>
```

`A+2` は、1行空けた下です。

- 先に書いた `<cell>` と `<table>` の、一番下の行から数えます。
- 見るのは、置くものが広がる列だけです。何もなければ、`A+1` は A1 です。
- `<cell>`、`<table>`、シートに直接書く `<img>` で使えます。`<row>` と `<freeze>` では使えません。

> [!NOTE] メモ
> シートに直接書いた画像は数えません。画像が何行分になるかは、行の高さで変わるためです。


## 画像（img） {#img}

```xml
<td><img src="photo.png" height="2"/></td>
<img address="E1" src="logo.png" width="3"/>
```

| 書く場所 | 位置 |
|---|---|
| セルの中 | セルの左上。行の高さは、画像に合わせて広がります |
| シートに直接 | `address` のセルの左上。行の高さは変わりません |

`width` と `height` は cm です。片方だけ書くと、縦横の比を保ちます。

- セルの上に重ねて置きます。Excel の「セルに配置」ではありません。
- 列の幅は広がりません。`rowspan` のセルでは、行の高さも広がりません。
- 余白が欲しいときは、`h-65` のように、画像より大きい高さを書きます。行の高さは409ポイント（約14.4cm）までです。
- 文字と同じセルに書くと、重なります。`class="align-bottom h-80"` や `class="text-right"` で、文字をよけます。
- 画像の下に `A+1` で続けるときは、画像を `<cell>` の中に書きます。
- フィルターで行を隠すと、セルの中に書いた画像も隠れます。
- 元のファイルのままブックに入ります。大きい写真は、先に縮小しておきます。

## フィルター（filter） {#filter}

見出しの `<tr>` に書くと、その行の全部の列に ▼ が付きます。

```xml
<tr filter="true"><th>課題</th><th>担当</th></tr>
```

- 絞り込むのは、表の一番下の行までです。
- 1つのシートに1つだけです。2つ書いたときは、最初のものを使います。
- 見出しが2行あるときは、下の行に書きます。
- 隠れる行の横に置いたものも隠れます。合計は、表の上か、`address="A+2"` で1行空けた下に置きます。
- 絞り込んだ行だけの合計は、`=SUBTOTAL(109,…)` です。

> [!NOTE] メモ
> データの行を `rowspan` で結合すると、正しく絞り込めません。Excel では、結合したセルの値が、一番上の行だけに入るためです。
