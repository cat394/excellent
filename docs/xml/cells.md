# セルと表

`<book>` の中に[シート](/xml/sheet)を、シートの中にセルや表を書きます。

```xml
<book>
  <sheet name="見積書">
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
| `<cell>` | 1つのセル | `address`、[セルの属性](#attributes) |
| `<table>` | 表。`address` は左上のセル | `address`、`class`、[`name`](/xml/name) |
| `<tr>` | 表の行。`<table>` のすぐ下に書きます | `class`、[`filter`](/xml/filter) |
| `<th>`、`<td>` | 表のセル | [セルの属性](#attributes) |
| `<img>` | [画像](/xml/img)。`src` は省略できません | `address`、`src`、`width`、`height` |
| `<chart>` | [グラフ](/xml/chart)。`data` は省略できません | `address`、`data`、`type` など |

## セルの属性 {#attributes}

`<cell>`、`<th>`、`<td>` に書けます。

| 属性 | 決めること |
|---|---|
| `colspan`、`rowspan` | 結合する列と行の数。表の中では、後ろのセルがずれます |
| `type` | [値の種類](/xml/type) |
| `format` | [値の見せ方](/xml/type#format) |
| `class` | [見た目](/xml/class) |
| `rule` | [入力規則](/xml/rule) |
| `condition` | [条件付き書式](/xml/condition) |
| `link` | [リンク](/xml/link) |
| `name` | [セルの名前](/xml/name) |

セルの中の改行は `<br/>`、文字の一部の見た目は [`<span>`](/xml/span) で書きます。

表の下に続けて置くときは、[`address="A+2"`](/xml/below) と書けます。
