<script setup>
import ReversedOrder from './ReversedOrder.vue'
import StackedBars from './StackedBars.vue'
</script>

# 棒と折れ線（bar、line）

グラフに出す列を、1つずつ書きます。棒は `<bar>`、折れ線は `<line>` です。

```xml
<chart address="E3" data="sales">
  <bar header="売上" class="bg-[#1F4E79]"/>
  <line header="経費" class="border-[#C00000]"/>
</chart>
```

| 属性 | 決めること |
|---|---|
| `header` | 使う列の見出し。省略できません |
| `axis` | `2` で、[2つ目の目盛り](/chart/axis#second)を使います |
| `class` | `bg-[…]` は棒の色、`border-[…]` は折れ線と、棒の枠の色 |

- 書いていない列は、グラフに出ません。
- 縦棒と折れ線は、1つのグラフに重ねられます。
- 数字を出すときは、中に [`<label>`](/chart/label) を書きます。

## 横棒 {#horizontal}

```xml
<chart address="D3" data="reasons" horizontal="true" reversed="true">
  <bar header="人数"/>
</chart>
```

`horizontal` だけだと、表の上の行が、グラフの下に来ます。`reversed` も書くと、表と同じ並びになります。

<ReversedOrder />

## 積み上げ {#stacked}

```xml
<chart address="F3" data="utilities" stacked="true">
  <bar header="電気"/>
  <bar header="ガス"/>
  <bar header="水道"/>
</chart>
```

書いた順に、下から積み上げます。横棒では、左からです。

<StackedBars />

## 見出しが変わるとき {#const}

`header` は、表の見出しと同じ文字にします。よく変わる見出しは、[`{{const}}`](/template/const) で名前を付けると、1か所を直すだけで済みます。

```xml
{{const rate = '利益率'}}
<th>{{ rate }}</th>
<line header="{{ rate }}"/>
```
