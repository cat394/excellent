---
outline: 2
---

# 5. 料理の数だけシートを作る

「ごはん」のシートを、料理の数だけ増やします。この章が終わると、シートは次の8枚になります。

| | シート |
|---|---|
| 1〜3枚目 | 今日の献立、買う物、一週間の予定 |
| 4〜8枚目 | ごはん、豆腐の味噌汁、焼き鮭、菜の花のおひたし、だし巻き卵 |

前の章で試したように、`dishes[0]` を `dishes[1]` に変えると、豆腐の味噌汁のシートになりました。違うのは番号だけなので、[基礎②の8章](/courses/basics-2/08-rows)で料理の行を増やしたときと同じように、くり返しにできます。

## シートをくり返しで囲む {#step1}

`<sheet>` 全体を `{{#each dishes as dish}}` で囲み、`dishes[0]` を `dish` に変えます。

```xml
  </sheet>
  <sheet name="{{ dishes[0].name }}"> // [!code --]
  {{#each dishes as dish}} // [!code ++]
  <sheet name="{{ dish.name }}"> // [!code ++]
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">{{ dishes[0].name }}</cell> // [!code --]
    <cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell> // [!code ++]
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each dishes[0].recipe as step, i}} // [!code --]
      {{#each dish.recipe as step, i}} // [!code ++]
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  {{/each}} // [!code ++]
</book>
```

今までは、`<tr>` をくり返して、表の行を増やしてきました。`{{#each}}` は、間に書いたものをくり返すので、`<sheet>` を書けば、シートが増えます。

外側のくり返しで `dish` に料理が1つずつ入り、内側のくり返しで、その料理の作り方が1行ずつ並びます。

## 1回ずつ見てみる {#rounds}

| | `dish.name` | できるシート | `dish.recipe` の数 |
|---|---|---|---|
| 1回目 | ごはん | ごはん | 3 |
| 2回目 | 豆腐の味噌汁 | 豆腐の味噌汁 | 3 |
| 3回目 | 焼き鮭 | 焼き鮭 | 3 |
| 4回目 | 菜の花のおひたし | 菜の花のおひたし | 3 |
| 5回目 | だし巻き卵 | だし巻き卵 | 3 |

作ってみると、「一週間の予定」の後ろに、5枚のシートが並びます。

## 遊んでみる {#play}

`春の献立.yaml` の `dishes` の最後に、おにぎりを足してみてください。

```yaml
    - 少し休ませてから切る
- picture: images/gohan.png # [!code ++]
  name: おにぎり # [!code ++]
  minutes: 5 # [!code ++]
  recipe: # [!code ++]
    - ごはんに塩をふって握る # [!code ++]
    - のりを巻く # [!code ++]
```

「今日の献立」の表に1行、作り方のシートに1枚、両方が増えます。

試し終わったら、元に戻しておきます。次は、[題名を別のファイルに分けます](/courses/basics-5/06-title)。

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
  {{#each dishes as dish}}
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell>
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
:::
