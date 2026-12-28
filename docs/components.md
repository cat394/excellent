# コンポーネント（import）

同じ形のシートや行を、別のファイルに分けて、タグとして何度も使えます。分けたファイルを、**コンポーネント**と呼びます。

初めてのときは、先に[チュートリアルの上級](/guide/advanced/06-title)を試すと、このページが読みやすくなります。

## まず動かす {#start}

「売上」と「経費」の、同じ形の2つのシートを作ります。新しいフォルダーに、次のように3つのファイルを置きます。

```text
練習
├─ 報告.yaml          ← 「ブックを作る」で選ぶ
├─ 報告.xml
└─ components
   └─ price-sheet.xml
```

```yaml
# 報告.yaml
template: 報告.xml
sales_items:
  - name: 部品A
    price: 3600
  - name: 部品B
    price: 4000
cost_items:
  - name: 交通費
    price: 1200
```

```xml
<!-- 報告.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
  </head>
  <price-sheet title="売上" items="{{ sales_items }}" />
  <price-sheet title="経費" items="{{ cost_items }}" note="税込" />
</book>
```

```xml
<!-- components/price-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <param name="note" value="" />
    <param name="items" type="list" />
    <class name="t-head" value="font-bold bg-[#E2EEDA]" />
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" class="font-bold text-14">{{ title }}</cell>
    <table address="A3" class="border">
      <tr class="t-head"><th class="w-16">名前</th><th>金額</th></tr>
      {{#each items as item}}
      <tr>
        <td>{{ item.name }}</td>
        <td type="number" format="#,##0">{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A+2">※ {{ note }}</cell>{{/if}}
  </sheet>
</component>
```

`報告.yaml` を選ぶと、「売上」と「経費」の2つのシートができます。「経費」の表の下には、「※ 税込」と出ます。

表の形や色を変えるときは、`price-sheet.xml` を直すだけです。両方のシートが変わります。

## 作り方と使い方 {#basic}

コンポーネントのファイルは、全体を `<component>` で囲みます。中には、シート、表、行、セルなど、分けたいものを書きます。

使う側のファイルでは、`<head>` に `<import>` を書きます。

- `name`：使うときのタグの名前です。`price-sheet` のように、`-` を入れて付けます。
- `src`：コンポーネントのファイルの場所です。

`<import>` は、`<book>` のすぐ下の `<head>` にも、`<component>` のすぐ下の `<head>` にも書けます。コンポーネントの中で、別のコンポーネントを使えます。

## 値を渡す {#attributes}

渡す値は、タグの属性に書きます。コンポーネントの中では、属性の名前を `{{ }}` に書いて使います。

**コンポーネントの中で使えるのは、属性で渡した値だけです。** YAML の値を使うときも、属性で渡します。

| 渡すもの | 書き方 |
|---|---|
| 文字 | `title="売上"` |
| YAML の値 | `title="{{ company }}"` |
| 文字と混ぜる | `text="{{ company }} 御中"` |
| 式 | `address="A{{ items.length + 5 }}"` |
| リストやまとまり | `items="{{ items }}"` |

- リストやまとまりを渡すときは、`{{ 名前 }}` だけを書きます。
- 式の中の文字は、`'…'` で囲みます。`"` は、属性の終わりになるためです。
- `{{#if}}`、`{{#each}}`、`{{const}}` は、コンポーネントの属性には書けません。

### リストを直接書く {#list}

`<param>` を `type="list"` にしておくと、属性にカンマ区切りで書けます。

```xml
<tag-list tags="未着手, 対応中, 完了" />
```

- 項目の前後のスペースは取り除きます。項目の中に、カンマは使えません。
- `tags=""` は、空のリストです。
- `a, , b` のように空の項目があるときや、最後にカンマがあるときは、ブックを作りません。
- `type="list"` でなければ、カンマも文字のまま渡ります。

## 渡す値を決めておく（param） {#param}

コンポーネントの `<head>` に、受け取る値を `<param>` で並べます。

```xml
<component>
  <head>
    <param name="title" />
    <param name="note" value="" />
    <param name="items" type="list" />
  </head>
  …
</component>
```

書かなくても、値は渡せます。書いておくと、渡し忘れや打ち間違いがログに残ります。`value` のあるものは、渡さなくてもかまいません。

`type` と `value` の書き方は、[値の宣言](/template/param)と同じです。

## 中身を渡す（slot） {#slot}

タグの中に書いたものは、コンポーネントの `<slot />` の所に入ります。会社のシートの上の部分のように、共通の形だけをコンポーネントにして、中身を書き分けるときに使います。

```yaml
# 作業報告.yaml
template: 作業報告.xml
tasks:
  - date: 2027-01-12
    name: 設計
  - date: 2027-01-13
    name: 実装
```

```xml
<!-- 作業報告.xml -->
<book>
  <head>
    <import name="company-sheet" src="components/company-sheet.xml" />
  </head>
  <company-sheet title="作業報告">
    <table address="A+2" class="border">
      {{#each tasks as task}}
      <tr>
        <td type="date" class="w-12">{{ task.date }}</td>
        <td class="w-20">{{ task.name }}</td>
      </tr>
      {{/each}}
    </table>
  </company-sheet>
</book>
```

```xml
<!-- components/company-sheet.xml -->
<component>
  <head>
    <param name="title" />
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" class="font-bold text-16">株式会社A　{{ title }}</cell>
    <table address="E1" class="border text-center">
      <tr><td>承認</td><td>担当</td></tr>
      <tr class="h-40"><td/><td/></tr>
    </table>
    <slot />
  </sheet>
</component>
```

`作業報告.yaml` を選ぶと、会社の名前と承認欄のあるシートができます。その A3 から、作業の表が入ります。

中身の場所は、`address="A+2"` で書くと便利です。コンポーネントの上の部分が何行あるかを、知らなくて済みます。

### 中身で使える値 {#slot-scope}

中身では、**中身を書いたファイル**の値を使います。上の例では、`作業報告.xml` です。

- YAML の値、`{{#each}}` で付けた名前、`<class>` などの名前を、ふつうに使えます。
- コンポーネントに渡した属性（`title`）や、コンポーネントの `<class>` は、使えません。

### `<slot />` を書く所 {#slot-place}

- コンポーネントの中の、どこにでも書けます。`<table>` の中に書けば、中身の `<tr>` が入ります。
- 2つ書くと、中身は2か所に出ます。
- 中身を書かなければ、何も出ません。
- `<slot />` がなければ、中身は使いません。

受け取った中身を、中で使う別のコンポーネントへそのまま渡すときは、その中身に `<slot />` を書きます（`<task-rows><slot /></task-rows>`）。

## コンポーネントの中だけの名前 {#scope}

コンポーネントの `<head>` には、[`<class>`、`<var>`](/xml/class#alias)、[`<rule>`](/xml/rule)、[`<condition>`](/xml/condition) も書けます。

- 使えるのは、そのコンポーネントの中だけです。中で使った、別のコンポーネントには届きません。
- `<book>` に同じ名前があれば、コンポーネントのほうを使います。

## テーマの色を変えられるようにする（default） {#var-default}

コンポーネントの `<var>` に、`value` の代わりに `default` を書くと、使う人が値を変えられます。

```xml
<!-- components/price-sheet.xml -->
<component>
  <head>
    <var name="--accent" default="#E2EEDA" />
    <var name="--line" value="#BFBFBF" />
  </head>
  …
</component>
```

使う人が `<book>` に同じ名前の `<var>` を書くと、その値になります。

```xml
<!-- 使う人の見積書.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
    <var name="--accent" value="#DDEBF7" />
  </head>
  …
</book>
```

`--accent` は、`<book>` に書いた青になります。`--line` は `value` で書いてあるので、`<book>` に同じ名前があっても変わりません。

| コンポーネントの書き方 | `<book>` に同じ名前があるとき | ないとき |
|---|---|---|
| `value="…"` | コンポーネントの値 | コンポーネントの値 |
| `default="…"` | `<book>` の値 | `default` の値 |

- いくつものコンポーネントが、同じ名前を `default` で持っていれば、`<book>` の1行でまとめて変わります。
- `value` と `default` は、どちらか1つだけを書きます。両方書いたときは、`value` を使います。
- `<book>` の `<var>` には、`value` を書きます。

変えてほしい変数の名前は、ファイルの先頭のコメントに並べておくと、使う人に伝わります。

## パスの基準 {#paths}

画像やコンポーネントの場所は、**それを書いたファイルのフォルダー**から見て書きます。コンポーネントをどこから使っても、読む場所は変わりません。

| 書く場所 | 基準になるファイル |
|---|---|
| `<import src>` | `<import>` を書いたファイル |
| `<img src>` | `<img>` を書いたファイル |
| YAML の `template` | YAML のファイル |
| `<param type="path">` の値 | 値を書いたファイル。YAML の値は YAML、`value` は `<param>` を書いたファイル |

### 画像の場所を渡す {#path-param}

使う側から画像の場所を渡すときは、受け取る `<param>` に `type="path"` を書きます。渡した側のファイルから見た場所として読みます。

```xml
<!-- root/template.xml -->
<company-header logo="images/logo.png" />
```

```xml
<!-- root/components/others/company-header.xml -->
<component>
  <head>
    <param name="logo" type="path" />
  </head>
  <img address="B2" src="{{ logo }}" />
  <img address="E2" src="stamp.png" />
</component>
```

| 書いたもの | 読むファイル |
|---|---|
| `src="{{ logo }}"` | `root/images/logo.png` |
| `src="stamp.png"` | `root/components/others/stamp.png` |

> [!IMPORTANT] 注意
> `type="path"` を書かないと、ただの文字として渡ります。その画像は、一番上のテンプレートのフォルダーから探します。
