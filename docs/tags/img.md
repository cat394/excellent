# \<img>

画像を置きます。`<sheet>` に直接書くか、`<cell>`、`<th>`、`<td>` の中に書きます。

```xml
<sheet name="sheet1">
  <!-- シートに直接 -->
  <img address="E1" src="image1.png" width="3"/>
  <!-- セルの中 -->
  <cell address="A1"><img src="image1.png" height="2"/></cell>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| [`src`](/attributes/src) | 画像のファイル | [パス](/attributes/src) | はい | `images/logo.png` |
| [`address`](/attributes/address#place) | 左上を合わせるセル | [セルの番地](/attributes/values#cell)、[最終行からの番地](/attributes/address#below) | 場合による | `A1`、`A+2` |
| `width` | 幅 | [数](/attributes/values#number)（cm） | いいえ | `3` |
| `height` | 高さ | [数](/attributes/values#number)（cm） | いいえ | `1.5` |

`address` は、シートに直接書くときに必須です。

## メモ

- `width` と `height` の片方だけを書くと、縦横の比を保ちます。両方書くと、比を変えてその大きさにします。両方なければ、元の大きさです。
- セルの中に書くと、行の高さが画像に合わせて広がります（409ポイントまで）。`rowspan` のセルでは広がりません。列の幅は、いつも広がりません。
- セルの上に重ねて置きます。Excel の「セルに配置」ではありません。文字と同じセルに書くと、重なります。`class="align-bottom h-80"` や `class="text-right"` で、文字をよけます。
- 余白が欲しいときは、`h-65` のように、画像より大きい高さをセルに付けます。
- [フィルター](/tags/tr#filter)で行を隠すと、セルの中に書いた画像も隠れます。
- 画像の場所を、属性や YAML で渡すときは、`<param type="path">` で受け取ります。[`src`](/attributes/src#path) を参照してください。
- 元のファイルのままブックに入ります。大きい写真は、先に縮小しておきます。
- ファイルが見つからないとき、`width` や `height` が数でないときは、画像を置かずにログに残します。

## 例

```xml
<sheet name="sheet1">
  <table address="A1">
    <tr>
      <td>cell1</td>
      <!-- セルの中に置く。行の高さが広がる -->
      <td><img src="images/image1.png" height="2"/></td>
    </tr>
  </table>
  <!-- シートに直接置く。行の高さは変わらない -->
  <img address="E1" src="images/image2.png" width="3"/>
</sheet>
```
