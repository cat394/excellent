# address

場所を、番地で書きます。書ける形は、タグで違います。

```xml
<sheet name="sheet1">
  <head>
    <column address="A" width="14"/>
  </head>
  <cell address="A1">cell1</cell>
  <!-- cell1 の下に、1行空けて置く -->
  <cell address="A+2">cell2</cell>
</sheet>
```

| タグ | 値 | 例 | 内容 |
|---|---|---|---|
| [`<cell>`](/tags/cell) | [セルの番地](/attributes/values#cell)、[最終行からの番地](#below) | `A1`、`A+2` | 値を入れるセル |
| [`<table>`](/tags/table) | [セルの番地](/attributes/values#cell)、[最終行からの番地](#below) | `A3`、`A+2` | 表の左上のセル |
| [`<img>`](/tags/img)、[`<chart>`](/tags/chart) | [セルの番地](/attributes/values#cell)、[最終行からの番地](#below) | `E3`、`A+2` | 左上を合わせるセル。[シートに直接書くとき](#place)だけ書く |
| [`<callout>`](/tags/callout) | [セルの番地](/attributes/values#cell)、[最終行からの番地](#below) | `E3`、`A+2` | 左上を合わせるセル。書かなければ、指すセルの隣に置く |
| [`<freeze>`](/tags/freeze) | [セルの番地](/attributes/values#cell) | `B2` | このセルより上の行と、左の列を固定する |
| [`<column>`](/tags/column) | [列の番地](/attributes/values#column) | `A`、`B:D` | 幅を決める列 |
| [`<row>`](/tags/row) | [行の番地](/attributes/values#row) | `1`、`3:5` | 高さを決める行 |

## 最終行からの番地 {#below}

`A+2` は、A 列の最終行から2行下のセルです。行数が変わる表の下に置くときに使います。`+` の後ろは、1以上の整数です。

| 例 | 場所 |
|---|---|
| `A+1` | 最終行のすぐ下 |
| `A+2` | 最終行から、1行空けた下 |

- 最終行は、先に書いた `<cell>` と `<table>` の、一番下の行です。
- 見るのは、置くものが広がる列だけです。何もなければ、`A+1` は A1 です。
- シートに直接書いた画像とグラフ、吹き出しは数えません。何行分になるかは、行の高さで変わるためです。

## 画像とグラフの置き方 {#place}

[`<img>`](/tags/img) と [`<chart>`](/tags/chart) は、セルの中にも、シートに直接も書けます。

```xml
<sheet name="sheet1">
  <!-- セルの中 -->
  <cell address="A1"><img src="image1.png"/></cell>
  <!-- シートに直接 -->
  <img address="E1" src="image1.png"/>
</sheet>
```

| 書く場所 | 位置 | 向いているとき |
|---|---|---|
| セルの中 | セルの左上。行の高さが広がる | 下に続けて書く。`<td>` で横に並べる |
| シートに直接 | `address` のセルの左上。行の高さは変わらない | 表の横に置く |

- 行の高さは409ポイント（約14.4cm）までです。
- `rowspan` のセルでは、行の高さが広がりません。
