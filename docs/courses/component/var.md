# \<var> の値を外部から受け取れるようにする

コンポーネントの `<var>` の `value` に、外部の `<var>` の名前と、それがないときの値を、カンマで並べて書きます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <!-- 外部に list-accent があればその色、なければ #E2EEDA -->
    <var name="--accent" value="--list-accent, #E2EEDA"/>
    <!-- 色だけなので、外部からは変えられない -->
    <var name="--sub" value="#CFCCC2"/>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" class="bg-[--accent]">cell1</cell>
    <cell address="A2" class="bg-[--sub]">cell2</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
    <!-- A1 の背景が #FBEBD3 になる。この行がなければ #E2EEDA -->
    <var name="--list-accent" value="#FBEBD3"/>
    <!-- 失敗する例。A1 の背景は変わらない。
         accent は、list-sheet.xml の中だけの名前 -->
    <var name="--accent" value="#DDE7F3"/>
    <!-- 失敗する例。A2 の背景は #CFCCC2 のまま。
         list-sheet.xml の sub は、外部の名前を見ない -->
    <var name="--sub" value="#DDE7F3"/>
  </head>
  <list-sheet title="sheet1"/>
</book>
```

- 使う側で書くのは、`value` に並べた `--list-accent` です。`name` の `--accent` ではありません。どちらの失敗も、ログには残りません。
- 左から順に見て、最初に使えるものを使います。
- コンポーネントが重なっているときは、すぐ外側のコンポーネントから順に探し、最後に `<book>` を見ます。

詳しくは、[`<var>`](/tags/var#component)を参照してください。
