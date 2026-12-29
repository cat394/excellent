# \<table>

表です。`<sheet>` の中に書きます。

```xml
<table address="A3" class="border">
  <tr><th>品名</th><th>金額</th></tr>
  <tr><td>部品A</td><td>1200</td></tr>
</table>
```

| 属性 | 決めること |
|---|---|
| [`address`](/attributes/address) | 左上のセル。省略できません |
| [`class`](/attributes/class) | 表の全部のセルの見た目 |
| [`name`](/attributes/name) | 表の名前。[グラフ](/tags/chart)の `data` に使えます |

中には、[`<tr>`](/tags/tr) を書きます。
