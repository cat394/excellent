<script setup>
import SecondAxis from '../figures/SecondAxis.vue'
</script>

# \<axis>

グラフの軸に、タイトルと文字の見た目を付けます。`<chart>` の中に書きます。中の文字が、タイトルになります。

何も付けないと数字の目盛り、`type="category"` を付けると、項目の名前が並ぶ軸です。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <!-- item1、item2 が並ぶ軸 -->
    <axis type="category">item</axis>
    <!-- 数字の目盛り -->
    <axis>unit1</axis>
    <bar header="data1"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| `type` | 項目の軸にする。省略すると、数字の目盛り | `category` | いいえ |
| `min` | 数字の目盛りの最小。省略すると、Excel が決める | [数](/attributes/values#number) | いいえ |
| `max` | 数字の目盛りの最大。省略すると、Excel が決める | [数](/attributes/values#number) | いいえ |
| `position` | 数字の目盛りを反対側に出す。縦棒と折れ線では `right`、横棒では `top` | `right`、`top` | いいえ |
| `class` | タイトルと、並んでいる数字や項目の名前の見た目 | [文字のクラス](/attributes/class#text) | いいえ |

## 許可する内容

- 文字（省略可）

## メモ

- `<axis>` を書かなくても、目盛りの数字と、項目の名前は出ます。
- 数字の目盛りは、書いた順に1つ目、2つ目になります。3つ目からは使いません。`type="category"` は、順番に数えません。
- 項目の軸は、縦棒と折れ線では下、横棒では左です。
- 値の差が小さいと、Excel は目盛りを0から始めません。棒の長さで比べるときは、`min="0"` と書きます。
- `format="0%"` の列では、100% は `max="1"` です。
- `max` を超えた棒や線は、グラフの端で切れます。
- その軸がグラフにないとき（円グラフなど）は、ログに残さずに無視します。

### 2つ目の目盛り {#second}

- 2つ目を使う列の `<bar>` か `<line>` に、`axis="2"` と書きます。全部の列を2つ目にはできません。
- 1つ目は左、2つ目は右に出ます。横棒では、下と上です。`position` は使えません。
- 2つ目だけに単位を付けるときは、先に空の `<axis/>` を書きます。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <!-- 項目の名前を小さくする。タイトルは付けない -->
    <axis type="category" class="text-8"/>
    <!-- 0から600まで -->
    <axis min="0" max="600">unit1</axis>
    <axis>unit2</axis>
    <!-- 1つ目の目盛りを使う -->
    <bar header="data1"/>
    <!-- 2つ目の目盛りを使う -->
    <line header="data2" axis="2"/>
  </chart>
</sheet>
```

<SecondAxis />
