---
outline: 2
---

# 5. YAML の題名と日付を書く

ここからは、YAML に書く値を `<param>` に書きます。値を書き忘れたり、キーを打ち間違えたりしたときに、「ログ」シートで気づけるようになります。

`春の献立.yaml` のいちばん左に書いたキーは、次の8つです。

| キー | 中身 | 書く章 |
|---|---|---|
| `title`、`start`、`end` | 文字と日付 | この章 |
| `meal`、`steps` | オブジェクトと配列 | [6章](/courses/applied-4/06-object) |
| `plan`、`dishes` | オブジェクトの配列 | [7章](/courses/applied-4/07-list) |
| `items` | オブジェクトの配列 | [8章](/courses/applied-4/08-default) |

このほかに `template` もありますが、使う XML を決めるためのキーなので、`<param>` には書きません。

この章では、`title`、`start`、`end` の3つを書きます。できるブックの9枚のシートは、変わりません。

## 3つの param を足す {#step1}

`<param>` は、`<book>` の `<head>` にも書けます。`<component>` に書いたときは、使う側から渡した値を調べます。`<book>` に書いたときは、YAML の値を調べます。

`今日の献立.xml` の `<import>` の下に、3行足します。

```xml
<import src="components/recipe-sheet.xml"/>
<param name="title"/> // [!code ++]
<param name="start" type="date"/> // [!code ++]
<param name="end" type="date"/> // [!code ++]
<var name="--ink" value="#316745"/>
```

`start` と `end` は日付なので、`type="date"` を書きました。

## ログを見る {#log}

作ってみると、9枚のシートは、前と同じです。ただ、「問題が 5 件ありました」というメッセージが出て、「ログ」シートに、次の5つの文が残ります。

- `「plan」は、テンプレートの<param>にありません。`
- `「meal」は、テンプレートの<param>にありません。`
- `「steps」は、テンプレートの<param>にありません。`
- `「dishes」は、テンプレートの<param>にありません。`
- `「items」は、テンプレートの<param>にありません。`

`<param>` を1つでも書くと、excellent は、YAML のキーを全部 `<param>` と照らし合わせます。まだ書いていないキーが5つあるので、5つの文が残りました。次の章から、この5つを順に書いていきます。

次は、[YAML のオブジェクトと配列を書きます](/courses/applied-4/06-object)。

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
