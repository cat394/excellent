# \<print>

印刷の設定をします。Excel の「ページ設定」と同じです。`<sheet>` の `<head>` に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print orientation="landscape" paper="a4" fit-width="1">
      <footer>
        <center><pagenumber/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```

## 属性

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| `orientation` | 縦、横 | `portrait`、`landscape` | いいえ | |
| `paper` | 用紙。`b4` と `b5` は JIS | `a3`、`a4`、`a5`、`b4`、`b5`、`letter`、`legal` | いいえ | |
| `fit-width` | 横を、何ページに収めるか | 1以上の[整数](/attributes/values#number) | いいえ | `1` |
| `fit-height` | 縦を、何ページに収めるか | 1以上の[整数](/attributes/values#number) | いいえ | `1` |
| `scale` | 拡大・縮小（%） | 10から400の[整数](/attributes/values#number) | いいえ | `80` |
| `area` | 印刷する範囲 | [範囲](/attributes/values#range) | いいえ | `A1:F40` |
| `title-rows` | どのページにも出す行 | [行の番地](/attributes/values#row) | いいえ | `1:3` |
| `title-columns` | どのページにも出す列 | [列の番地](/attributes/values#column) | いいえ | `A:B` |
| `center` | ページの中央に置く。両方はスペースで区切る | `horizontal`、`vertical` | いいえ | |
| `margin-top`、`margin-bottom` | 上、下の余白 | 0以上の[数](/attributes/values#number)（cm） | いいえ | `1.5` |
| `margin-left`、`margin-right` | 左、右の余白 | 0以上の[数](/attributes/values#number)（cm） | いいえ | `1` |
| `margin-header` | 紙の上の端から、ヘッダーまで | 0以上の[数](/attributes/values#number)（cm） | いいえ | `0.8` |
| `margin-footer` | 紙の下の端から、フッターまで | 0以上の[数](/attributes/values#number)（cm） | いいえ | `0.8` |

書かないものは、Excel の初めの設定のままです。

## 許可する内容

- 1つの [`<header>`](/tags/header)（省略可）
- 1つの [`<footer>`](/tags/footer)（省略可）

## メモ

- `fit-width` と `fit-height` の片方だけを書くと、もう片方は自動です。一覧表には `fit-width="1"`、1枚に収めるものには `fit-width="1" fit-height="1"` が向いています。
- `scale` は、`fit-width` や `fit-height` と一緒に書けません。Excel でも、どちらか一方を選ぶためです。
- 改ページは、`<print>` ではなく、行やセルのクラス [`break-before-page`](/attributes/class#break) で入れます。
- 値に1つでも誤りがあると、その `<print>` の設定を全部使わずに、ログに残します。
- プリンターが用紙に対応していないときも、ログに残します。

## 例

```xml
<sheet name="sheet1">
  <head>
    <!-- 横向きの A4 で、幅を1ページに収め、1行目をどのページにも出す -->
    <print orientation="landscape" paper="a4"
           fit-width="1" title-rows="1:1" center="horizontal"
           margin-left="1" margin-right="1">
      <header>
        <right><printdate/></right>
      </header>
      <footer>
        <center><pagenumber/> / <pagecount/></center>
      </footer>
    </print>
  </head>
  <table address="A1">
    <tr><th>header1</th><th>header2</th></tr>
    <tr><td>cell1</td><td>cell2</td></tr>
  </table>
</sheet>
```
