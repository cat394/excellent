# \<condition>

セルの値によって、見た目を変えます。Excel の「条件付き書式」です。[`<head>`](/tags/head) に書き、`<cell>`、`<th>`、`<td>` の `condition` で使います。

```xml
<head>
  <condition name="result">
    <highlight match="OK" class="bg-[#C6EFCE]" />
    <highlight match="NG*" class="bg-[#FFC7CE] font-bold" />
  </condition>
</head>
```

```xml
<td condition="result">OK</td>
```

`{{#if}}` はブックを作るときに決まり、`<condition>` はできたブックで値を変えるたびに変わります。

| 属性 | 決めること |
|---|---|
| `name` | 名前。省略できません |

中には、いつ、どう変えるかを、[`<highlight>`](/tags/highlight) で1つずつ書きます。

- 2つ以上に当てはまるときは、先に書いたほうを優先します。背景と太字のように、違うものなら両方が付きます。
- `<head>` にない名前を使ったときは、ログに残します。
