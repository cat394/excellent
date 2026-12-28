# セルの名前（name）

セルに名前を付けると、式から名前で指せます。Excel の**名前ボックス**で付ける名前と同じものです。名前ボックスは、数式バーの左の、ふだんは `F19` のように出ている欄です。

行数が変わる表の合計のように、番地が決まらないセルを指すときに使います。

```xml
<!-- 請求書.xml -->
<book>
  <sheet name="請求書">
    <table address="A1" class="border">
      <tr class="font-bold">
        <td>御請求金額</td>
        <td type="formula" format="#,##0">=total</td>
      </tr>
    </table>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">3600</td></tr>
      <tr><td>部品B</td><td type="number" format="#,##0">4000</td></tr>
      <tr>
        <td>合計</td>
        <td type="formula-r1c1" format="#,##0" name="total">=SUM(R[-2]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```

合計のセルに `name="total"` と付けて、上のセルから `=total` で指しています。B1 と B6 が、どちらも 7,600 になります。

`=SUM(R[-2]C:R[-1]C)` は、「2つ上から1つ上までの合計」です（[R1C1 形式](/xml/formula#r1c1)）。

`name` を書けるのは、`<cell>`、`<th>`、`<td>` です。結合したセルでは、左上のセルに名前が付きます。

名前は、下のセルに付けたものでも、上のセルから使えます。Excel で開いた式も、`=total` のままです。

## 使えない名前 {#rules}

名前の決まりは、Excel と同じです。次の名前は付けられず、ログに残ります。

| 使えないもの | 例 | 代わりの名前 |
|---|---|---|
| 番地と同じ名前 | `tax1` | `tax_1` |
| `R` と `C` | `R` | `r_value` |
| `-` の入った名前 | `sub-total` | `sub_total` |

> [!WARNING] 注意
> `base`、`price`、`sum` のように、Excel の関数と同じ名前は付けないでください。名前は付きますが、`=base*2` のような式が `#VALUE!` になり、ログには残りません。`unit_price` のように `_` でつなぐと、ぶつかりません。

## 別のシートから使う {#other-sheet}

名前は、シートごとに付きます。別のシートのセルを指すときは、シートの名前を前に付けます。

```xml
<td type="formula">='作業一覧'!total_hours</td>
```

別のシートになら、同じ名前を付けられます。同じシートに同じ名前を2回書くと、2回目は付けずに、ログに残します。

## コンポーネントで使う {#component}

[コンポーネント](/components)の中に書いた名前も、そのままセルに付きます。

同じコンポーネントを1枚のシートで2回使うと、同じ名前がぶつかります。そのときは、使う側から名前を渡します。

```xml
<items-totals total_name="item_total" />
<items-totals total_name="option_total" />
```

コンポーネントでは、`name="{{ total_name }}"` で受け取ります。
