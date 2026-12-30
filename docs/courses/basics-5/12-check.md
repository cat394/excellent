---
outline: 2
---

# 12. YAML の書き間違いに気づく

`今日の献立.xml` に値を渡しているのは、YAML です。`<param>` は `<book>` の `<head>` にも書けて、YAML に書いた値を調べてくれます。

この章では、YAML に書く値を全部 `<param>` に並べます。値を書き忘れたり、キーを打ち間違えたりしたとき、どこを直せばよいかが、「ログ」シートで分かるようになります。できるブックの8枚のシートは、変わりません。

## 題名、日付、日にちと店を書く {#step1}

`今日の献立.xml` の、`<import>` の下に足します。

```xml
<import src="components/recipe-sheet.xml"/>
<param name="title"/> // [!code ++]
<param name="start" type="date"/> // [!code ++]
<param name="end" type="date"/> // [!code ++]
<param name="meal" type="object"> // [!code ++]
  <param name="day"/> // [!code ++]
  <param name="people" type="number"/> // [!code ++]
  <param name="shop"/> // [!code ++]
</param> // [!code ++]
<param name="steps" type="array"/> // [!code ++]
<var name="--ink" value="#316745"/>
```

`meal` はオブジェクトです。中のキーは、`<param name="meal" type="object">` と `</param>` の間に書きます。

`steps` は、文字が並んだ配列なので、1行だけです。

## オブジェクトの配列を書く {#step2}

`plan`、`dishes`、`items` は、オブジェクトの配列です。`type="array"` の中に、1つのオブジェクトが持つキーを書きます。1回書くだけで、並んでいるオブジェクト全部が調べられます。

```xml
<param name="steps" type="array"/>
<param name="plan" type="array"> // [!code ++]
  <param name="date" type="date"/> // [!code ++]
  <param name="dish"/> // [!code ++]
</param> // [!code ++]
<param name="dishes" type="array"> // [!code ++]
  <param name="picture"/> // [!code ++]
  <param name="name"/> // [!code ++]
  <param name="minutes" type="number"/> // [!code ++]
  <param name="recipe" type="array"/> // [!code ++]
</param> // [!code ++]
<param name="items" type="array"> // [!code ++]
  <param name="name"/> // [!code ++]
  <param name="price" type="number"/> // [!code ++]
  <param name="amount" type="number"/> // [!code ++]
  <param name="season" type="boolean" value="false"/> // [!code ++]
</param> // [!code ++]
<var name="--ink" value="#316745"/>
```

最後の `season` には、`value="false"` も書きました。

`season` は、菜の花にだけ書いているキーです。`<param>` に並べた値が YAML にないと、書き忘れとしてログに残ります。`value` を書いておくと、ないときにその値が入り、ログには残りません。豆腐や鮭の `season` は、`false` になります。

作ってみると、8枚のシートは、前と同じです。

## 書き間違えてみる {#play}

`春の献立.yaml` で、2つ書き間違えてみます。

豆腐の味噌汁の時間を、数ではなく文字で書きます。

```yaml
name: 豆腐の味噌汁
minutes: 15 # [!code --]
minutes: 十五分 # [!code ++]
```

菜の花の `season` を、`seasn` と打ち間違えます。

```yaml
- name: 菜の花
  price: 180
  amount: 1
  season: true # [!code --]
  seasn: true # [!code ++]
```

作ってみると、ブックはできますが、「ログ」シートに、直す所が残ります。

- `「dishes」の2番目の「minutes」は数値で書いてください: 十五分`
- `「items」の3番目の「seasn」は、テンプレートの<param>にありません。`

「2番目」「3番目」は、1から数えた順番です。

試し終わったら、元に戻しておきます。次は、最後の章です。[自分の献立帖に変えます](/courses/basics-5/13-yours)。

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
    <param name="meal" type="object">
      <param name="day"/>
      <param name="people" type="number"/>
      <param name="shop"/>
    </param>
    <param name="steps" type="array"/>
    <param name="plan" type="array">
      <param name="date" type="date"/>
      <param name="dish"/>
    </param>
    <param name="dishes" type="array">
      <param name="picture"/>
      <param name="name"/>
      <param name="minutes" type="number"/>
      <param name="recipe" type="array"/>
    </param>
    <param name="items" type="array">
      <param name="name"/>
      <param name="price" type="number"/>
      <param name="amount" type="number"/>
      <param name="season" type="boolean" value="false"/>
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
  <recipe-sheet name="{{ dish.name }}" recipe="{{ dish.recipe }}"/>
  {{/each}}
</book>
```

```xml
<!-- components/page-title.xml -->
<component>
  <head>
    <param name="text"/>
    <param name="columns" type="number"/>
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml"/>
    <param name="title"/>
    <param name="columns" type="number"/>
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
    <param name="name"/>
    <param name="recipe" type="array"/>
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
