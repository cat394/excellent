# コンポーネントのスコープ

`<book>` に書いた見た目と規則の名前は、コンポーネントの中でも使えます。値は、属性で渡したものだけを使えます。

| `<book>` のファイルにあるもの | コンポーネントの中 |
|---|---|
| `<class>`、`<var>`、`<rule>`、`<condition>` | 使える |
| YAML の値 | 使えない。[属性で渡す](/courses/component/attribute) |
| `{{const}}`、`{{#each}}` の名前 | 使えない。[属性で渡す](/courses/component/attribute) |
| `<import>` で読み込んだタグ | 使えない。[コンポーネントにも `<import>` を書く](/courses/component/nest) |

| コンポーネントのファイルにあるもの | `<book>` のファイル | 中で使う別のコンポーネント |
|---|---|---|
| `<class>`、`<rule>`、`<condition>` | 使えない | 使えない |
| `<var>` | 使えない | [`value` に名前を書いたもの](/courses/component/var)だけ使える |

```xml
<!-- components/list-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <!-- t-head は book.xml のもの。text は渡された値 -->
    <cell address="A1" class="t-head">{{ text }}</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/list-sheet.xml"/>
    <class name="t-head" value="font-bold"/>
  </head>
  {{const text1 = 'cell1'}}
  <!-- text1 は届かないので、属性で渡す -->
  <list-sheet title="sheet1" text="{{ text1 }}"/>
</book>
```

## \<slot/> の中身 {#slot}

`<slot/>` に入れる中身では、中身を書いたファイルの名前と値を使います。

```xml
<!-- components/slot-sheet.xml -->
<component>
  <head>
    <class name="t-list" value="text-center"/>
  </head>
  <sheet name="{{ title }}">
    <slot/>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/slot-sheet.xml"/>
    <class name="t-head" value="font-bold"/>
  </head>
  {{const text1 = 'cell1'}}
  <slot-sheet title="sheet1">
    <!-- text1 も t-head も、book.xml のもの -->
    <cell address="A1" class="t-head">{{ text1 }}</cell>
  </slot-sheet>
</book>
```

詳しくは、[スコープ](/scope)を参照してください。

## 注意事項 {#notes}

使えない名前を書いても、ブックは作ります。値は空になり、見た目は付きません。

```xml
<!-- components/list-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <!-- text1 は book.xml の変数なので、空になる -->
    <cell address="A1">{{ text1 }}</cell>
  </sheet>
</component>
```

```xml
<!-- book.xml -->
<book>
  <head>
    <import src="components/slot-sheet.xml"/>
  </head>
  <slot-sheet title="sheet1">
    <!-- title は slot-sheet.xml の値なので、空になる -->
    <cell address="A1">{{ title }}</cell>
    <!-- t-list は slot-sheet.xml の名前なので、見た目は付かない -->
    <cell address="A2" class="t-list">cell2</cell>
  </slot-sheet>
</book>
```

「ログ」シートには、次のように残ります。

```text
「text1」の値がないため、空にしました。
「title」の値がないため、空にしました。
対応していないクラスです: t-list
```
