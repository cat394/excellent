---
outline: 2
---

# 3. 表を作る

題名の下に、料理と、それを作るのにかかる時間を並べます。

## セルを並べる {#step1}

前の章で使った `<cell>` だけでも、表は書けます。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <cell address="A1">今日の献立</cell>
    <cell address="A3">料理</cell> // [!code ++]
    <cell address="B3">時間</cell> // [!code ++]
    <cell address="A4">ごはん</cell> // [!code ++]
    <cell address="B4">60</cell> // [!code ++]
    <cell address="A5">豆腐の味噌汁</cell> // [!code ++]
    <cell address="B5">15</cell> // [!code ++]
  </sheet>
</book>
```

緑の行（＋）が、足す行です。保存して Ctrl+Shift+R を押すと、A3 から B5 に、料理と時間が並びます。

「豆腐の味噌汁」の右側が切れて見えるかもしれません。次の章で直すので、今は気にしなくて大丈夫です。

私たちは今 `<cell>` タグを使ってブックを作りましたが、ちょっとした問題があります。ごはんの**上**に「お茶」を足そうとした場合を考えてください。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <cell address="A1">今日の献立</cell>
    <cell address="A3">料理</cell>
    <cell address="B3">時間</cell>
    <!-- ここにお茶を足したい -->
    <cell address="A4">ごはん</cell>
    <cell address="B4">60</cell>
    <cell address="A5">豆腐の味噌汁</cell>
    <cell address="B5">15</cell>
  </sheet>
</book>
```

A4 と B4 は、もうごはんが使っています。だから、ごはんを A5 と B5 へ、豆腐の味噌汁を A6 と B6 へと、下にあるセルの番地（`address` の値）を全部書き直すことになってしまいます。これでは、表を作るのが大変です。

## 番地を書かずに、表にする {#step2}

`<table>` を使うと、**表の左上の番地だけを決めて、あとは順番に並べる**ことができます。

`<cell>` で書いた料理と時間を消して、代わりに `<table>` を足します。赤い行（−）が、消す行です。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <cell address="A1">今日の献立</cell>
    <cell address="A3">料理</cell> // [!code --]
    <cell address="B3">時間</cell> // [!code --]
    <cell address="A4">ごはん</cell> // [!code --]
    <cell address="B4">60</cell> // [!code --]
    <cell address="A5">豆腐の味噌汁</cell> // [!code --]
    <cell address="B5">15</cell> // [!code --]
    <table address="A3"> // [!code ++]
      <tr><th>料理</th><th>時間</th></tr> // [!code ++]
      <tr><td>ごはん</td><td>60</td></tr> // [!code ++]
      <tr><td>豆腐の味噌汁</td><td>15</td></tr> // [!code ++]
    </table> // [!code ++]
  </sheet>
</book>
```

作ってみると、番地を書いたのは `A3` の1か所だけなのに、同じように並びました。

| タグ | 意味 |
|---|---|
| `<table address="A3">` | 表。A3 が左上になる |
| `<tr>` | 表の1行 |
| `<th>` | 見出しのセル |
| `<td>` | ふつうのセル |

`<tr>` の中に書いた順に、左から右へ入ります。`<tr>` を書いた順に、上から下へ並びます。

次の章からは、焼き鮭も使います。表のいちばん下に、1行足しておきます。

```xml
<tr><td>豆腐の味噌汁</td><td>15</td></tr>
<tr><td>焼き鮭</td><td>20</td></tr> // [!code ++]
```

## 遊んでみる {#play}

ごはんの上に、お茶を足してみましょう。`<tr>` を1行、間に入れるだけです。

```xml
<tr><th>料理</th><th>時間</th></tr>
<tr><td>お茶</td><td>5</td></tr> // [!code ++]
<tr><td>ごはん</td><td>60</td></tr>
<tr><td>豆腐の味噌汁</td><td>15</td></tr>
<tr><td>焼き鮭</td><td>20</td></tr>
```

**下の行は、自動でずれました。** `address` は、1か所も直していません。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[列の幅を決めます](/courses/basics-1/04-width)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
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
