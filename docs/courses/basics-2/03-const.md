---
outline: 2
---

# 3. 共有する文字に名前を付ける

シートの見出しにも、題名と同じ「今日の献立」と出るようにします。そのあと、2か所に書いた「今日の献立」を、1か所を直すだけで変えられる形にします。

## 同じ文字を2か所に書く {#same}

`<sheet>` の `name` を、題名と同じ文字に変えます。

```xml
<sheet name="献立"> // [!code --]
<sheet name="今日の献立"> // [!code ++]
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
  <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今日の献立</cell>
```

これで、シートの見出しも「今日の献立」になりました。

XML を見ると、「今日の献立」が、シートの名前と題名の2か所にあります。「明日の献立」を作るときは、2か所とも、同じように直さなければなりません。シートや表が増えると、直す所も増えて、直し忘れる所も出てきます。

> [!NOTE] 補足
> メモ帳の「置換」を使えば、全部を一度に直せます。でも、直すつもりのない所まで変わることがあります。たとえば、見出しの行を高くしようとして `24` を `30` に置換すると、列の幅の `24` まで `30` になります。

## 名前を付けておく {#name}

シートの名前と題名のセルは、「今日の献立」という文字を共有しています。どちらも、この献立の題名だからです。

そこで、共有する文字に `title` という名前を付けて、1か所にだけ書いておきます。シートの名前と題名のセルには、文字の代わりに、`title` という名前を書きます。

このように、文字や数に名前を付けて、XML の中で使えるようにしたものを、**変数**といいます。

## 変数を作る {#step1}

変数は、XML の中に、二重の波かっこ `{{ }}` で囲んで作ります。`<book>` のすぐ下に、次の1行を書きます。

```xml
<book>
  {{const title = '今日の献立'}} // [!code ++]
  <sheet name="今日の献立">
```

excellent は、ブックを作る前に `{{ }}` の中を読み、書いてあるとおりに、変数を作ったり、値を入れたりします。

中に書いたものを、左から順に見ていきます。

| 書いたもの | 意味 |
|---|---|
| `const` | 「変数を作ります」と、excellent に伝える言葉 |
| `title` | 変数の名前。自分で決める |
| `=` | 左の名前と、右の値を結び付ける |
| `'今日の献立'` | 変数の値。文字は `' '` で囲む |

これで、`title` と書けば、`今日の献立` のことになります。

このように、名前を決めて、使えるようにする書き方を、**宣言**といいます。`const` で始まるので、**const宣言**と呼びます。

## 変数を使う {#step2}

「今日の献立」と書いていた所を、2か所とも `{{ title }}` に変えます。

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

`{{ }}` の中に変数の名前だけを書くと、その場所に、変数の値が入ります。`{{ title }}` は、`今日の献立` に置き換わります。

作ってみると、前と同じブックができます。

## 遊んでみる {#play}

`'今日の献立'` を `'明日の献立'` に変えて、作り直してみてください。1か所を直しただけで、シートの見出しと題名の両方が変わります。

試し終わったら、`'今日の献立'` に戻しておきます。次は、[作る順番を並べます](/courses/basics-2/04-array)。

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
    <table address="A3" class="align-middle border border-[#CFCCC2]">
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
