# \<line>

折れ線です。`<chart>` の中に、折れ線にする列を1つずつ書きます。

```xml
<chart address="E3" data="weather">
  <line header="気温" class="border-[#C00000]"/>
</chart>
```

| 属性 | 決めること |
|---|---|
| [`header`](/tags/chart#header) | 使う列の見出し。省略できません |
| `axis` | `2` で、[2つ目の目盛り](/tags/axis#second)を使います |
| `class` | `border-[…]` は線の色 |

- 数字を出すときは、中に [`<label>`](/tags/label) を書きます。
- [`<bar>`](/tags/bar) と、1つのグラフに重ねられます。
