---
outline: 2
---

# 5. 絵を入れる

どんな料理かが、ひと目で分かるように、表の左に絵を並べます。

## 準備 {#ready}

1章で使った `basics-1` フォルダーから、`images` フォルダーを `練習` フォルダーにコピーします。中に、絵が3枚入っています。

```text
練習
├─ 今日の献立.xml
└─ images
   ├─ gohan.png
   ├─ misoshiru.png
   └─ yakizake.png
```

## 絵を入れる {#step1}

絵や写真は、`<img>` で入れます。`src` に、絵のファイルの場所を書きます。たとえば `images/gohan.png` は、`images` フォルダーの中の `gohan.png` です。まずは、いちばん左に、絵の列を足してみましょう。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr><th>料理</th><th>時間</th></tr> // [!code --]
      <tr><td>ごはん</td><td>60</td></tr> // [!code --]
      <tr><td>豆腐の味噌汁</td><td>15</td></tr> // [!code --]
      <tr><td>焼き鮭</td><td>20</td></tr> // [!code --]
      <tr> // [!code ++]
        <th>絵</th><th>料理</th><th>時間</th> // [!code ++]
      </tr> // [!code ++]
      <tr> // [!code ++]
        <td><img src="images/gohan.png"/></td> // [!code ++]
        <td>ごはん</td> // [!code ++]
        <td>60</td> // [!code ++]
      </tr> // [!code ++]
      <tr> // [!code ++]
        <td><img src="images/misoshiru.png"/></td> // [!code ++]
        <td>豆腐の味噌汁</td> // [!code ++]
        <td>15</td> // [!code ++]
      </tr> // [!code ++]
      <tr> // [!code ++]
        <td><img src="images/yakizake.png"/></td> // [!code ++]
        <td>焼き鮭</td> // [!code ++]
        <td>20</td> // [!code ++]
      </tr> // [!code ++]
    </table>
  </sheet>
</book>
```

作り直してみると、なんと絵が表をはみ出して、料理の名前と時間を隠してしまいました！　これは、絵が元の大きさで貼られてしまったからです。絵をマウスで横に動かしてみると、料理の名前と時間が見えます。次は、絵の大きさを直します。

## 大きさを決める {#step2}

絵の大きさは、`<img>` に書いて決めます。`height="3.3"` を足しましょう。「高さを 3.3 cm にする」という意味です。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1">今日の献立</cell>
    <table address="A3">
      <tr>
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      <tr>
        <td><img src="images/gohan.png"/></td> // [!code --]
        <td><img src="images/gohan.png" height="3.3"/></td> // [!code ++]
        <td>ごはん</td>
        <td>60</td>
      </tr>
      <tr>
        <td><img src="images/misoshiru.png"/></td> // [!code --]
        <td><img src="images/misoshiru.png" height="3.3"/></td> // [!code ++]
        <td>豆腐の味噌汁</td>
        <td>15</td>
      </tr>
      <tr>
        <td><img src="images/yakizake.png"/></td> // [!code --]
        <td><img src="images/yakizake.png" height="3.3"/></td> // [!code ++]
        <td>焼き鮭</td>
        <td>20</td>
      </tr>
    </table>
  </sheet>
</book>
```

ちょうどよい大きさになり、料理の名前と時間が見えるようになりました。ただ、左に絵の列を足したので、料理の名前は B 列に移りました。「豆腐の味噌汁」の右側が、また切れてしまっています。B 列の幅も広げましょう。

```xml
<head>
  <column address="A" width="24"/>
  <column address="B" width="24"/> // [!code ++]
</head>
```

これで、料理の名前が全部見えるようになりました。

## 遊んでみる {#play}

- `height` を `2` や `5` に変える。大きくしすぎると、絵が A 列からはみ出します。そのときは、A 列の `width` も大きくします。
- 自分で撮った料理の写真を `images` フォルダーに入れて、その名前を `src` に書く。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[合計の時間を計算します](/courses/basics-1/06-total)。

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
    </table>
  </sheet>
</book>
```
:::
