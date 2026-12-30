---
outline: 2
---

# 4. ごはんのシートを足す

4枚目のシートを足して、題名に「ごはん」と書きます。作り方の表は、次の章で足します。

「ごはん」という文字は、XML に直接書かずに、YAML から取り出します。後の章で、ほかの料理のシートも、同じ書き方で作るためです。

## ごはんの名前を取り出す {#pick}

`dishes` は、5つの料理を並べた配列です。ごはんは最初の料理で、番号は 0 から数えるので、`dishes[0]` です。

その名前は、キーを付けて `dishes[0].name` と書きます。番号とキーで値を取り出す書き方は、[基礎②の7章](/courses/basics-2/07-dishes)で使いました。

| 書いたもの | 取り出す値 |
|---|---|
| `dishes[0]` | ごはんのオブジェクト |
| `dishes[0].name` | `'ごはん'` |

## シートを足す {#step1}

「一週間の予定」の `</sheet>` の下に、4つ目の `<sheet>` を足します。

```xml
  </sheet>
  <sheet name="{{ dishes[0].name }}"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="8"/> // [!code ++]
      <column address="B" width="56"/> // [!code ++]
      <print paper="a4" fit-width="1" center="horizontal"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="t-title">{{ dishes[0].name }}</cell> // [!code ++]
  </sheet> // [!code ++]
</book>
```

- `dishes[0].name` は、シートの名前と、A1 の題名の2か所に書きました。
- A 列には番号、B 列には作り方の文が入ります。文は長いので、B 列の幅を広くしました。
- 印刷の設定は、ほかのシートと同じです。

作ってみると、「一週間の予定」の右に、「ごはん」のシートができます。題名だけが入っています。

次は、[作り方を表に並べます](/courses/applied-1/05-table)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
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
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell>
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
    <cell address="A1" colspan="5" class="t-title">買う物</cell>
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
    <cell address="A1" colspan="2" class="t-title">一週間の予定</cell>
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
  <sheet name="{{ dishes[0].name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">{{ dishes[0].name }}</cell>
  </sheet>
</book>
```
:::
