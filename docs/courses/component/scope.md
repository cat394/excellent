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
    <!-- 失敗する例。空になり、ログに残る。
         text1 は、book.xml の変数 -->
    <cell address="A2">{{ text1 }}</cell>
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
    <!-- text1 も t-head も book.xml のものなので、使える -->
    <cell address="A1" class="t-head">{{ text1 }}</cell>
    <!-- 失敗する例。空になる。title は、slot-sheet.xml の値 -->
    <cell address="A2">{{ title }}</cell>
    <!-- 失敗する例。見た目は付かない。
         t-list は、slot-sheet.xml の名前 -->
    <cell address="A3" class="t-list">cell3</cell>
  </slot-sheet>
</book>
```

2つの失敗は、「ログ」シートに次のように残ります。

```text
「title」の値がないため、空にしました。
対応していないクラスです: t-list
```

詳しくは、[スコープ](/scope)を参照してください。
