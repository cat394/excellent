# 題名と凡例（title、legend）

```xml
<chart address="E3" data="sales">
  <title class="text-14 font-bold">売上と経費</title>
  <legend position="top"/>
  <bar header="売上"/>
  <bar header="経費"/>
</chart>
```

| タグ | 書くもの | 属性 |
|---|---|---|
| `<title>` | 題名。書かなければ、出ません | `class` |
| `<legend>` | 凡例。書かなくても、下に出ます | `position`（`top` / `left` / `right`）、`hidden`、`class` |

- `class` には、[文字のクラス](/xml/class#text)を書きます。
- 凡例を消すときは、`<legend hidden="true"/>` と書きます。書かないときは `false` で、凡例が出ます。
