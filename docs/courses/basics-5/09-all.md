---
outline: 2
---

# 9. 残りのシートもそろえる

「一週間の予定」で使った `<page-sheet>` を、残りのシートでも使います。全部のシートが同じ形になり、題名や見出しの出し方を、`page-sheet.xml` の1か所で決められるようになります。

直すのは、「今日の献立」「買う物」と、作り方のシートの3つです。どれも、次の3か所を変えます。

1. 始まりの `<sheet>` を、`<page-sheet>` にする
2. `<page-title>` の行を消す
3. 終わりの `</sheet>` を、`</page-sheet>` にする

## 今日の献立 {#step1}

```xml
<sheet name="{{ title }}"> // [!code --]
<page-sheet title="{{ title }}" columns="3"> // [!code ++]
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
  <page-title text="{{ title }}" columns="3"/> // [!code --]
  <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
```

このシートの終わりは、「買う物」の始まりのすぐ上です。

```xml
</sheet> // [!code --]
</page-sheet> // [!code ++]
<sheet name="買う物">
```

## 買う物 {#step2}

```xml
<sheet name="買う物"> // [!code --]
<page-sheet title="買う物" columns="5"> // [!code ++]
  <head>
    <column address="A" width="24"/>
    <column address="B:E" width="12"/>
    <print paper="a4" fit-width="1" center="horizontal"/>
  </head>
  <page-title text="買う物" columns="5"/> // [!code --]
  <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
```

このシートの終わりは、「一週間の予定」の始まりのすぐ上です。

```xml
</sheet> // [!code --]
</page-sheet> // [!code ++]
<page-sheet title="一週間の予定" columns="2">
```

## 作り方 {#step3}

```xml
<sheet name="{{ dish.name }}"> // [!code --]
<page-sheet title="{{ dish.name }}" columns="2"> // [!code ++]
  <head>
    <column address="A" width="8"/>
    <column address="B" width="56"/>
    <print paper="a4" fit-width="1" center="horizontal"/>
  </head>
  <page-title text="{{ dish.name }}" columns="2"/> // [!code --]
  <table address="A3" class="t-table">
```

このシートの終わりは、`</book>` の近くにあります。

```xml
  </sheet> // [!code --]
  </page-sheet> // [!code ++]
  {{/each}}
</book>
```

## 使わなくなった行を消す {#step4}

`今日の献立.xml` の中で、`<page-title>` を直接使う所はなくなりました。`<import>` の行を消します。

```xml
<head>
  <import src="components/page-title.xml"/> // [!code --]
  <import src="components/page-sheet.xml"/>
  <var name="--ink" value="#316745"/>
```

`page-title.xml` のファイルは、`page-sheet.xml` が使っているので、残しておきます。

作ってみると、8枚とも、前と同じです。

## 遊んでみる {#play}

`page-sheet.xml` の `<sheet>` に、見出しの色を付けてみてください。

```xml
</head>
<sheet name="{{ title }}"> // [!code --]
<sheet name="{{ title }}" class="tab-[#316745]"> // [!code ++]
  <page-title text="{{ title }}" columns="{{ columns }}"/>
```

8枚のシートの見出しが、全部緑になります。

試し終わったら、元に戻しておきます。次は、[作り方のシートを分けます](/courses/basics-5/10-recipe-sheet)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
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
  <page-sheet title="{{ title }}" columns="3">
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
  </page-sheet>
  <page-sheet title="買う物" columns="5">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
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
  </page-sheet>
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
  <page-sheet title="{{ dish.name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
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
  </page-sheet>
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
