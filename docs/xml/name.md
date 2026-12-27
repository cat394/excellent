# セルの名前（name）

`name` は、Excel の**名前ボックス**（数式バーの左の、ふだんは `F19` と出ている欄）でセルに付ける名前と同じです。名前を付けたセルは、式から名前で指せます。表の下にあって行の番号が決まらない合計のセルも、行を数えずに指せます。

```xml
<!-- 請求書.xml -->
<book>
  <sheet name="請求書">
    <table address="A1" class="border">
      <tr class="font-bold"><td>御請求金額</td><td type="formula" format="#,##0">=total</td></tr>   <!-- 下にある合計を指す -->
    </table>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">3600</td></tr>
      <tr><td>部品B</td><td type="number" format="#,##0">4000</td></tr>
      <tr><td>合計</td><td type="formula-r1c1" format="#,##0" name="total">=SUM(R[-2]C:R[-1]C)</td></tr>
    </table>
  </sheet>
</book>
```

B1 と B6 が、どちらも 7,600 になります。`=SUM(R[-2]C:R[-1]C)` は「2つ上から1つ上までの合計」です（[R1C1形式の書き方](/template/#r1c1)）。

- 式はそのまま Excel に渡します。`=total` は Excel の名前を使ったふつうの式で、Excel で開いても `=total` と表示されます。
- 名前は、そのシートの名前として付けます（「数式」タブの「名前の管理」の「範囲」がそのシートになります）。別のシートからは、`='作業一覧'!total_hours` のように、シート名を付けて指します。
- 別のシートには、同じ名前を付けられます。同じシートで同じ名前を2回付けると、2回目は付けずにログに残します。同じコンポーネントを1枚のシートで2回使うときは、名前を引数で渡してください（`<items-totals total_name="option_total" />`）。
- 結合したセルは、値のある左上のセルに名前を付けます。
- 名前は、シートの最後に付けます。上のセルの式から、下のセルの名前を指せます。
- 名前の決まりは Excel のものです。番地と同じ名前（`tax1`）、`R` と `C`、`-` を含む名前（`sub-total` ではなく `sub_total`）は使えず、ログに残します。
- Excel の関数と同じ名前（`base`、`price`、`sum` など）は付けないでください。名前は付きますが、式の `=base*2` が関数の名前として読まれて `#VALUE!` になり、ログには残りません。`unit_price` のように、`_` でつないだ名前にすると、ぶつかりません。
- `name` は `<cell>`、`<th>`、`<td>` に書きます。コンポーネントの中の名前も、そのまま使います（`<rule>` のように付け直しません）。
