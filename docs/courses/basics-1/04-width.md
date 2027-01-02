---
outline: 2
---

# 4. 列の幅を決める

「豆腐の味噌汁」の右側が、時間に隠れて切れてしまっています。ここでは、A 列の幅を広げます。

## A 列を広げる {#step1}

`<sheet>` のすぐ下に、`<head>` を足します。`<head>` は、シートの設定を書く所です。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="今日の献立">
    <head> // [!code ++]
      <column address="A" width="24"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr><th>料理</th><th>時間</th></tr>
      <tr><td>ごはん</td><td>60</td></tr>
      <tr><td>豆腐の味噌汁</td><td>15</td></tr>
      <tr><td>焼き鮭</td><td>20</td></tr>
    </table>
  </sheet>
</book>
```

ブックを作ってみると、料理の名前が全部見えるようになりました。

`<column address="A" width="24"/>` は、「A 列の幅を 24 にする」という意味です。この 24 は、Excel の「列の幅」と同じ数です。作ったブックで、列の見出し「A」を右クリックして「列の幅」を選ぶと、`24` と出ます。

`<column>` のように、中に入れるものがないタグは、最後を `/>` にして、1つで閉じます。

## 遊んでみる {#play}

`width` の数を 10 や 40 に変えて、どう変わるか見てください。変えた値は、さっきと同じように、列の見出し「A」を右クリックして「列の幅」を選ぶと確かめられます。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[絵を入れます](/courses/basics-1/05-picture)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="今日の献立">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr><th>料理</th><th>時間</th></tr>
      <tr><td>ごはん</td><td>60</td></tr>
      <tr><td>豆腐の味噌汁</td><td>15</td></tr>
      <tr><td>焼き鮭</td><td>20</td></tr>
    </table>
  </sheet>
</book>
```
:::
