---
outline: 2
---

# 10. 作り方のシートを分ける

作り方のシートを、丸ごと1つのコンポーネントにします。終わると、`今日の献立.xml` の終わりは、次の3行だけになります。

```xml
{{#each dishes as dish}}
<recipe-sheet name="{{ dish.name }}" recipe="{{ dish.recipe }}"/>
{{/each}}
```

「料理の数だけ、作り方のシートを作る」と、そのまま読めるようになります。表の形は `recipe-sheet.xml` に書くので、見たいときにだけ開けば済みます。できるブックは変わりません。

## 作り方のファイルを作る {#step1}

`components` フォルダーに、`recipe-sheet.xml` を作ります。

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml"/>
  </head>
  <page-sheet title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
</component>
```

`<page-sheet>` の中身は、`今日の献立.xml` に書いてあったものとほとんど同じです。変わったのは、値の名前だけです。

| 前 | 後 | 理由 |
|---|---|---|
| `{{ dish.name }}` | `{{ name }}` | コンポーネントの中では、渡した値だけが使えるため |
| `dish.recipe` | `recipe` | 同じ |

`name` と `recipe` を、使う側から渡すことにします。

## 作り方のファイルを使う {#step2}

`<import>` を足します。

```xml
<head>
  <import src="components/page-sheet.xml"/>
  <import src="components/recipe-sheet.xml"/> // [!code ++]
  <var name="--ink" value="#316745"/>
```

くり返しの中を、`<recipe-sheet>` に変えます。

```xml
  {{#each dishes as dish}}
  <page-sheet title="{{ dish.name }}" columns="2"> // [!code --]
    <head> // [!code --]
      <column address="A" width="8"/> // [!code --]
      <column address="B" width="56"/> // [!code --]
      <print paper="a4" fit-width="1" center="horizontal"/> // [!code --]
    </head> // [!code --]
    <table address="A3" class="t-table"> // [!code --]
      <tr class="t-head"> // [!code --]
        <th>順番</th><th>作り方</th> // [!code --]
      </tr> // [!code --]
      {{#each dish.recipe as step, i}} // [!code --]
      <tr class="h-24"> // [!code --]
        <td class="text-center">{{ i + 1 }}</td> // [!code --]
        <td>{{ step }}</td> // [!code --]
      </tr> // [!code --]
      {{/each}} // [!code --]
    </table> // [!code --]
  </page-sheet> // [!code --]
  <recipe-sheet name="{{ dish.name }}" recipe="{{ dish.recipe }}"/> // [!code ++]
  {{/each}}
</book>
```

`recipe="{{ dish.recipe }}"` は、作り方の文が並んだ配列です。文字や数と同じように、配列も属性で渡せます。

ごはんのときは、次の値が渡されます。

| 属性 | `recipe-sheet.xml` の中 | 入る値 |
|---|---|---|
| `name` | `{{ name }}` | `'ごはん'` |
| `recipe` | `{{#each recipe as step, i}}` | `['米を洗い、30分ほど水につける', '沸くまで強火、沸いたら弱火で10分炊く', '火を止めて、10分蒸らす']` |

作ってみると、5枚の作り方のシートは、前と同じです。

## 3つのコンポーネント {#files}

| ファイル | 書いてあるもの | 使っている所 |
|---|---|---|
| `page-title.xml` | 題名の形 | `page-sheet.xml` |
| `page-sheet.xml` | シートの形 | `今日の献立.xml` と `recipe-sheet.xml` |
| `recipe-sheet.xml` | 作り方のシート | `今日の献立.xml` |

次は、[渡す値を書いておきます](/courses/basics-5/11-param)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml"/>
    <import src="components/recipe-sheet.xml"/>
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
  <recipe-sheet name="{{ dish.name }}" recipe="{{ dish.recipe }}"/>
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

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml"/>
  </head>
  <page-sheet title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
</component>
```
:::
