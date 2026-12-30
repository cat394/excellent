# \<freeze>

ウィンドウ枠を固定します。スクロールしても、見出しの行や列を見せておくときに使います。`<sheet>` の `<head>` に書きます。

```xml
<sheet name="sheet1">
  <head>
    <freeze address="B2"/>
  </head>
  …
</sheet>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| [`address`](/attributes/address) | [セルの番地](/attributes/values#cell) | `B2` | はい | このセルより上の行と、左の列を固定する |

## メモ

- `A2` は1行目だけ、`B1` は A 列だけを固定します。`A1` は、何も固定しません。
- 範囲（`A1:B2`）と、最終行からの番地（`A+2`）は書けません。固定せずに、ログに残します。
- 2つ以上書くと、最後のものを使います。

## 例

```xml
<sheet name="sheet1">
  <head>
    <!-- 1行目と A 列を固定する -->
    <freeze address="B2"/>
  </head>
  <table address="A1">
    <tr><th>header1</th><th>header2</th><th>header3</th></tr>
    <tr><td>cell1</td><td>cell2</td><td>cell3</td></tr>
  </table>
</sheet>
```
