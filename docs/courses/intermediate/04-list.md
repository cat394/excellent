---
outline: 2
---

# 4. 買う物をくり返す

買う物の行は、どれも同じ形です。違うのは名前だけなのに、`<tr>` を3回書いています。行の形は1回だけ書いて、名前のほうを並べます。

## 名前を並べる {#step1}

`title` の下に、`items` を足します。

```xml
{{const title = '今週の買い物'}}
{{const items = ['豆腐', '鮭（1切れ）', '菜の花']}} // [!code ++]
```

`title` の値は1つでしたが、`items` には3つの値が並んでいます。`[ ]` の中に、`,` で区切って並べたものを、**リスト**といいます。プログラミングでは、**配列**とも呼びます。

## 行をくり返す {#step2}

買う物の `<tr>` を3つとも消して、くり返しに変えます。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th>
  </tr>
  <tr class="h-24"> // [!code --]
    <td>豆腐</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>鮭（1切れ）</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>菜の花</td> // [!code --]
  </tr> // [!code --]
  {{#each items as item}} // [!code ++]
  <tr class="h-24"> // [!code ++]
    <td>{{ item }}</td> // [!code ++]
  </tr> // [!code ++]
  {{/each}} // [!code ++]
</table>
```

`{{#each items as item}}` から `{{/each}}` までの中が、リストに並べた数だけくり返されます。

`item` は、「今、順番が来ている値」です。くり返すたびに、次の値に変わります。

| 回 | `item` の値 | できる行 |
|---|---|---|
| 1回目 | `'豆腐'` | `<td>豆腐</td>` |
| 2回目 | `'鮭（1切れ）'` | `<td>鮭（1切れ）</td>` |
| 3回目 | `'菜の花'` | `<td>菜の花</td>` |

作ってみると、前と同じ3行の表ができます。

## 買う物を増やす {#step3}

リストに、卵とねぎを足します。

```xml
{{const items = ['豆腐', '鮭（1切れ）', '菜の花']}} // [!code --]
{{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}} // [!code ++]
```

表が5行になりました。`<tr>` は、どこも直していません。

次は、題名の下に、[買い物に行く日にちと店を書きます](/courses/intermediate/05-object)。

::: details ここまでのコード
```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
