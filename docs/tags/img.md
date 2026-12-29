# \<img>

画像です。セルの中か、`<sheet>` の中に書きます。

```xml
<td><img src="photo.png" height="2"/></td>
<img address="E1" src="logo.png" width="3"/>
```

| 属性 | 決めること |
|---|---|
| [`src`](/attributes/src) | 画像のファイルの場所。省略できません |
| [`address`](/attributes/address#place) | 置く場所。セルの中に書くときは要りません |
| `width`、`height` | 幅と高さ（cm）。片方だけ書くと、縦横の比を保ちます |

- セルの上に重ねて置きます。Excel の「セルに配置」ではありません。
- 列の幅は広がりません。
- 余白が欲しいときは、`h-65` のように、画像より大きい高さをセルに付けます。
- 文字と同じセルに書くと、重なります。`class="align-bottom h-80"` や `class="text-right"` で、文字をよけます。
- [フィルター](/tags/tr#filter)で行を隠すと、セルの中に書いた画像も隠れます。
- 元のファイルのままブックに入ります。大きい写真は、先に縮小しておきます。
