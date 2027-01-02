---
outline: 2
---

# 4. 分類ごとに合計する

2枚目の「まとめ」シートを作り、食費や光熱費に、いくら使ったかを出します。

## 記録を分類ごとにまとめる {#step1}

YAML の `records` には、いろいろな分類が混ざって並んでいます。これを分類ごとにまとめるのが、`group` です。

```
group(records, 'category')
```

`group` のように、名前の後ろに `( )` が付いているものを、**関数**といいます。`( )` の中に使ってほしい値を書くと、決まった仕事をして、結果を返します。

`group` には、2つの値を渡します。まとめたい配列と、まとめる目印にする値の名前です。目印は、分類の名前が入っている `category` です。`' '` で囲んで渡します。

すると、次のような配列が返ってきます。

```js
[
  {
    key: '食費',
    items: [
      {date: '2027-04-01', name: '米（5kg）', category: '食費', price: 3480},
      {date: '2027-04-02', name: '野菜と魚', category: '食費', price: 2840},
      …
    ]
  },
  {
    key: '光熱費',
    items: [
      {date: '2027-04-01', name: '電気', category: '光熱費', price: 7260},
      {date: '2027-04-12', name: 'ガス', category: '光熱費', price: 5420},
      {date: '2027-04-20', name: '水道', category: '光熱費', price: 4380}
    ]
  },
  …
]
```

`key` には分類の名前が、`items` にはその分類の記録の配列が入っています。このあとに、趣味、日用品、交通費が続きます。並ぶのは、記録に出てきた順です。

## まとめた記録に名前を付ける {#step2}

まとめた結果に、`{{const …}}` で `categories` という名前を付けます。

```xml
{{const categories = group(records, 'category')}}
```

これで、`categories` を、YAML に書いた配列と同じように使えます。

## 「まとめ」シートに、分類ごとの合計を書く {#step3}

`</book>` の前に、2枚目のシートを足します。

```xml
<!-- 家計簿.xml -->
    </table>
  </sheet>
  <sheet name="まとめ"> // [!code ++]
    <head> // [!code ++]
      <column address="A:C" width="18"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}のまとめ</cell> // [!code ++]
    {{const categories = group(records, 'category')}} // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code ++]
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
        <th>分類</th><th>回数</th><th>金額</th> // [!code ++]
      </tr> // [!code ++]
      {{#each categories as category}} // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>{{ category.key }}</td> // [!code ++]
        <td class="text-center">{{ category.items.length }}</td> // [!code ++]
        <td type="formula" format="#,##0">=SUMIF('記録'!C:C,"{{ category.key }}",'記録'!D:D)</td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

`{{#each categories as category}}` で、分類の数だけ行をくり返します。1行目では、次のようになります。

| 書いたもの | 入るもの |
|---|---|
| `{{ category.key }}` | 食費 |
| `{{ category.items.length }}` | 17 |

`.length` は、配列に入っているものの数です。食費の記録が17件あるので、17になります。

一方、金額は、Excel の `SUMIF` で合計します。1行目の式は、`=SUMIF('記録'!C:C,"食費",'記録'!D:D)` です。「記録」シートの C 列が「食費」の行を探し、その D 列を足します。

作ってみると、「まとめ」シートに5つの分類が並びます。食費は、17回で 33,180円です。

ただし、回数は、ブックを作るときに決まります。記録を足すときは、Excel ではなく、YAML に書いて作り直してください。

次は、この表を[棒グラフにします](/courses/chart/05-bar)。

::: details ここまでのコード
```xml
<!-- 家計簿.xml -->
<book>
  <sheet name="記録">
    <head>
      <freeze address="A4"/>
      <column address="A" width="12"/>
      <column address="B" width="28"/>
      <column address="C:D" width="14"/>
    </head>
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]" filter="true">
        <th>日付</th><th>内容</th><th>分類</th><th>金額</th>
      </tr>
      {{#each records as record}}
      <tr class="h-24">
        <td type="date" format="m/d" class="text-center">{{ record.date }}</td>
        <td>{{ record.name }}</td>
        <td class="text-center">{{ record.category }}</td>
        <td format="#,##0">{{ record.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="まとめ">
    <head>
      <column address="A:C" width="18"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}のまとめ</cell>
    {{const categories = group(records, 'category')}}
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>分類</th><th>回数</th><th>金額</th>
      </tr>
      {{#each categories as category}}
      <tr class="h-24">
        <td>{{ category.key }}</td>
        <td class="text-center">{{ category.items.length }}</td>
        <td type="formula" format="#,##0">=SUMIF('記録'!C:C,"{{ category.key }}",'記録'!D:D)</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`4月の家計.yaml` は、[2章](/courses/chart/02-base)から変わっていません。
:::
