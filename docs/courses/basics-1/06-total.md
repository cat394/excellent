---
outline: 2
---

# 6. 合計の時間を計算する

ここでは、3つの料理にかかる時間の合計を、Excel に計算してもらいます。

## 表の下に、合計の行を足す {#step1}

時間は、C4 から C6 に入っています。合計の式は `=SUM(C4:C6)` です。表のいちばん下に、合計の行を足します。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr>
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      <tr>
        <td><img src="images/gohan.png" height="3.3"/></td>
        <td>ごはん</td>
        <td>60</td>
      </tr>
      <tr>
        <td><img src="images/misoshiru.png" height="3.3"/></td>
        <td>豆腐の味噌汁</td>
        <td>15</td>
      </tr>
      <tr>
        <td><img src="images/yakizake.png" height="3.3"/></td>
        <td>焼き鮭</td>
        <td>20</td>
      </tr>
      <tr> // [!code ++]
        <td></td> // [!code ++]
        <td>合計</td> // [!code ++]
        <td type="formula">=SUM(C4:C6)</td> // [!code ++]
      </tr> // [!code ++]
    </table>
  </sheet>
</book>
```

合計に **95** と出ました。

- `type` は、セルに入れるものの種類を決めます。`type="formula"` は「式」という意味です。これを書かないと、`=SUM(C4:C6)` という文字が、そのままセルに出ます。
- `<td></td>` は、空のセルです。絵の列には何も入れないので、空にしています。

## 時間を「60分」のように表示する {#step2}

`60` だけだと、何の数か分かりません。「60分」と見せましょう。ただ、セルに `60分` と書くと、数ではなく文字になり、計算できなくなってしまいます。そこで、`60` はそのままにして、見せ方だけを変えます。

見せ方を変えるには、`format` を使います。`format='0"分"'` と書くと、数の後に「分」が付いて見えます。`0` が数の入る所で、`"分"` が後ろに付ける文字です。中に `"` があるので、外側は `'` で囲みます。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr>
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      <tr>
        <td><img src="images/gohan.png" height="3.3"/></td>
        <td>ごはん</td>
        <td>60</td> // [!code --]
        <td format='0"分"'>60</td> // [!code ++]
      </tr>
      <tr>
        <td><img src="images/misoshiru.png" height="3.3"/></td>
        <td>豆腐の味噌汁</td>
        <td>15</td> // [!code --]
        <td format='0"分"'>15</td> // [!code ++]
      </tr>
      <tr>
        <td><img src="images/yakizake.png" height="3.3"/></td>
        <td>焼き鮭</td>
        <td>20</td> // [!code --]
        <td format='0"分"'>20</td> // [!code ++]
      </tr>
      <tr>
        <td></td>
        <td>合計</td>
        <td type="formula">=SUM(C4:C6)</td> // [!code --]
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td> // [!code ++]
      </tr>
    </table>
  </sheet>
</book>
```

「60分」と出て、合計も「95分」になりました。

ごはんの時間のセルを選ぶと、上の数式バーには `60` とだけ出ます。中身は数のままなので、計算ができます。

## 遊んでみる {#play}

- ごはんの `60` を `90` に変える。合計が「125分」になります。
- `0"分"` を `0" min"` に変える。「60 min」のように見えます。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[題名と見出しに色を付けます](/courses/basics-1/07-color)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr>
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
:::
