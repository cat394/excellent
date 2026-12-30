<script setup>
import SecondAxis from '../figures/SecondAxis.vue'
</script>

# \<axis>

数字の目盛りに、単位を付けます。単位の違う2つの目盛りを使うときにも書きます。`<chart>` の中に書きます。中の文字が、単位になります。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <axis>unit1</axis>
    <bar header="data1"/>
  </chart>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| `position` | 目盛りを反対側に出す。縦棒と折れ線では `right`、横棒では `top` | `right`、`top` | いいえ | |
| `class` | 単位と、目盛りの数字の見た目 | [文字のクラス](/attributes/class#text) | いいえ | `text-9` |

## 許可する内容

- 文字（省略可）

## メモ

- `<axis>` を書かなくても、目盛りの数字は出ます。
- 書いた順に、1つ目、2つ目の目盛りになります。3つ目からは使いません。
- その目盛りがグラフにないとき（円グラフなど）は、ログに残さずに無視します。

### 2つ目の目盛り {#second}

- 2つ目を使う列の `<bar>` か `<line>` に、`axis="2"` と書きます。全部の列を2つ目にはできません。
- 1つ目は左、2つ目は右に出ます。横棒では、下と上です。`position` は使えません。
- 2つ目だけに単位を付けるときは、先に空の `<axis/>` を書きます。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <axis>unit1</axis>
    <axis>unit2</axis>
    <!-- 1つ目の目盛りを使う -->
    <bar header="data1"/>
    <!-- 2つ目の目盛りを使う -->
    <line header="data2" axis="2"/>
  </chart>
</sheet>
```

<SecondAxis />
