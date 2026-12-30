---
outline: 2
---

# 2. もとになるメモを用意する

まず、買う物が3つ並んだ、小さなメモを作ります。使うのは、基礎①で覚えたものだけです。

デスクトップなどに、`買い物帖` という名前のフォルダーを作ります。

メモ帳に次のコードを貼り付けて、`買い物帖` フォルダーに `買い物帖.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- 買い物帖.xml -->
<book>
  <sheet name="今週の買い物">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1" class="text-16 text-center align-middle h-45">今週の買い物</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th>
      </tr>
      <tr class="h-24">
        <td>豆腐</td>
      </tr>
      <tr class="h-24">
        <td>鮭（1切れ）</td>
      </tr>
      <tr class="h-24">
        <td>菜の花</td>
      </tr>
    </table>
  </sheet>
</book>
```

「ブックを作る」で `買い物帖.xml` を選ぶと、`買い物帖.xlsx` ができます。題名の下に、買う物が3つ並んでいます。

この小さなメモに、少しずつ書き足して、買い物帖にしていきます。

次は、[共有する文字に名前を付けます](/courses/intermediate/03-const)。
