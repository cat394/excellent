# \<class>

クラスの組み合わせに、名前を付けます。[`<head>`](/tags/head) に書きます。

```xml
<head>
  <class name="t-head" value="font-bold text-center border" />
</head>
```

```xml
<th class="t-head">品名</th>
```

| 属性 | 決めること |
|---|---|
| `name` | 名前 |
| `value` | [クラス](/attributes/class)。スペースで区切ります |

- ほかのクラスと並べられます。後ろに書いたほうを優先します。
- YAML の値から名前を作れます（`class="color-{{ item.color }}"`）。
- `<head>` にない名前を使うと、ログに残します。
