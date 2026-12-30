---
outline: 2
---

# 6. YAML のオブジェクトと配列を書く

`meal` と `steps` を、`<param>` に書きます。終わると、「ログ」シートに残る文は、5つから3つに減ります。できるブックの9枚のシートは、変わりません。

## steps を書く {#steps}

`steps` は、作る順番の文を並べた配列です。`type="array"` と書きます。

```xml
<param name="end" type="date"/>
<param name="steps" type="array"/> // [!code ++]
<var name="--ink" value="#316745"/>
```

3章で書いた `recipe` と同じ書き方です。

## meal を書く {#meal}

`meal` は、3つのキーを持つオブジェクトです。

```yaml
meal:
  day: 4月5日
  people: 3
  shop: 駅前のスーパー
```

オブジェクトには `type="object"` と書き、中のキーを、`<param>` と `</param>` の間に並べます。

```xml
<param name="steps" type="array"/>
<param name="meal" type="object"> // [!code ++]
  <param name="day"/> // [!code ++]
  <param name="people" type="number"/> // [!code ++]
  <param name="shop"/> // [!code ++]
</param> // [!code ++]
<var name="--ink" value="#316745"/>
```

YAML で `meal:` の下に右へずらして書いた3つのキーが、`<param name="meal" …>` の中の3つの `<param>` になりました。

## ログを見る {#log}

作ってみると、「ログ」シートに残る文は、次の3つになります。

- `「plan」は、テンプレートの<param>にありません。`
- `「dishes」は、テンプレートの<param>にありません。`
- `「items」は、テンプレートの<param>にありません。`

次は、[YAML の予定と料理を書きます](/courses/applied-4/07-list)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml"/>
    <import src="components/recipe-sheet.xml"/>
    <param name="title"/>
    <param name="start" type="date"/>
    <param name="end" type="date"/>
    <param name="steps" type="array"/>
    <param name="meal" type="object">
      <param name="day"/>
      <param name="people" type="number"/>
      <param name="shop"/>
    </param>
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
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}"/>
  {{/each}}
  <page-sheet title="メモ" columns="1">
    <head>
      <column address="A" width="60"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>次に作るときのために</th>
      </tr>
      <tr class="h-24">
        <td></td>
      </tr>
      <tr class="h-24">
        <td></td>
      </tr>
      <tr class="h-24">
        <td></td>
      </tr>
    </table>
  </page-sheet>
</book>
```
:::
