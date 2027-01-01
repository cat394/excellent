---
outline: 2
---

# 2. 基礎①の献立を用意する

基礎①で完成した献立を、もう一度作ります。ここから、少しずつ書き換えていきます。

## 準備 {#ready}

1. デスクトップなどに、`練習2` という名前のフォルダーを作ります。基礎②で作るファイルは、全部ここに入れます。

2. 1章で使った `basics-2` フォルダーから、`images` フォルダーを `練習2` フォルダーにコピーします。絵が5枚入っています。

3. メモ帳に次のコードを貼り付けて、`練習2` フォルダーに `今日の献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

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

4. フォルダーの中が、次のようになっていることを確かめます。

   ```text
   練習2
   ├─ 今日の献立.xml
   └─ images
      ├─ gohan.png
      ├─ misoshiru.png
      ├─ yakizake.png
      ├─ nanohana.png
      └─ dashimaki.png
   ```

5. `excellent.xlsm` の「ブックを作る」を押し、`練習2` フォルダーの `今日の献立.xml` を選びます。

ごはん、豆腐の味噌汁、焼き鮭の入った献立ができました。次の章からは、保存して **Ctrl+Shift+R** を押すだけで、作り直せます。

## タグを思い出す {#remember}

上のコードで使っているものです。忘れているものがあれば、右の章で思い出せます。

| 書いたもの | 意味 | 基礎①の章 |
|---|---|---|
| `<sheet name="献立">` | シートと、その名前 | [2章](/courses/basics-1/02-title) |
| `<cell address="A1">` | A1 のセル | [2章](/courses/basics-1/02-title) |
| `<table address="A3">` | A3 から始まる表 | [3章](/courses/basics-1/03-table) |
| `<tr>`、`<th>`、`<td>` | 表の1行、見出しのセル、ふつうのセル | [3章](/courses/basics-1/03-table) |
| `<column address="A" width="24"/>` | A 列の幅 | [4章](/courses/basics-1/04-width) |
| `<img src="…" height="3.3"/>` | 絵と、その高さ | [5章](/courses/basics-1/05-picture) |
| `type="formula"` | 式 | [6章](/courses/basics-1/06-total) |
| `format='0"分"'` | 数の後ろに「分」を付ける | [6章](/courses/basics-1/06-total) |
| `class="…"` | 文字の大きさ、色、線、位置 | [7章](/courses/basics-1/07-color)、[8章](/courses/basics-1/08-line) |
| `<print>` | 印刷の設定 | [9章](/courses/basics-1/09-print) |

## 書き換えてみる {#play}

手を動かすと、早く思い出せます。次の3つを、上から順に書き換えます。

- 題名を、「わが家の献立」に変える。
- 焼き鮭の時間を、`20` から `25` に変える。合計が「100分」になります。
- 見出しの背景を、`#F1E2E0` に変える。

::: details 書き換えるコード
```xml
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今日の献立</cell> // [!code --]
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">わが家の献立</cell> // [!code ++]
```

```xml
<td>焼き鮭</td>
<td format='0"分"'>20</td> // [!code --]
<td format='0"分"'>25</td> // [!code ++]
```

```xml
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
<tr class="text-center h-24 text-[#316745] bg-[#F1E2E0]"> // [!code ++]
```
:::

試し終わったら、上のコードに戻しておきます。

次は、[共有する文字に名前を付けます](/courses/basics-2/03-const)。
