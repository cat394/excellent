---
outline: 2
---

# 4. 買う物をくり返す

買う物の名前も、上にまとめて書きます。今度は、値がいくつもあります。

## 名前を並べる {#step1}

`title` の下に、`items` を足します。

```xml
{{const title = '今週の買い物'}}
{{const items = ['豆腐', '鮭（1切れ）', '菜の花']}} // [!code ++]
```

`title` の値は1つでしたが、`items` には3つの値が並んでいます。`[ ]` の中に、`,` で区切って並べたものを、**リスト**といいます。プログラミングでは、**配列**とも呼びます。

## 番号で取り出す {#index}

リストの値には、前から順に番号が付いています。番号は、0から数えます。

| 番号 | 値 |
|---|---|
| 0 | 豆腐 |
| 1 | 鮭（1切れ） |
| 2 | 菜の花 |

値を取り出すときは、リストの名前の後ろに、`[ ]` で番号を書きます。`{{ items[0] }}` は「豆腐」に置き換わります。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th>
  </tr>
  <tr class="h-24">
    <td>豆腐</td> // [!code --]
    <td>{{ items[0] }}</td> // [!code ++]
  </tr>
  <tr class="h-24">
    <td>鮭（1切れ）</td> // [!code --]
    <td>{{ items[1] }}</td> // [!code ++]
  </tr>
  <tr class="h-24">
    <td>菜の花</td> // [!code --]
    <td>{{ items[2] }}</td> // [!code ++]
  </tr>
</table>
```

作ってみると、前と同じ3行の表ができます。

## 行をくり返す {#step2}

3つの行は、番号が違うだけで、形は同じです。行の形を1回だけ書いて、番号のほうは excellent に進めてもらいます。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th>
  </tr>
  <tr class="h-24"> // [!code --]
    <td>{{ items[0] }}</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>{{ items[1] }}</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>{{ items[2] }}</td> // [!code --]
  </tr> // [!code --]
  {{#each items as item}} // [!code ++]
  <tr class="h-24"> // [!code ++]
    <td>{{ item }}</td> // [!code ++]
  </tr> // [!code ++]
  {{/each}} // [!code ++]
</table>
```

`{{#each items as item}}` から `{{/each}}` までの中が、リストに並べた数だけくり返されます。`item` には、0番から順に、値が1つずつ入ります。

| 回 | `item` に入る値 | できる行 |
|---|---|---|
| 1回目 | `items[0]` | `<td>豆腐</td>` |
| 2回目 | `items[1]` | `<td>鮭（1切れ）</td>` |
| 3回目 | `items[2]` | `<td>菜の花</td>` |

今度も、同じ3行の表ができます。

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
