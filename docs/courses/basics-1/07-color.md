---
outline: 2
---

# 7. 題名と見出しに色を付ける

ここからは、見た目を整えます。文字の大きさや色は、`class` という属性に書きます。

## 題名を大きくする {#step1}

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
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

題名の文字が大きくなりました。`text-16` は、文字の大きさを 16 ポイントにするという意味です。

## 見出しに色を付ける {#step2}

色も、`class` に書きます。

| 書くもの | 意味 |
|---|---|
| `text-[#316745]` | 文字の色 |
| `bg-[#E2EEDA]` | 背景の色 |

`#316745` は、色を表す番号です。これは千歳緑（ちとせみどり）という深い緑、`#E2EEDA` は、白緑（びゃくろく）に近い淡い緑です。好きな色の番号は、「カラーコード」で検索すると見つかります。

この色を、見出しの行に付けましょう。`class` には、スペースで区切って、クラスをいくつでも書けます。

```xml
<!-- 今日の献立.xml -->
<book>
  <sheet name="献立">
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

## 遊んでみる {#play}

- 背景の `#E2EEDA` を、`#F1E2E0`（桜のような淡い色）や `#EDEDEB`（淡い灰色）に変える。
- 題名の `text-16` を `text-16 font-bold` に変える。題名が太字になります。

気に入った色があれば、そのまま進んでかまいません。次は、[線を引いて整えます](/courses/basics-1/08-line)。
