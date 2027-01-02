---
outline: 2
---

# 3. 同じ文字に名前を付けて使う

ここでは、シートの名前とタイトルに書いた「今日の献立」を、1か所を直すだけで変えられる形にします。

## 同じ文字を書いている所を見る {#same}

今の XML には、「今日の献立」が、シートの名前とタイトルの2か所にあります。

```xml
<sheet name="今日の献立">
```

```xml
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今日の献立</cell>
```

「明日の献立」を作るときは、2か所とも、同じように直すことになってしまいます。シートや表が増えると、直す所も増えて、直し忘れる所も出てきます。

> [!NOTE] 補足
> メモ帳の「置換」を使えば、全部を一度に直せます。でも、直すつもりのない所まで変わることがあります。たとえば、見出しの行を高くしようとして `24` を `30` に置換すると、そのファイルの中の `24` が全部変わってしまいます。

## タイトルの文字に名前を付ける {#step1}

シートの名前とタイトルのセルは、「今日の献立」という文字を共有しています。どちらも、この献立のタイトルだからです。

そこで、この文字に `title` という名前を付けて、1か所にだけ書いておきます。`<book>` のすぐ下に、次のように書きます。

```xml
<book>
  {{const title = '今日の献立'}} // [!code ++]
  <sheet name="今日の献立">
```

全体を囲んでいるのは、二重の波かっこ `{{ }}` です。この `{{ }}` を使う書き方を、**テンプレート構文**といいます。

上記のコードで、excellent は、「今日の献立」という文字を、`title` という名前で使えるようにします。`const` は、「この名前を使えるようにします」と、excellent に伝える言葉です。`今日の献立` のような文字は、`' '` で囲みます。

これで、ファイルの中に `{{ title }}` と書けば、その場所に「今日の献立」が入ります。

`title` のように、文字や数に名前を付けて、XML の中で使えるようにしたものを、**変数**といいます。

## 付けた名前を使う {#step2}

「今日の献立」と書いていた2か所を `{{ title }}` に変えてみましょう。

```xml
{{const title = '今日の献立'}}
<sheet name="今日の献立"> // [!code --]
<sheet name="{{ title }}"> // [!code ++]
  <head>
    <column address="A" width="24"/>
    <column address="B" width="24"/>
    <column address="C" width="12"/>
    <print paper="a4" fit-width="1" center="horizontal">
      <footer>
        <center>いただきます</center>
      </footer>
    </print>
  </head>
  <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今日の献立</cell> // [!code --]
  <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
```

これで、「今日の献立」と書いてあるのは、`title` という名前を付けた1か所だけになりました。「明日の献立」を作るときも、この1か所を直すだけで、シートの名前とタイトルの両方に反映されます。シートや表が増えても、`{{ title }}` と書いておけば、直し忘れる心配はありません。

## 遊んでみる {#play}

`'今日の献立'` を `'明日の献立'` に変えて、ブックを作り直してみましょう。シートの見出しとタイトルの両方が「明日の献立」に変わります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[料理を作る順番を並べます](/courses/basics-2/04-array)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>いただきます</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      <tr>
        <td><img src="images/gohan.png" height="3.3"/></td>
        <td>ごはん</td>
        <td format='0"分"'>60</td>
      </tr>
      <tr>
        <td><img src="images/misoshiru.png" height="3.3"/></td>
        <td>豆腐の味噌汁</td>
        <td format='0"分"'>15</td>
      </tr>
      <tr>
        <td><img src="images/yakizake.png" height="3.3"/></td>
        <td>焼き鮭</td>
        <td format='0"分"'>20</td>
      </tr>
      <tr class="h-24">
        <td></td>
        <td>合計</td>
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
