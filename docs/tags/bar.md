# \<bar>

棒です。`<chart>` の中に、棒にする列を1つずつ書きます。

```xml
<chart address="E3" data="sales">
  <bar header="売上" class="bg-[#1F4E79]"/>
  <bar header="経費"/>
</chart>
```

| 属性 | 決めること |
|---|---|
| [`header`](/tags/chart#header) | 使う列の見出し。省略できません |
| `axis` | `2` で、[2つ目の目盛り](/tags/axis#second)を使います |
| `class` | `bg-[…]` は棒の色、`border-[…]` は枠の色 |

- 数字を出すときは、中に [`<label>`](/tags/label) を書きます。
- [`<line>`](/tags/line) と、1つのグラフに重ねられます。
- 横に伸ばすのは [`horizontal`](/tags/chart#horizontal)、積み上げるのは [`stacked`](/tags/chart#stacked) です。`<chart>` に書きます。
