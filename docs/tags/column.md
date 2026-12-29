# \<column>

列の幅を決めます。シートの `<head>` に書きます。

```xml
<head>
  <column address="A" width="14"/>
  <column address="B:D" width="8"/>
</head>
```

| 属性 | 決めること |
|---|---|
| `address` | 列。`A` か、`B:D` のような範囲 |
| `width` | 幅（文字数）。`0` から `255` まで。`0` で隠します |

どちらも省略できません。列の番地が決まらない所では、セルに [`w-14`](/attributes/class#size) を付けます。両方あるときは、大きいほうを使います。
