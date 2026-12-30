---
outline: 2
---

# 8. シートの形を分ける

この章では、シート全体の形をコンポーネントにして、「一週間の予定」で使います。できるブックは変わりません。

今の「一週間の予定」は、次の形をしています。

```xml
<sheet name="一週間の予定">
  <!-- 列の幅と、印刷の設定 -->
  <page-title text="一週間の予定" columns="2"/>
  <!-- 表 -->
</sheet>
```

`<sheet>` の中に `<page-title>` がある形は、どのシートも同じです。それに、シートの見出しと題名は同じ文字なのに、2か所に書いています。

この章が終わると、同じシートを、次のように書けるようになります。

```xml
<page-sheet title="一週間の予定" columns="2">
  <!-- 列の幅と、印刷の設定 -->
  <!-- 表 -->
</page-sheet>
```

見出しと題名は、`title` に1回書くだけです。

## シートのファイルを作る {#step1}

`components` フォルダーに、`page-sheet.xml` を作ります。

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml"/>
  </head>
  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```

題名は、前の章で作った `<page-title>` を使います。コンポーネントの中でも、別のコンポーネントを使えます。`src` には、この `page-sheet.xml` から見た場所を書くので、同じフォルダーにある `page-title.xml` は、ファイルの名前だけです。

`{{ title }}` は、シートの見出しと、題名の2か所で使いました。

## 中身を入れる所を作る {#slot}

列の幅と表は、シートごとに違うので、使う側に書きます。使う側に書いたものは、`page-sheet.xml` の `<slot/>` の所に入ります。

`page-title` は、`<page-title/>` と、1つのタグだけで書きました。中身を渡すときは、始まりのタグと終わりのタグで、中身を囲みます。

```xml
<page-sheet title="一週間の予定" columns="2">
  ここに書いたものが、<slot/> の所に入る
</page-sheet>
```

文字や数のように短い値は属性で渡し、表のようにタグで書くものは、囲んで渡します。

## 「一週間の予定」で使う {#step2}

`今日の献立.xml` の `<head>` に、`<import>` を足します。

```xml
<head>
  <import src="components/page-title.xml"/>
  <import src="components/page-sheet.xml"/> // [!code ++]
  <var name="--ink" value="#316745"/>
```

「一週間の予定」の `<sheet>` を、`<page-sheet>` に変えます。`<page-title>` は `page-sheet.xml` の中にあるので、消します。

```xml
<sheet name="一週間の予定"> // [!code --]
<page-sheet title="一週間の予定" columns="2"> // [!code ++]
  <head>
    <column address="A" width="16"/>
    <column address="B" width="30"/>
    <print paper="a4" fit-width="1" center="horizontal"/>
  </head>
  <page-title text="一週間の予定" columns="2"/> // [!code --]
  <table address="A3" class="t-table">
    <tr class="t-head">
      <th>日付</th><th>おかず</th>
    </tr>
    {{#each dates(start, end) as day}}
    <tr class="h-24 text-center">
      <td type="date" format="m/d([$-411]aaa)" condition="weekend">{{ day }}</td>
      <td condition="weekend">{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
    </tr>
    {{/each}}
  </table>
</sheet> // [!code --]
</page-sheet> // [!code ++]
```

「一週間の予定」に書いたものは、`page-sheet.xml` の次の所に入ります。

| 書いたもの | 入る所 |
|---|---|
| `title="一週間の予定"` | `<sheet name="{{ title }}">` と `text="{{ title }}"` |
| `columns="2"` | `columns="{{ columns }}"` |
| 囲んだ `<head>` と `<table>` | `<slot/>` |

作ってみると、「一週間の予定」は、前と同じです。

::: tip 囲んだ中では、YAML の値を使えます
`<page-sheet>` で囲んだ中の `start` や `plan` は、`今日の献立.xml` に書いているので、今までどおり YAML の値です。渡した値しか使えないのは、`page-sheet.xml` のファイルの中です。
:::

次は、[残りのシートもそろえます](/courses/basics-5/09-all)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-title.xml"/>
    <import src="components/page-sheet.xml"/>
    <var name="--ink" value="#316745"/>
    <var name="--main" value="#E2EEDA"/>
    <var name="--line" value="#CFCCC2"/>
    <class name="t-title" value="text-16 text-center align-middle h-45"/>
    <class name="t-table" value="align-middle border border-[--line]"/>
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]"/>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
    <condition name="weekend">
      <highlight formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[--main]"/>
    </condition>
  </head>
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>いただきます</center>
        </footer>
      </print>
    </head>
    <page-title text="{{ title }}" columns="3"/>
    <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      {{#each dishes as dish}}
      <tr>
        <td><img src="{{ dish.picture }}" height="2.5"/></td>
        <td>{{ dish.name }}</td>
        <td format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
      <tr class="h-24">
        <td></td>
        <td>合計</td>
        <td type="formula-r1c1" format='0"分"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
    <table address="A+2" class="t-table">
      <tr class="t-head">
        <th>作る順番</th>
      </tr>
      {{#each steps as step}}
      <tr class="h-24">
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="買う物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <page-title text="買う物" columns="5"/>
    <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}{{#if item.season}}（旬）{{/if}}</td>
        <td format='#,##0"円"' condition="done">{{ item.price }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="done">=RC[-2]*RC[-1]</td>
        <td class="text-center" rule="done" condition="done"></td>
      </tr>
      {{/each}}
      <tr class="h-28 font-bold">
        <td></td>
        <td></td>
        <td class="text-center">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
        <td></td>
      </tr>
    </table>
  </sheet>
  <page-sheet title="一週間の予定" columns="2">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>日付</th><th>おかず</th>
      </tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)" condition="weekend">{{ day }}</td>
        <td condition="weekend">{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
  {{#each dishes as dish}}
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <page-title text="{{ dish.name }}" columns="2"/>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each dish.recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  {{/each}}
</book>
```

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml"/>
  </head>
  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```
:::
