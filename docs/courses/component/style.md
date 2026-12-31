# コンポーネント内だけの \<class> と \<var> を作る

コンポーネントの `<head>` に書いた `<class>` と `<var>` は、そのファイルの中だけで使えます。

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <var name="--main" value="#FBEBD3"/>
    <var name="--sub" value="#8A4B12"/>
    <class name="t-list" value="text-center text-[--sub]"/>
  </head>
  <sheet name="{{ title }}">
    <!-- 茶色の文字の、真ん中ぞろえ -->
    <cell address="A1" class="t-list">cell1</cell>
    <!-- book.xml の t-head の太字。
         背景は、このファイルで決めたうすい茶色 -->
    <cell address="A2" class="t-head">cell2</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
    <var name="--main" value="#E2EEDA"/>
    <class name="t-head" value="font-bold bg-[--main]"/>
  </head>
  <list-sheet title="sheet1"/>
  <sheet name="sheet2">
    <!-- 太字。背景は、book.xml で決めたうすい緑 -->
    <cell address="A1" class="t-head">cell3</cell>
  </sheet>
</book>
```

- `<book>` と同じ名前があるときは、コンポーネントのほうを使います。
- `<book>` の `<class>` の中の `[--main]` も、コンポーネントの `--main` になります。

詳しくは、[スコープ](/scope)を参照してください。

## 注意事項 {#notes}

コンポーネントの `<class>` と `<var>` を、`book.xml` で使うことはできません。見た目が付かず、ログに残ります。

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
  </head>
  <sheet name="sheet1">
    <!-- t-list も sub も、list-sheet.xml の中だけの名前 -->
    <cell address="A1" class="t-list">cell1</cell>
    <cell address="A2" class="text-[--sub]">cell2</cell>
  </sheet>
</book>
```

```text
対応していないクラスです: t-list
変数「--sub」は<var>で定義されていません: text-[--sub]
```

`<class>` と `<var>` の `value` に、`{{ }}` は書けません。
