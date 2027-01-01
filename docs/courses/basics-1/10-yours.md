---
outline: 2
---

# 10. 自分の献立に変える

できあがった献立に、りんごを1品足します。そのあと、料理も色も、自分の家の献立に書き換えます。使うのは、ここまでに覚えたことだけです。

書き換えるコードは、折りたたんであります。先に自分で書いてみたいときは、開かずに進めてください。

## 料理を1品足す {#step1}

焼き鮭の下に、りんごを足します。緑の行が、足す行です。

| 絵 | 料理 | 時間 |
|---|---|---|
| 焼き鮭の絵 | 焼き鮭 | 20分 |
| <i class="added"></i> | りんご | 5分 |
| | 合計 | 100分 |

直す所は、2つあります。

- 焼き鮭の `<tr>` から `</tr>` までを書き写して、りんごの行にする。絵は使わないので、絵の列は、合計の行と同じように空のセルにします。
- 合計の式を、りんごの行まで足すように直す。

作り直すと、合計が「100分」になります。

::: details 書き換えるコード
```xml
<tr>
  <td><img src="images/yakizake.png" height="3.3"/></td>
  <td>焼き鮭</td>
  <td format='0"分"'>20</td>
</tr>
<tr class="h-24"> // [!code ++]
  <td></td> // [!code ++]
  <td>りんご</td> // [!code ++]
  <td format='0"分"'>5</td> // [!code ++]
</tr> // [!code ++]
<tr class="h-24">
  <td></td>
  <td>合計</td>
  <td type="formula" format='0"分"'>=SUM(C4:C6)</td> // [!code --]
  <td type="formula" format='0"分"'>=SUM(C4:C7)</td> // [!code ++]
</tr>
```

りんごは7行目に入るので、式は `C4:C7` になります。絵のない行は低いので、合計の行と同じ `h-24` を付けました。
:::

## 自分の献立にする {#mine}

ここからは、自由に書き換えます。たとえば、次のような所です。

- 料理の名前と時間を、今日食べた物や、明日作る物に変える。
- 自分で撮った写真を `images` フォルダーに入れて、その名前を `src` に書く。
- 題名と、印刷したときに下に出る「いただきます」を、自分の言葉に変える。
- 見出しの色を、好きな色に変える。

作り直したら、Ctrl+P で印刷して、台所に貼ってみてください。

## できあがり {#done}

**何もない所から、1枚の献立ができました。**

使ったのは、セル、表、列の幅、絵、式、クラス、印刷の7つです。タグの名前を暗記しなくても大丈夫です。忘れたら、この学習コースに戻ってきてください。

## この先 {#next}

りんごを足すときに、行を書き写して、合計の式も直しました。料理が増えるたびに、同じことをします。

そこで、[基礎②](/courses/basics-2/01-open)では、同じ献立を、**料理を1行書くだけ**で行も合計も増える形に、少しずつ書き換えます。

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
