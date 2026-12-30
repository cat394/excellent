---
outline: 2
---

# 2. もとになる表を用意する

まず、買う物が3つ並んだ、小さな表を作ります。使うのは、初級で覚えたものだけです。

デスクトップなどに、`買い物帖` という名前のフォルダーを作ります。中級で作るファイルは、全部ここに入れます。

メモ帳に次のコードを貼り付けて、`買い物帖` フォルダーに `買い物帖.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- 買い物帖.xml -->
<book>
  <sheet name="買い物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今週の買い物</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th>
      </tr>
      <tr class="h-24">
        <td>豆腐</td>
        <td format='#,##0"円"'>90</td>
        <td class="text-center">3</td>
      </tr>
      <tr class="h-24">
        <td>鮭（1切れ）</td>
        <td format='#,##0"円"'>220</td>
        <td class="text-center">5</td>
      </tr>
      <tr class="h-24">
        <td>菜の花</td>
        <td format='#,##0"円"'>180</td>
        <td class="text-center">2</td>
      </tr>
    </table>
  </sheet>
</book>
```

「ブックを作る」で `買い物帖.xml` を選ぶと、`買い物帖.xlsx` ができます。買う物と、値段と、数が並んでいます。

- `address="B:E"` は、「B 列から E 列まで」です。4つの列の幅を、まとめて決めています。D 列と E 列は、後の章で使います。
- `#,##0"円"` は、3桁ごとに `,` を入れて「円」を足す見せ方です。

この表には、2つの困りごとがあります。

- 買う物が増えるたびに、同じ形の `<tr>` を5行ずつ書き足すことになります。
- 毎週、たくさんのタグの中から、値段や数を探して直すことになります。

3章と4章で、この2つをなくします。

次は、[値を YAML に分けます](/courses/intermediate/03-yaml)。
