# excellent

XML から、Excel のブックを作る VBA マクロです。

[ドキュメントのサイト](https://cat394.github.io/excellent/)

- [使い方](https://cat394.github.io/excellent/guide/getting-started)：ダウンロードと準備
- [チュートリアル](https://cat394.github.io/excellent/guide/tutorial)：作りながら覚える
- [変更履歴](CHANGELOG.md)

> [!WARNING]
> ダウンロードは、[最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip` を使ってください。「Source code」や、緑の「Code」ボタンの「Download ZIP」は、マクロが文字化けします。

## 例

以下の XML ファイルを作成し、マクロを実行するとします。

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

このブックができます。

<img src="docs/images/example.png" width="465" alt="「献立」シート。題名の下に、絵、料理、時間の表があり、合計は95分">
