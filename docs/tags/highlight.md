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

`match`、`min` と `max`、`formula-r1c1` のどれかを書きます。

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| [`match`](#match) | [文字](/attributes/values#text)、[数](/attributes/values#number) | `item1`、`100` | どれか1つ | この値のとき |
| `min` | [数](/attributes/values#number) | `0` | 同上 | これ以上のとき |
| `max` | [数](/attributes/values#number) | `100` | 同上 | これ以下のとき。`min` と両方書くと、その間 |
| [`formula-r1c1`](#formula) | [R1C1 形式](/attributes/formula-r1c1)の式 | `=RC1>100` | 同上 | 式が TRUE のとき |
| [`class`](#class) | [クラス](#class) | `bg-[#FFE699]` | | 見た目 |

### match {#match}

| 書き方 | 変わるとき |
|---|---|
| `match="OK"` | OK と等しい |
| `match="*OK*"` | OK を含む |
| `match="OK*"` | OK で始まる |
| `match="*OK"` | OK で終わる |

- `*` は、前と後ろだけに書けます。大文字と小文字は区別しません。
- `match="100"` は、数として比べます。`1,000` のように、数字と `-` と `.` のほかの文字があれば、文字として比べます。

### formula-r1c1 {#formula}

`RC` は自分のセル、`RC4` は同じ行の4列目（D 列）です。

| 書けないもの | 代わりの書き方 | 理由 |
|---|---|---|
| `RC4<TODAY()` | `TODAY()>RC4` | XML の属性の中に `<` はそのまま書けない |
| `RC5<>"OK"` | `NOT(RC5="OK")` | 同上 |
| `"` を含む式 | 属性を `'` で囲む | `"` は、属性の終わりの印になる |
| `=$D5<TODAY()`（A1 形式） | R1C1 形式で書く | 番地が「条件を付けた範囲の左上」から数えられ、左上がどこかはテンプレートから分からない |

### class {#class}

使えるのは、`bg-[…]`、`text-[#…]`、`font-bold`、`italic`、`underline`、`line-through`、`font-normal`、`not-italic`、`no-underline` と、[`<class>`](/tags/class)、[`<var>`](/tags/var) の名前です。ほかのクラスは無視します。

## メモ

- 行ごと色を変えるときは、行の全部のセルに同じ `condition` を付けます。
- ガントチャートのように塗る例は、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) を参照してください。
- 2種類以上を書くと、`formula-r1c1`、`match`、`min` と `max` の順に、先にあるものだけを使います。
- 書き方に誤りがあるときと、Excel が受け付けない式のときは、その `<highlight>` だけを使わずに、ログに残します。

## 例

```xml
<book>
  <head>
    <condition name="condition1">
      <!-- 4列目の日付を過ぎて、5列目が OK でないとき -->
      <highlight formula-r1c1='=AND(TODAY()>RC4,NOT(RC5="OK"))' class="bg-[#FFC7CE]" />
    </condition>
  </head>
  <sheet name="sheet1">
    <table address="A1">
      {{#each items as item}}
      <tr>
        <td condition="condition1">{{ item.name }}</td>
        …
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```xml
<book>
  <head>
    <condition name="condition2">
      <!-- 1行目の日付が、2列目から3列目までの間にあるとき -->
      <highlight formula-r1c1="=AND(R1C>=RC2,RC3>=R1C)" class="bg-[#9BC2E6]" />
    </condition>
  </head>
  …
</book>
```
