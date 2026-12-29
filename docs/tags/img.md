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

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
| [`src`](/attributes/src) | パス | はい | 画像のファイルの場所。書いたファイルのフォルダーから見る |
| [`address`](/attributes/address#place) | `A1`、`A+2` | シートに直接書くとき | 左上を合わせるセル |
| `width` | 数（cm） | | 幅 |
| `height` | 数（cm） | | 高さ |

## メモ

- `width` と `height` の片方だけを書くと、縦横の比を保ちます。両方書くと、比を変えてその大きさにします。両方なければ、元の大きさです。
- セルの中に書くと、行の高さが画像に合わせて広がります（409ポイントまで）。`rowspan` のセルでは広がりません。列の幅は、いつも広がりません。
- セルの上に重ねて置きます。Excel の「セルに配置」ではありません。文字と同じセルに書くと、重なります。`class="align-bottom h-80"` や `class="text-right"` で、文字をよけます。
- 余白が欲しいときは、`h-65` のように、画像より大きい高さをセルに付けます。
- [フィルター](/tags/tr#filter)で行を隠すと、セルの中に書いた画像も隠れます。
- ファイルが見つからないとき、`width` や `height` が数でないときは、画像を置かずにログに残します。
- 元のファイルのままブックに入ります。大きい写真は、先に縮小しておきます。

## 例

行ごとに画像を並べます。`photo` は、`<param type="path">` で受け取った場所です（[`src`](/attributes/src#yaml)）。

```xml
<sheet name="sheet1">
  <head>
    <column address="B" width="20"/>
  </head>
  <table address="A1">
    {{#each items as item}}
    <tr><td>{{ item.name }}</td><td><img src="{{ item.photo }}" height="2"/></td></tr>
    {{/each}}
  </table>
</sheet>
```
