---
outline: 2
---

# 8. 線を引いて整える

表に線を引いて、文字の位置をそろえます。

## 線を引く {#step1}

`<tr>` に付けた `class` は、その行のセル全部に効きました。`<table>` に付けると、表のセル全部に効きます。

そこで、`<table>` に `class` を付けて、表全体に線を引いてみましょう。線を引くには、`border` というクラスを使います。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">今日の献立</cell>
    <table address="A3"> // [!code --]
    <table address="A3" class="border"> // [!code ++]
      <tr class="text-[#316745] bg-[#E2EEDA]">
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
      <tr>
        <td></td>
        <td>合計</td>
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
      </tr>
    </table>
  </sheet>
</book>
```

表全体に線が引かれました。

## 題名を、表の幅に広げる {#step2}

題名のセルを、表と同じ3列分に広げます。セルをつなげるには、`colspan` を使います。`colspan="3"` と書くと、`address` に書いた A1 が、C 列まで広がります。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">今日の献立</cell> // [!code --]
    <cell address="A1" colspan="3" class="text-16">今日の献立</cell> // [!code ++]
    <table address="A3" class="border">
      <tr class="text-[#316745] bg-[#E2EEDA]">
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
      <tr>
        <td></td>
        <td>合計</td>
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
      </tr>
    </table>
  </sheet>
</book>
```

見た目はまだ変わりませんが、題名のセルを選ぶと、3列分が1つのセルになっています。

## 位置と高さを整える {#step3}

最後に、文字の位置、行の高さ、線の色を整えます。

| 書くもの | 意味 |
|---|---|
| `text-center` | 横の中央にそろえる |
| `align-middle` | 縦の中央にそろえる |
| `h-24` | 行の高さを 24 ポイントにする |
| `border-[#CFCCC2]` | 線の色を、薄い灰色にする。書かないと、黒い線になる |

時間の列も、少し広げます。`<head>` に、C 列の幅を足します。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/> // [!code ++]
    </head>
    <cell address="A1" colspan="3" class="text-16">今日の献立</cell> // [!code --]
    <table address="A3" class="border"> // [!code --]
      <tr class="text-[#316745] bg-[#E2EEDA]"> // [!code --]
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今日の献立</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code ++]
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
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
      <tr> // [!code --]
      <tr class="h-24"> // [!code ++]
        <td></td>
        <td>合計</td>
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
      </tr>
    </table>
  </sheet>
</book>
```

題名が表の真ん中に来て、料理の名前も、絵の真ん中の高さにそろいました。線も、薄い灰色になりました。

使えるクラスは、ほかにも[たくさんあります](/attributes/class)。使いたくなったときに、見に行けば大丈夫です。

次は、この表を[印刷します](/courses/basics-1/09-print)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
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
:::
