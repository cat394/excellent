# コンポーネント（import）

シートや行を別のファイルに分け、タグとして使えます。

## まず動かす {#start}

「売上」と「経費」の、同じ形の2つのシートを作る例です。新しいフォルダーに、次のように3つのファイルを置きます。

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
    <param name="title" />                    <!-- 使う側から受け取る値 -->
    <param name="note" value="" />            <!-- 渡さなければ空 -->
    <param name="items" type="list" />
    <class name="t-head" value="font-bold bg-[#FCE4D6]" />   <!-- このコンポーネントの中だけ -->
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" class="font-bold text-14">{{ title }}</cell>
    <table address="A3" class="border">
      <tr class="t-head"><th class="w-16">名前</th><th>金額</th></tr>
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td type="number" format="#,##0">{{ item.price }}</td></tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A+2">※ {{ note }}</cell>{{/if}}
  </sheet>
</component>
```

`報告.xlsx` に、2行の表の「売上」シートと、1行の表の下に「※ 税込」と出る「経費」シートができます。表の形や色を変えるときは、`price-sheet.xml` を1か所直すだけで、両方のシートが変わります。

## 決まり

- `name` にはハイフンを入れます。属性には、ふつうのタグと同じように `{{ }}` を書けます。式や、文字と混ぜた書き方も使えます（`address="A{{ items.length + 5 }}"`、`text="{{ company }} 御中"`）。
  - リストやまとまりを渡すときは、`items="{{ items }}"` のように `{{ 名前 }}` だけを書きます。
  - 式の中の文字は `'…'` で囲みます（`"` は属性の終わりになるため）。
  - `{{#if}}`、`{{#each}}`、`{{const}}` は、コンポーネントの属性には書けません。
- コンポーネントの `<param type="list">` には、リストをカンマ区切りで属性に直接書けます（`<tag-list tags="未着手, 対応中, 完了" />`）。
  - 項目の前後のスペースは取ります。項目にカンマは書けません。
  - 空の文字（`tags=""`）は空のリストです。空の項目（`a, , b` や最後のカンマ）があるときは中止します。
  - `type="list"` でない属性や、`<param>` を書いていないコンポーネントでは、カンマも文字のまま渡ります。
- 中で使えるのは、属性で渡した値だけです。`<param>` を書かなくても、渡した値は `{{ }}` で使えます。`<param>` を書くと、渡し忘れや打ち間違いがログに残ります。コンポーネントの中で、さらにコンポーネントも使えます。
- コンポーネントの `<head>` の `<class>`、`<var>`、`<rule>`、`<condition>` は、そのコンポーネントの中だけで使え、`<book>` の同じ名前より優先されます。中で使ったコンポーネントには届きません。

## 中身を渡す（slot）

コンポーネントのタグの中に書いたものは、コンポーネントの `<slot />` の所に入ります。共通の形（会社のシートの上の部分や、表の枠）をコンポーネントにして、中身だけを書き分けるときに使います。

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
      <tr><td type="date" class="w-12">{{ task.date }}</td><td class="w-20">{{ task.name }}</td></tr>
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
    <table address="E1" class="border text-center">     <!-- 承認欄 -->
      <tr><td>承認</td><td>担当</td></tr>
      <tr class="h-40"><td/><td/></tr>
    </table>
    <slot />                                            <!-- ここに中身が入る -->
  </sheet>
</component>
```

`作業報告.yaml` を選ぶと、会社の名前と承認欄のあるシートの A3 から、作業の表が入ります。

- 中身には、**中身を書いたファイル**の値とクラスを使います（YAML の値、`{{#each}}` で付けた名前、`<class>`・`<var>`・`<rule>`・`<condition>`）。コンポーネントの属性（上の `title`）と、コンポーネントの `<class>` は、中身には届きません。
- 中身のセルの番地は、ふつうに書きます。コンポーネントの上の部分の下に置くなら、`address="A+2"` が便利です（上の部分が何行あるかを知らなくて済みます）。
- `<slot />` は、コンポーネントの中のどこにでも書けます。`<table>` の中に書けば、中身の `<tr>` が入ります。
- 中身を書かなければ、`<slot />` の所には何も出ません。`<slot />` を2つ書くと、中身は2か所に出ます。
- コンポーネントに `<slot />` がないときは、中身は使いません。
- コンポーネントの中で使うコンポーネントにも、中身を渡せます。受け取った中身をそのまま渡すときは、中身に `<slot />` を書きます（`<task-rows><slot /></task-rows>`）。

## テーマの色を変えられるようにする（var の default） {#var-default}

コンポーネントの `<var>` に `value` の代わりに `default` を書くと、**使う人が `<book>` で同じ名前の `<var>` を書いたときは、その値**になります。書かなければ `default` の値です。CSS の `var(--accent, #ED7D31)` と同じ考え方です。

```xml
<!-- components/price-sheet.xml -->
<head>
  <var name="--accent" default="#ED7D31" />   <!-- 使う人が変えられる -->
  <var name="--line" value="#BFBFBF" />       <!-- 変えられない -->
</head>
<th class="bg-[--accent]">品名</th>
```

```xml
<!-- 使う人の見積書.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
    <var name="--accent" value="#1F4E79" />   <!-- テーマを青にする -->
  </head>
  …
</book>
```

| コンポーネントの書き方 | `<book>` に同じ名前があるとき | ないとき |
|---|---|---|
| `value="…"` | コンポーネントの値 | コンポーネントの値 |
| `default="…"` | `<book>` の値 | `default` の値 |

- 中で使ったコンポーネントも同じ名前を `default` で持っていれば、`<book>` の1行でまとめて変わります。
- `value` と `default` は、どちらか1つだけ書きます（両方書いたときは `value` を使います）。`<book>` の `<var>` には `value` を書きます。

> [!TIP]
> コンポーネントで使う人に変えてほしい変数は、ファイルの先頭のコメントに名前を並べておくと親切です。

## パスの基準 {#paths}

パスは、**それを書いたファイルのフォルダー**が基準です。コンポーネントをどこから使っても、書いたときの場所のまま読みます。

| 書く場所 | 基準 |
|---|---|
| `<import src>` | `<import>` を書いたファイル |
| `<img src>` | `<img>` を書いたファイル（コンポーネントの中なら、そのコンポーネントのファイル） |
| YAML の `template` | YAML のファイル |
| `<param type="path">` の値 | 値を書いたファイル（YAMLの値は YAML、`value` は `<param>` を書いたファイル） |

コンポーネントに画像のパスを渡すときは、受け取る `<param>` に `type="path"` を書きます。渡した側のファイルを基準にした場所に直してから、コンポーネントに渡します。

```xml
<!-- root/template.xml -->
<company-header logo="images/logo.png" />          <!-- root/images/logo.png -->

<!-- root/components/others/company-header.xml -->
<component>
  <head>
    <param name="logo" type="path" />
  </head>
  <img address="B2" src="{{ logo }}" />               <!-- root/images/logo.png -->
  <img address="E2" src="stamp.png" />                <!-- root/components/others/stamp.png -->
</component>
```

> [!IMPORTANT]
> `type="path"` を書かずにパスを渡すと、ただの文字として渡ります。その `<img>` は、一番上のテンプレートのフォルダーを基準に探します。
