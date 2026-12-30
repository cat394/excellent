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
  …
</sheet>
```

## 属性

どれも省略できます。書かないものは、Excel の初めの設定のままです。

| 属性 | 値 | 例 | 内容 |
|---|---|---|---|
| `orientation` | `portrait`、`landscape` | | 縦、横 |
| `paper` | `a3`、`a4`、`a5`、`b4`、`b5`、`letter`、`legal` | | 用紙。`b4` と `b5` は JIS |
| `fit-width` | 1以上の[整数](/attributes/values#number) | `1` | 横を、何ページに収めるか |
| `fit-height` | 1以上の[整数](/attributes/values#number) | `1` | 縦を、何ページに収めるか |
| `scale` | 10から400の[整数](/attributes/values#number) | `80` | 拡大・縮小（%） |
| `area` | [範囲](/attributes/values#range) | `A1:F40` | 印刷する範囲 |
| `title-rows` | [行の番地](/attributes/values#row) | `1:3` | どのページにも出す行 |
| `title-columns` | [列の番地](/attributes/values#column) | `A:B` | どのページにも出す列 |
| `center` | `horizontal`、`vertical` | | ページの中央に置く。両方はスペースで区切る |
| `margin-top`、`margin-bottom` | 0以上の[数](/attributes/values#number)（cm） | `1.5` | 上、下の余白 |
| `margin-left`、`margin-right` | 0以上の[数](/attributes/values#number)（cm） | `1` | 左、右の余白 |
| `margin-header` | 0以上の[数](/attributes/values#number)（cm） | `0.8` | 紙の上の端から、ヘッダーまで |
| `margin-footer` | 0以上の[数](/attributes/values#number)（cm） | `0.8` | 紙の下の端から、フッターまで |

## 許可する内容

- 1つの [`<header>`](/tags/header)（省略可）
- 1つの [`<footer>`](/tags/footer)（省略可）

## メモ

- `fit-width` と `fit-height` の片方だけを書くと、もう片方は自動です。一覧表には `fit-width="1"`、1枚に収めるものには `fit-width="1" fit-height="1"` が向いています。
- `scale` は、`fit-width` や `fit-height` と一緒に書けません。Excel でも、どちらか一方を選ぶためです。
- 値に1つでも誤りがあると、その `<print>` の設定を全部使わずに、ログに残します。
- プリンターが用紙に対応していないときも、ログに残します。
- 改ページは、`<print>` ではなく、行やセルのクラス [`break-before-page`](/attributes/class#break) で入れます。

## 例

```xml
<sheet name="sheet1">
  <head>
    <!-- 横向きの A4 で、幅を1ページに収め、1行目をどのページにも出す -->
    <print orientation="landscape" paper="a4" fit-width="1" title-rows="1:1"
           center="horizontal" margin-left="1" margin-right="1">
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
    {{#each items as item}}
    <tr><td>{{ item.name }}</td><td>{{ item.value }}</td></tr>
    {{/each}}
  </table>
</sheet>
```
