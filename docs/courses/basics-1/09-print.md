---
outline: 2
---

# 9. 印刷する

作った表を紙に印刷するときに役立つ機能を紹介します。
プリンターを持っている人は、よければ印刷してみてください。
自分が作ったものが実物になると、うれしいものです！

## 印刷の設定を書く {#step1}

印刷の設定は、`<print>` で書きます。列の幅と同じ、シートの `<head>` の中です。使うのは、次の4つです。

| 書くもの | 意味 |
|---|---|
| `paper="a4"` | A4 の紙に印刷する |
| `fit-width="1"` | 横を1ページに収める |
| `center="horizontal"` | 紙の横の中央に置く |
| `<footer>` の中の `<center>` | 紙の下の真ん中に出す文字 |

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal"> // [!code ++]
        <footer> // [!code ++]
          <center>いただきます</center> // [!code ++]
        </footer> // [!code ++]
      </print> // [!code ++]
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今日の献立</cell>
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

作ってみても、シートの見た目は変わりません。Ctrl+P を押すと、印刷の見本が出ます。表が紙の真ん中にあり、下に「いただきます」と入っています。

印刷の設定は、ほかにも[`<print>`](/tags/print)にまとめてあります。

## できあがり {#done}

**何もない所から、1枚の献立ができました。**

使ったのは、セル、表、列の幅、絵、式、クラス、印刷の7つです。タグの名前を暗記しなくても大丈夫です。忘れたら、この学習コースに戻ってきてください。

## この先 {#next}

この献立に料理を足すときは、`<tr>` から `</tr>` までを書き写して、合計の式も直さなければなりません。料理が増えるたびに、同じことをくり返すことになってしまいます。

そこで、[基礎②](/courses/basics-2/01-open)では、このやり方を改善して、料理の数が増えても、合計の式を直さなくてもよいようにします。

## 完成したコード {#full}

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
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
