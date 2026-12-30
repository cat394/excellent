# \<head>

設定を書く所です。`<book>`、`<component>`、`<sheet>` の中に書きます。親によって、書けるタグが変わります。

```xml
<!-- book.xml -->
<book>
  <head>…</head>
  <sheet name="sheet1">
    <head>…</head>
    …
  </sheet>
</book>

<!-- 別のファイル: components/list-sheet.xml -->
<component>
  <head>…</head>
  …
</component>
```

## 属性

ありません。

## 許可する内容

`<book>` と `<component>` の中：

- 0個以上の [`<class>`](/tags/class)、[`<var>`](/tags/var)、[`<rule>`](/tags/rule)、[`<condition>`](/tags/condition)、[`<import>`](/tags/import)、[`<param>`](/tags/param)

`<sheet>` の中：

- 0個以上の [`<column>`](/tags/column)、[`<row>`](/tags/row)
- 1つの [`<freeze>`](/tags/freeze)（省略可）
- 1つの [`<print>`](/tags/print)（省略可）

## メモ

- 書けないタグは、使わずにログに残します。
- `<class>`、`<var>`、`<rule>`、`<condition>` は、同じ名前が2つあると、後に書いたほうを使い、ログに残します。

### 使える範囲 {#scope}

| 書く所 | `<class>`、`<var>`、`<rule>`、`<condition>` を使える範囲 |
|---|---|
| `<book>` の `<head>` | ブック全体。コンポーネントの中でも使える |
| `<component>` の `<head>` | そのコンポーネントの中だけ。中で使った別のコンポーネントには届かない |

- 両方に同じ名前があると、コンポーネントのほうを使います。
- [`<import>`](/tags/import) は、書いたファイルの中だけで使えます。`<book>` に書いても、コンポーネントの中には届きません。
- 「XMLを作る」で保存した XML では、コンポーネントの `<rule>` と `<condition>` は `<book>` の `<head>` に移り、`rule1@1` のような名前になります。

## 例

```xml
<book>
  <head>
    <!-- ブック全体で使う設定 -->
    <class name="t-head" value="font-bold border" />
  </head>
  <sheet name="sheet1">
    <head>
      <!-- このシートの設定 -->
      <column address="A" width="14"/>
      <freeze address="A2"/>
    </head>
    <cell address="A1" class="t-head">cell1</cell>
  </sheet>
</book>
```
