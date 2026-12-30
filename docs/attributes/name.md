# name

セルや表に名前を付けて、式から名前で指します。Excel の「名前ボックス」で付ける名前と同じです。

```xml
<sheet name="sheet1">
  <!-- 下のセルの名前も使える -->
  <cell address="A1" type="formula">=total</cell>
  <table address="A3">
    <tr><td type="number">10</td></tr>
    <tr><td type="number">20</td></tr>
    <tr><td type="formula" name="total">=SUM(A3:A4)</td></tr>
  </table>
</sheet>
```

| 書くタグ | 名前が付く所 |
|---|---|
| `<cell>`、`<th>`、`<td>` | そのセル。結合したセルでは、左上のセル |
| `<table>` | 表の全体。[グラフ](/tags/chart)の `data` に使える |

## 使えない名前 {#rules}

| 使えないもの | 例 |
|---|---|
| 番地と同じ名前 | `tax1` |
| `R` と `C` | `R` |
| `-` の入った名前 | `sub-total`（`sub_total` は使える） |

使えない名前は、付けずにログに残します。

> [!WARNING] 注意
> `base`、`price`、`sum` のように、Excel の関数と同じ名前は避けます。名前は付きますが、`=base*2` のような式が `#VALUE!` になり、ログに残りません。`unit_price` のように `_` でつなぐと、ぶつかりません。

## メモ

- 名前のスコープは、書いたシートです。別のシートからは、`='sheet1'!total` と書きます。ほかの名前については、[スコープ](/scope)を参照してください。
- 同じコンポーネントを1枚のシートで2回使うときは、名前を属性で渡します（`name="{{ total_name }}"`）。
- 同じシートに同じ名前を2回書くと、2回目は付けずに、ログに残します。
