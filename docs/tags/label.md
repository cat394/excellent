<script setup>
import LabelPosition from '../figures/LabelPosition.vue'
</script>

# \<label>

グラフに数字を出します。`<bar>`、`<line>`、`<pie>` の中に書きます。

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="E3" data="table1">
    <bar header="data1">
      <label position="outside"/>
    </bar>
  </chart>
</sheet>
```

<LabelPosition />

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `type` | `percent` | | いいえ | 円グラフの割合を出す。省略すると、表の数字 |
| `position` | `inside`、`outside` | | いいえ | 中か、外か。省略すると、Excel の初めの場所 |
| `class` | [文字のクラス](/attributes/class#text) | `text-9` | いいえ | 数字の見た目 |

## メモ

- 書いた列だけに出ます。全部の列に出すときは、それぞれの中に書きます。
- 表の数字は、表と同じ見せ方（`format`）で出ます。
- `position` は、棒と円で使えます。積み上げた棒では、`inside` だけです。Excel が置けない場所は、ログに残さずに無視します。

## 例

```xml
<sheet name="sheet1">
  <table address="A3" name="table1">…</table>
  <chart address="D3" data="table1">
    <pie header="data1">
      <!-- 割合を、円の外に太字で出す -->
      <label type="percent" position="outside" class="font-bold"/>
    </pie>
  </chart>
</sheet>
```
