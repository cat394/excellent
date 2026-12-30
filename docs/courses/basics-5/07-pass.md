---
outline: 2
---

# 7. 題名に値を渡す

前の章の `<page-title/>` は、いつも「買う物」と出ます。このままでは、ほかのシートで使えません。

この章では、題名の文字と、広げる列の数を、使う側で決められるようにします。それから、全部のシートの題名を `<page-title>` に変えます。

## 変わる所を決める {#step1}

`page-title.xml` の、シートごとに変わる2か所を、`{{ }}` に変えます。

```xml
<component>
  <cell address="A1" colspan="5" class="t-title">買う物</cell> // [!code --]
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell> // [!code ++]
</component>
```

`columns` は広げる列の数、`text` は題名の文字です。どちらも、自分で決めた名前です。

## 使う側で値を書く {#step2}

`{{ }}` に入れる値は、使う側のタグに、属性として書きます。「買う物」のシートを直します。

```xml
</head>
<page-title/> // [!code --]
<page-title text="買う物" columns="5"/> // [!code ++]
<cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
```

| タグに書いた属性 | `page-title.xml` の中 | 入る値 |
|---|---|---|
| `text="買う物"` | `{{ text }}` | 買う物 |
| `columns="5"` | `{{ columns }}` | 5 |

YAML に書いた `title` の値が、XML の `{{ title }}` に入るのと同じです。コンポーネントのときは、値をタグの属性に書きます。これを、「コンポーネントに値を渡す」といいます。

作ってみると、「買う物」のシートは、前と同じです。

## ほかのシートでも使う {#step3}

残りの3か所も、`<page-title>` に変えます。

「今日の献立」のシートです。

```xml
</head>
<cell address="A1" colspan="3" class="t-title">{{ title }}</cell> // [!code --]
<page-title text="{{ title }}" columns="3"/> // [!code ++]
<cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
```

「一週間の予定」のシートです。

```xml
</head>
<cell address="A1" colspan="2" class="t-title">一週間の予定</cell> // [!code --]
<page-title text="一週間の予定" columns="2"/> // [!code ++]
<table address="A3" class="t-table">
```

作り方のシートです。

```xml
</head>
<cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell> // [!code --]
<page-title text="{{ dish.name }}" columns="2"/> // [!code ++]
<table address="A3" class="t-table">
```

`text="{{ title }}"` のように、YAML の値や、くり返しで付けた名前の値も渡せます。

**コンポーネントの中で使える値は、渡した値だけです。** `page-title.xml` の中に `{{ title }}` と書いても、YAML の題名は入りません。`text="{{ title }}"` と渡して、`{{ text }}` で使います。

作ってみると、8枚とも、前と同じ題名が出ます。

## 遊んでみる {#play}

`page-title.xml` の `class="t-title"` を `class="t-title font-bold"` に変えてみてください。1か所直しただけで、8枚の題名が全部太くなります。

試し終わったら、元に戻しておきます。次は、[シートの形を分けます](/courses/basics-5/08-slot)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-title.xml"/>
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
  <sheet name="一週間の予定">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <page-title text="一週間の予定" columns="2"/>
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
  </sheet>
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
:::
