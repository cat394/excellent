---
outline: 2
---

# 3. 同じ値に名前を付ける

「今週の買い物」という文字は、シートの名前と、題名の2か所に書いてあります。来週の分を作るときは、2か所とも直すことになります。1か所を直せば済むようにします。

## 名前を付ける {#step1}

`<book>` のすぐ下に、次の1行を書きます。`{{ }}` の中は、タグではなく、excellent への指示です。ブックを作るときに、最初に読まれます。

```xml
{{const title = '今週の買い物'}}
```

「`title` という名前で、`今週の買い物` という値を使います」という意味です。

- `const` の後ろに、名前を書きます。名前は、自分で決めます。
- `=` の後ろに、値を書きます。文字は、`' '` で囲みます。

このように、名前を付けて使う値を、プログラミングでは**変数**といいます。

## 名前で値を入れる {#step2}

値を入れたい所には、`{{ title }}` と書きます。2か所とも、これに変えます。

```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}} // [!code ++]
  <sheet name="今週の買い物"> // [!code --]
  <sheet name="{{ title }}"> // [!code ++]
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1" class="text-16 text-center align-middle h-45">今週の買い物</cell> // [!code --]
    <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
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

`{{ title }}` のように書いたものを、**埋め込み**といいます。ブックを作るときに、その場所に値が入ります。ここでは、`今週の買い物` に置き換わります。

作ってみると、前と同じブックができます。

## 遊んでみる {#play}

`'今週の買い物'` を `'来週の買い物'` に変えて、作り直してみてください。1か所を直しただけで、シートの名前と題名の両方が変わります。

試し終わったら、`'今週の買い物'` に戻しておきます。次は、[買う物をくり返します](/courses/intermediate/04-list)。

::: details ここまでのコード
```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell>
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
:::
