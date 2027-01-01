# import

`{{import 'ファイル'}}` は、[コンポーネント](/tags/component)のファイルを読み込み、タグとして使えるようにします。ファイルの名前が、タグの名前になります。

```xml
<book>
  {{import 'components/list-sheet.xml'}}

  <list-sheet title="sheet1" />
</book>
```

- `<book>` か `<component>` のすぐ中の、一番初めに書きます。`<head>` よりも前です。[`{{param}}`](/template/param) とは、どちらを先に書いてもかまいません。
- [ファイルの場所](/attributes/src)は、`{{import}}` を書いたファイルのフォルダーから見ます。`'…'` か `"…"` で囲みます。

## 別の名前を付ける {#name}

`{{import 名前 from 'ファイル'}}` と書くと、タグの名前を変えられます。同じ名前のファイルを、2つ読み込むときに使います。

```xml
<book>
  {{import 'components/list-sheet.xml'}}
  {{import other-sheet from 'other/list-sheet.xml'}}

  <list-sheet title="sheet1" />
  <other-sheet title="sheet2" />
</book>
```

- 同じコンポーネントが別々の名前で呼ばれると分かりにくいので、ふつうはファイルの名前のまま使います。

## メモ

- タグの名前には、`-` を入れます。`<table>` のような、もとからあるタグと見分けるためです。使えるのは、半角の英数字と `-`、`_` で、英字で始めます。
- [スコープ](/scope)は、書いたファイルの中です。コンポーネントの中で別のコンポーネントを使うときは、そのコンポーネントのファイルにも書きます。
- 書く所や形が違うとき、タグの名前に `-` がないとき、同じ名前が2つあるとき、ファイルが見つからないときは、ブックを作らずに中止します。`{{import}}` のないコンポーネントを使ったときも同じです。

## 例

```xml
<!-- components/list-sheet.xml -->
<component>
  <!-- list-sheet.xml と同じフォルダーにある -->
  {{import 'list-row.xml'}}
  {{param title: string}}

  <sheet name="{{ title }}">
    <table address="A1">
      <list-row name="item1" />
      <list-row name="item2" />
    </table>
  </sheet>
</component>
```
