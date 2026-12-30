---
outline: 2
---

# 2. もとになるブックを用意する

まず、料理の一覧だけのブックを作ります。使うのは、中級までに覚えたものだけです。

デスクトップなどに、`献立帖` という名前のフォルダーを作ります。1章で使った `advanced` フォルダーから、`images` フォルダーをその中にコピーします。

次のコードを、`献立帖` フォルダーに `献立帖.xml` という名前で保存します。

```xml
<!-- 献立帖.xml -->
<book>
  {{const title = '春の献立'}}
  {{const dishes = [
    {name: 'ごはん', picture: 'images/gohan.png', minutes: 60},
    {name: '豆腐の味噌汁', picture: 'images/misoshiru.png', minutes: 15},
    {name: '焼き鮭', picture: 'images/yakizake.png', minutes: 20},
    {name: '菜の花のおひたし', picture: 'images/nanohana.png', minutes: 10},
    {name: 'だし巻き卵', picture: 'images/dashimaki.png', minutes: 15}
  ]}}
  <sheet name="料理">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      {{#each dishes as dish}}
      <tr>
        <td><img src="{{ dish.picture }}" height="3.3"/></td>
        <td>{{ dish.name }}</td>
        <td class="text-center" format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`dishes` は、料理のリストです。料理の名前（`name`）、絵の場所（`picture`）、かかる時間（`minutes`）を、1品ずつオブジェクトにしています。

「ブックを作る」で `献立帖.xml` を選ぶと、`献立帖.xlsx` ができます。「料理」シートに、絵の付いた料理が5つ並んでいます。

このあと、「予定」シートと、1品ずつの作り方のシートを足していきます。その前に、増えていく値を、[別のファイルに分けます](/courses/advanced/03-yaml)。
