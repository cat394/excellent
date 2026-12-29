<script setup>
import LabelPosition from '../figures/LabelPosition.vue'
</script>

# \<label>

グラフに数字を出します。`<bar>`、`<line>`、`<pie>` の中に書きます。

```xml
<bar header="売上">
  <label/>
</bar>

<pie header="金額">
  <label type="percent" position="outside" class="font-bold"/>
</pie>
```

| 属性 | 決めること |
|---|---|
| `type` | `percent` で、円グラフの割合を出します。書かなければ、表の数字です |
| `position` | `inside`（中） / `outside`（外） |
| `class` | [文字のクラス](/attributes/class#text) |

<LabelPosition />

- 表の数字は、表と同じ見せ方（`format`）で出ます。
- `position` は、棒と円で使えます。積み上げた棒では、`inside` だけです。
- 小さい扇の数字が読みにくいときは、`position="outside"` にします。
