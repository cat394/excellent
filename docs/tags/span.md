# \<span>

セルの文字の一部だけ、見た目を変えます。`<cell>`、`<th>`、`<td>` の中に書きます。

```xml
<sheet name="sheet1">
  <cell address="A1">
    cell1 <span class="font-bold">bold</span>
  </cell>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| `class` | この文字だけの見た目 | [文字のクラス](/attributes/class#text) | はい | `font-bold` |

## 許可する内容

- 文字
- 0個以上の [`<br>`](/tags/br)、`<span>`

## メモ

- セルのクラスより優先します。入れ子にすると、内側を優先します。
- 文字のクラスのほか（`bg-[…]` など）は、無視します。
- 前後の空白や改行は、HTML と同じく、スペース1つになります。
- 数値、日付、式のセルでは、見た目が変わりません。Excel が、文字の一部の書式に対応しているのは、文字のセルだけだからです。数字だけの文字に使うときは、セルに `type="text"` を書きます。

## 例

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr>
      <!-- 太字の中の red だけ、赤くする -->
      <td>
        <span class="font-bold">
          bold <span class="text-[#C00000]">red</span>
        </span>
      </td>
      <!-- 数字だけの文字 -->
      <td type="text">10<span class="font-bold">20</span></td>
    </tr>
  </table>
</sheet>
```
