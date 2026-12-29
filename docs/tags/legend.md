# \<legend>

グラフの凡例です。`<chart>` の中に書きます。書かなくても、凡例は下に出ます。

```xml
<chart address="E3" data="sales">
  <legend position="top"/>
  <bar header="売上"/>
  <bar header="経費"/>
</chart>
```

| 属性 | 決めること |
|---|---|
| `position` | 場所（`top` / `left` / `right`）。書かないときは下 |
| `hidden` | `true` で、凡例を消します |
| `class` | [文字のクラス](/attributes/class#text) |
