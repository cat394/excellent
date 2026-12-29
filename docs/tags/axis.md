<script setup>
import SecondAxis from '../figures/SecondAxis.vue'
</script>

# \<axis>

数字の目盛りに、単位を付けます。`<chart>` の中に書きます。

```xml
<chart address="E3" data="sales">
  <axis class="text-10">万円</axis>
  <bar header="売上"/>
</chart>
```

| 属性 | 決めること |
|---|---|
| `position` | 目盛りを反対側に出します。縦棒と折れ線では `right`、横棒では `top` |
| `class` | [文字のクラス](/attributes/class#text)。単位と、目盛りの数字に付きます |

`<axis>` を書かなくても、目盛りの数字は出ます。

## 2つ目の目盛り {#second}

万円と % のように、単位の違う数字を重ねるときに使います。

```xml
<chart address="G3" data="performance">
  <axis>万円</axis>
  <axis>利益率</axis>
  <bar header="売上"/>
  <line header="利益率" axis="2"/>
</chart>
```

<SecondAxis />

同じ色の列、棒や線、目盛りが、1組です。

- `<axis>` は、書いた順に1つ目、2つ目の目盛りになります。
- 2つ目を使う列には、`axis="2"` と書きます。全部の列を2つ目にはできません。
- 1つ目は左、2つ目は右に出ます。横棒では、下と上です。`position` は使えません。
- 2つ目だけを決めるときは、先に空の `<axis/>` を書きます。
