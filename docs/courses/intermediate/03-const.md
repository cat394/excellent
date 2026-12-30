---
outline: 2
---

# 3. 同じ値に名前を付ける

XML を書いていると、同じ文字や数が、何か所にも出てきます。前の章のコードでは、「今週の買い物」が、シートの名前と題名の2か所にあります。

```xml {1,3}
<sheet name="今週の買い物">
  …
  <cell address="A1" class="…">今週の買い物</cell>
```

来週の分を作るときは、2か所とも、同じように直さなければなりません。シートや表が増えると、直す所も増えていき、直し忘れる所も出てきます。

> [!NOTE] 補足
> メモ帳の「置換」を使えば、まとめて直せます。でも、直すつもりのない所まで変わることがあります。たとえば、行を高くしようとして `24` を全部 `30` に置き換えると、行の高さの `h-24` だけでなく、A 列の幅の `width="24"` も変わってしまいます。置換は、文字が同じかどうかだけを見て、何を表す数なのかは見ないからです。

## 名前を付けておく {#name}

「今週の買い物」が2か所にあるのは、どちらも、このブックの題名を表しているからです。

そこで、この文字に `title`（題名）という名前を付けて、1か所にだけ書いておきます。シートの名前と題名のセルには、文字の代わりに、`title` という名前を書きます。

こうしておくと、題名を変えるときに直すのは、1か所だけです。

## 名前を決める {#step1}

`<book>` のすぐ下に、次の1行を書きます。`{{ }}` の中は、タグではなく、excellent への指示です。

```xml
{{const title = '今週の買い物'}}
```

「`今週の買い物` を、これから `title` と呼びます」という意味です。

- `const` の後ろに、名前を書きます。名前は、自分で決めます。
- `=` の後ろに、値を書きます。文字は、`' '` で囲みます。

このように、値に名前を付けて、XML の中で使えるようにしたものを、**変数**といいます。

## 名前を使う {#step2}

「今週の買い物」と書いていた所には、代わりに `{{ title }}` と書きます。2か所とも、これに変えます。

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
