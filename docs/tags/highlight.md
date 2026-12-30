# \<highlight>

いつ、どう見た目を変えるかを決めます。[`<condition>`](/tags/condition) の中に書きます。

```xml
<book>
  <head>
    <condition name="condition1">
      <highlight match="NG" class="bg-[#FFC7CE] font-bold" />
    </condition>
  </head>
  <sheet name="sheet1">
    <cell address="A1" condition="condition1">NG</cell>
  </sheet>
</book>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| [`match`](#match) | この値のとき | [文字](/attributes/values#text)、[数](/attributes/values#number) | 場合による | `item1`、`100` |
| `min` | この値以上のとき | [数](/attributes/values#number) | 場合による | `0` |
| `max` | この値以下のとき。`min` と両方書くと、その間 | [数](/attributes/values#number) | 場合による | `100` |
| [`formula-r1c1`](#formula) | 式が TRUE のとき | [R1C1 形式の式](/attributes/formula-r1c1) | 場合による | `=RC>100` |
| [`class`](#class) | 見た目 | [クラス](#class) | いいえ | `bg-[#FFE699]` |

`match`、`min` と `max`、`formula-r1c1` のうち、どれか1種類は必須です。

### match {#match}

| 書き方 | 変わるとき |
|---|---|
| `match="OK"` | OK と等しい |
| `match="*OK*"` | OK を含む |
| `match="OK*"` | OK で始まる |
| `match="*OK"` | OK で終わる |

- 大文字と小文字は区別しません。
- `match="100"` は、数として比べます。`1,000` のように、数字と `-` と `.` のほかの文字があれば、文字として比べます。
- `*` を書けるのは、前と後ろだけです。

### formula-r1c1 {#formula}

`RC` は自分のセル、`RC4` は同じ行の4列目（D 列）です。

- 式の中の `<` は、`&lt;` と書きます。`RC&lt;TODAY()` は、`TODAY()>RC` とも書けます。
- `"` を含む式は、属性を `'` で囲みます（`formula-r1c1='=RC5="OK"'`）。
- `=$D5>100` のような A1 形式では書けません。条件を付けた範囲の左上のセルから番地を数えるので、範囲が変わると、指すセルもずれるためです。

### class {#class}

| 変わるもの | クラス |
|---|---|
| 背景の色 | `bg-[…]` |
| 文字の色 | `text-[…]` |
| 太さ | `font-bold`、`font-normal` |
| 斜体 | `italic`、`not-italic` |
| 線 | `underline`、`no-underline`、`line-through` |

[`<class>`](/tags/class) と [`<var>`](/tags/var) の名前も使えます。ほかのクラスは無視します。

## メモ

- 行ごと色を変えるときは、行の全部のセルに同じ `condition` を付けます。
- `min` と `max` では、空のセルは0、文字はどの数よりも大きいとみなします。Excel の決まりです。`max="50"` は空のセルに、`min="80"` は文字のセルに当てはまります。数だけにするときは、`formula-r1c1="=AND(ISNUMBER(RC),50>=RC)"` のように書きます。
- ガントチャートのように塗る例は、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) を参照してください。
- 条件を2種類以上書くと、`formula-r1c1`、`match`、`min` と `max` の順に、先にあるものだけを使います。
- 条件に誤りがあるときと、Excel が受け付けない式のときは、その `<highlight>` だけを使わずに、ログに残します。

## 例

```xml
<book>
  <head>
    <condition name="condition1">
      <!-- OK で始まる -->
      <highlight match="OK*" class="bg-[#C6EFCE]" />
    </condition>
    <condition name="condition2">
      <!-- 同じ行の2列目が、100より大きい -->
      <highlight formula-r1c1="=RC2>100" class="font-bold" />
    </condition>
  </head>
  <sheet name="sheet1">
    <cell address="A1" condition="condition1">OK1</cell>
    <!-- 行ごと太字になる -->
    <table address="A3">
      <tr>
        <td condition="condition2">cell1</td>
        <td condition="condition2">200</td>
      </tr>
    </table>
  </sheet>
</book>
```
