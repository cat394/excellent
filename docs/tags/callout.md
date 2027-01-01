# \<callout>

吹き出しを置き、しっぽでセルを指します。セルの値を変えずに、コメントを付けるときに使います。`<sheet>` に直接書きます。

```xml
<sheet name="sheet1">
  <cell address="A1">cell1</cell>
  <callout to="A1">comment1</callout>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| `to` | しっぽで指すセル | [セルの番地](/attributes/values#cell) | はい |
| `position` | セルのどちら側に置くか。書かなければ `right` | `right`、`left`、`top`、`bottom` | いいえ |
| `gap` | セルとの間。しっぽの長さになる。書かなければ 0.4 | [数](/attributes/values#number)（cm） | いいえ |
| [`address`](/attributes/address) | 左上を合わせるセル。書くと、`position` と `gap` は使わない | [セルの番地](/attributes/values#cell)、[最終行からの番地](/attributes/address#below) | いいえ |
| `max-width` | 一番広い幅。文字がこれより長いときだけ、折り返す | [数](/attributes/values#number)（cm） | いいえ |
| `width` | 幅。文字の長さに関係なく、この幅にする | [数](/attributes/values#number)（cm） | いいえ |
| `height` | 高さ | [数](/attributes/values#number)（cm） | いいえ |
| [`class`](#class) | 見た目 | クラス | いいえ |

## 使えるクラス {#class}

| クラス | 内容 |
|---|---|
| `bg-[…]` | 背景の[色](/attributes/values#color) |
| `border-[…]` | 線の[色](/attributes/values#color) |
| `border-none` | 線を消す |
| `text-left`、`text-center`、`text-right` | 文字の横の位置 |
| `align-top`、`align-middle`、`align-bottom` | 文字の縦の位置 |
| [文字のクラス](/attributes/class#text) | 太字、大きさ、色など |

ほかのクラスは無視します。

## 許可する内容

- 文字
- 0個以上の [`<br>`](/tags/br)

## メモ

- `max-width` も `width` も書かなければ、幅を文字に合わせます。折り返さないので、改行したい所に `<br/>` を書きます。
- 長さの違うコメントをいくつも置くときは、`max-width` を書きます。短いコメントは小さいままです。
- `width` を書くと、`max-width` は使いません。
- `height` を書かなければ、高さを文字に合わせます。
- いくつもの吹き出しを縦に揃えるときは、`address` に同じ列のセルを書きます。
- しっぽは、`to` のセルの縁の、吹き出しに一番近い所に届きます。結合したセルでは、結合した範囲の全体を指します。
- セルの上に重ねて置きます。行の高さと列の幅は変わりません。
- 色を書かなければ、Excel で図形を挿入したときの色になります。
- 1行目のセルに `position="top"` を書いたときのように、置く場所がシートの外になるときは、シートの端で止めます。
- `to` がセルの番地でないときは、吹き出しを置かずにログに残します。

## 例

```xml
<sheet name="sheet1">
  <cell address="C5">cell1</cell>
  <cell address="C9">cell2</cell>
  <!-- cell1 の上に、1.5cm離して置く -->
  <callout to="C5" position="top" gap="1.5">comment1</callout>
  <!-- 左上を F9 に合わせる -->
  <callout to="C9" address="F9" max-width="5" class="bg-[#FFF2CC] border-[#C00000] text-[#000000]">comment2</callout>
</sheet>
```
