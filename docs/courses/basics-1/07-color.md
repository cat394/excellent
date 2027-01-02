---
outline: 2
---

# 7. タイトルと見出しに色を付ける

ここからは、見た目を整えます。タイトルの文字を大きくして、見出しの行に色を付けます。

## タイトルを大きくする {#step1}

まずは、タイトルの文字を大きくしてみましょう。`class` という属性を使います。`class` は、セルの見た目を変えるためのものです。

文字の大きさは、`text-` の後に数を付けて書きます。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="今日の献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell> // [!code --]
    <cell address="A1" class="text-16">今日の献立</cell> // [!code ++]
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

タイトルの文字が大きくなりました。`text-16` は、文字の大きさを 16 ポイントにするという意味です。このように、`class` に書くものを、**クラス**といいます。

## 見出しに色を付ける {#step2}

色も `class` で設定できます。

文字の色は `text-[色の番号]`、背景の色は `bg-[色の番号]` と書きます。`class` には、スペースで区切って、クラスをいくつでも書けます。この2つを、見出しの行に付けましょう。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="今日の献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">今日の献立</cell>
    <table address="A3">
      <tr> // [!code --]
      <tr class="text-[#316745] bg-[#E2EEDA]"> // [!code ++]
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

`<tr>` に `class` を書いたので、その行のセル全部に色が付きました。

色の番号は「カラーコード」と呼ばれるもので指定します。`#` の後に、数字やアルファベットを組み合わせたものです。ネットで「カラーコード」と検索すると、いろいろ情報が出てきます。ここでは詳しく説明しませんが、今設定した `#316745` は濃い緑色、`#E2EEDA` は淡い緑色です。

## 遊んでみる {#play}

- 背景の `#E2EEDA` を、`#F1E2E0`（桜のような淡い色）や `#EDEDEB`（淡い灰色）に変える。
- タイトルの `text-16` を `text-16 font-bold` に変える。タイトルが太字になります。

気に入った色があれば、そのまま進んでかまいません。次は、[表に線を引いて整えます](/courses/basics-1/08-line)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="今日の献立">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
    </head>
    <cell address="A1" class="text-16">今日の献立</cell>
    <table address="A3">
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
:::
