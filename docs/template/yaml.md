# YAMLファイル

変わる値を YAML に、形や色を XML に分けて書きます。値を入れて使う XML を、テンプレートと呼びます。

```yaml
# data1.yaml
template: book.xml
title: text1
items:
  - name: item1
    value: 10
  - name: item2
    value: 20
```

```xml
<!-- book.xml -->
<book>
  <sheet name="sheet1">
    <cell address="A1">{{ title }}</cell>
    <table address="A3">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.value }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

「ブックを作る」では、YAML のほうを選びます。ブックの名前は、YAML の名前と同じになります。`template` は必須です。YAML のフォルダーから見た場所を書きます。

## 書き方 {#syntax}

```yaml
template: book.xml   # 使うテンプレート
name1: item1         # キー: 値
object1:             # オブジェクト。{{ object1.name }}
  name: item1
  value: 10
items:               # 配列。{{#each items as item}}
  - name: item1
    tags:            # 値だけの配列。{{#each item.tags as tag}}
      - tag1
      - tag2
```

- `:` の後ろには、半角スペースを入れます。
- 同じ並びのキーは、同じ深さに字下げします。字下げは半角スペースだけで、タブは使えません。
- `#` の後ろはコメントです。値の後ろに書くときは、前に半角スペースを入れます。
- 値は文字として読みます。数値にしたいセルには、`type="number"` を付けます。
- `true` と `false` は真偽値です。Excel と同じく大文字と小文字を区別しないので、`TRUE` は `true` と同じです。文字の `TRUE` にしたいときは、`'TRUE'` と[囲みます](#quote)。
- 値の `&` や `<` は、そのまま書けます。
- 書き方に誤りがあると、ログに行の番号を残して中止します。

## 値を囲む {#quote}

`: ` や ` #` の入った値と、前後に空白のある値は、`"…"` か `'…'` で囲みます。

```yaml
name1: "item: 1"
```

- `"…"` の中の `"` は、`\"` と書きます。ほかの `\` は、そのまま残ります。
- `C:\work\` のように `\` で終わる値は、`"…"` で囲まないでください。最後の `\"` が、文字の `"` になってしまいます。囲まずに書くか、`'…'` で囲みます。

## 空の値 {#empty}

| 書き方 | 読み方 |
|---|---|
| `name1: ""` | 空の文字 |
| `items:` | 空の配列 |

オブジェクトや配列の項目の中では、`name:` とだけ書いても、空の文字になります。

## 何行もある値 {#multiline}

`|-` の次の行から、キーより深く字下げして書きます。改行も値に入り、`#` はコメントになりません。

```yaml
name1: |-
  text1
  text2
```

## 使えない書き方 {#unsupported}

- `[a, b]` や `{a: 1}` の形
- `|-` 以外の、何行もある値（`|` や `>`）
- 1つのファイルに、2つ以上の文書（先頭の `---` は書けます）
