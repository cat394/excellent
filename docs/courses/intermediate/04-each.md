---
outline: 2
---

# 4. 買う物をくり返す

買う物も YAML に移します。同じ形の行は、1回だけ書くようにします。

## 買う物を YAML に並べる {#step1}

`今週の買い物.yaml` のいちばん下に、`items` を足します。

```yaml
# 今週の買い物.yaml
template: 買い物帖.xml
title: 今週の買い物
items: # [!code ++]
  - name: 豆腐 # [!code ++]
    price: 90 # [!code ++]
    amount: 3 # [!code ++]
  - name: 鮭（1切れ） # [!code ++]
    price: 220 # [!code ++]
    amount: 5 # [!code ++]
  - name: 菜の花 # [!code ++]
    price: 180 # [!code ++]
    amount: 2 # [!code ++]
```

`-` が、1つの買う物の始まりです。`name`（名前）、`price`（値段）、`amount`（数）の3つの値が、1つにまとまっています。

同じ買う物の値は、書き始めを縦にそろえます。行の始めのすき間は、半角スペースで作ります。タブは使えません。

このように、同じ形のものをいくつも並べたものを、**リスト**といいます。今のリストは、次の形でも表せます。

```js
[
  {name: '豆腐', price: 90, amount: 3},
  {name: '鮭（1切れ）', price: 220, amount: 5},
  {name: '菜の花', price: 180, amount: 2}
]
```

- `[ ]` が、リストです。中のものを、`,` で区切って並べます。
- `{ }` が、1つの買う物の**まとまり**です。`名前: 値` を、`,` で区切って並べます。
- 文字は、`' '` で囲みます。数は、そのまま書きます。

この形は、リストの中身を見せるときに、これからも使います。YAML のファイルには、`-` で並べる形で書いてください。

## 行をくり返す {#step2}

`買い物帖.xml` の、買う物の `<tr>` を3つとも消して、くり返しに変えます。

```xml
<!-- 買い物帖.xml -->
<book>
  <sheet name="買い物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th>
      </tr>
      <tr class="h-24"> // [!code --]
        <td>豆腐</td> // [!code --]
        <td format='#,##0"円"'>90</td> // [!code --]
        <td class="text-center">3</td> // [!code --]
      </tr> // [!code --]
      <tr class="h-24"> // [!code --]
        <td>鮭（1切れ）</td> // [!code --]
        <td format='#,##0"円"'>220</td> // [!code --]
        <td class="text-center">5</td> // [!code --]
      </tr> // [!code --]
      <tr class="h-24"> // [!code --]
        <td>菜の花</td> // [!code --]
        <td format='#,##0"円"'>180</td> // [!code --]
        <td class="text-center">2</td> // [!code --]
      </tr> // [!code --]
      {{#each items as item}} // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>{{ item.name }}</td> // [!code ++]
        <td format='#,##0"円"'>{{ item.price }}</td> // [!code ++]
        <td class="text-center">{{ item.amount }}</td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
    </table>
  </sheet>
</book>
```

`{{#each items as item}}` から `{{/each}}` までの中が、買う物の数だけくり返されます。

`item` は、「今、順番が来ている買う物」です。1回目は `{name: '豆腐', price: 90, amount: 3}`、2回目は鮭、3回目は菜の花のまとまりが入ります。`{{ item.name }}` で、その中の `name` の値が出ます。

作ってみると、前と同じ3行の表ができます。

## 買う物を増やす {#step3}

YAML に、卵とねぎを足します。

```yaml
# 今週の買い物.yaml
template: 買い物帖.xml
# …
  - name: 菜の花
    price: 180
    amount: 2
  - name: 卵（10個） # [!code ++]
    price: 280 # [!code ++]
    amount: 1 # [!code ++]
  - name: ねぎ # [!code ++]
    price: 120 # [!code ++]
    amount: 1 # [!code ++]
```

表が5行になりました。**XML は、どこも直していません。** これからは、買う物がいくつになっても、YAML に書くだけです。

次は、[1行ずつ金額を計算します](/courses/intermediate/05-formula)。

::: details ここまでのコード
```xml
<!-- 買い物帖.xml -->
<book>
  <sheet name="買い物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td class="text-center">{{ item.amount }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```yaml
# 今週の買い物.yaml
template: 買い物帖.xml
title: 今週の買い物
items:
  - name: 豆腐
    price: 90
    amount: 3
  - name: 鮭（1切れ）
    price: 220
    amount: 5
  - name: 菜の花
    price: 180
    amount: 2
  - name: 卵（10個）
    price: 280
    amount: 1
  - name: ねぎ
    price: 120
    amount: 1
```
:::
