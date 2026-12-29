# \<head>

設定を書く所です。`<book>`、`<sheet>`、`<component>` の中に書きます。

```xml
<book>
  <head>
    <class name="t-head" value="font-bold border" />
  </head>
  <sheet name="見積書">
    <head>
      <column address="A" width="14"/>
    </head>
    …
  </sheet>
</book>
```

| 書くタグ | `<book>` | `<component>` | `<sheet>` |
|---|---|---|---|
| [`<class>`](/tags/class)、[`<var>`](/tags/var) | ○ | ○ | |
| [`<rule>`](/tags/rule)、[`<condition>`](/tags/condition) | ○ | ○ | |
| [`<import>`](/tags/import)、[`<param>`](/tags/param) | ○ | ○ | |
| [`<column>`](/tags/column)、[`<row>`](/tags/row) | | | ○ |
| [`<freeze>`](/tags/freeze)、[`<print>`](/tags/print) | | | ○ |

## 使える範囲 {#scope}

`<book>` に書いた `<class>`、`<var>`、`<rule>`、`<condition>` は、ブック全体で使えます。`<component>` に書いたものは、そのコンポーネントの中だけで使えます。

- 同じ名前があれば、コンポーネントのほうを使います。
- コンポーネントの中で使った、別のコンポーネントには届きません。
- 「XMLを作る」で保存した XML では、コンポーネントの `<rule>` と `<condition>` は `<book>` の `<head>` に移り、`status@1` のような名前になります。
