---
outline: 2
---

# 4. ごはんの作り方のシートを作る

4枚目のシート「ごはん」を足して、次の表を作ります。

| 順番 | 作り方 |
|---|---|
| 1 | 米を洗い、30分ほど水につける |
| 2 | 沸くまで強火、沸いたら弱火で10分炊く |
| 3 | 火を止めて、10分蒸らす |

作り方の文には、前の章で YAML に書いた `recipe` を使います。左の番号は YAML に書いていないので、excellent に付けてもらいます。

先に1枚だけ作って形を決めておき、残りの4枚は、次の章で増やします。

## シートを足す {#step1}

「一週間の予定」の `</sheet>` の下に、4つ目の `<sheet>` を足します。

```xml
    </table>
  </sheet>
  <sheet name="{{ dishes[0].name }}"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="8"/> // [!code ++]
      <column address="B" width="56"/> // [!code ++]
      <print paper="a4" fit-width="1" center="horizontal"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="t-title">{{ dishes[0].name }}</cell> // [!code ++]
    <table address="A3" class="t-table"> // [!code ++]
      <tr class="t-head"> // [!code ++]
        <th>順番</th><th>作り方</th> // [!code ++]
      </tr> // [!code ++]
      {{#each dishes[0].recipe as step, i}} // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td class="text-center">{{ i + 1 }}</td> // [!code ++]
        <td>{{ step }}</td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

足したコードが長いので、値を取り出す所と、番号を付ける所に分けて見ます。

## ごはんの値を取り出す {#pick}

ごはんは、`dishes` の最初の料理です。番号は 0 から数えるので、`dishes[0]` です。

| 書いたもの | 取り出す値 |
|---|---|
| `dishes[0].name` | `'ごはん'` |
| `dishes[0].recipe` | `['米を洗い、30分ほど水につける', '沸くまで強火、沸いたら弱火で10分炊く', '火を止めて、10分蒸らす']` |

`dishes[0].name` は、シートの見出しと題名の、2か所で使いました。

`dishes[0].recipe` は配列なので、`{{#each}}` でくり返します。

## 番号を付ける {#number}

`as step` の後ろに、`, i` を足しました。

```xml
{{#each dishes[0].recipe as step, i}}
```

こう書くと、くり返しのたびに、`step` には作り方の文が、`i` にはその番号が入ります。`i` は、自分で決めた名前です。

番号は、`dishes[0]` のときと同じく、0 から始まります。表の番号は 1 から始めたいので、1 を足して `{{ i + 1 }}` と書きます。

| | `i` | `{{ i + 1 }}` | `{{ step }}` |
|---|---|---|---|
| 1回目 | 0 | 1 | 米を洗い、30分ほど水につける |
| 2回目 | 1 | 2 | 沸くまで強火、沸いたら弱火で10分炊く |
| 3回目 | 2 | 3 | 火を止めて、10分蒸らす |

作ってみると、4枚目に「ごはん」のシートができます。

## 遊んでみる {#play}

`dishes[0]` を、3か所とも `dishes[1]` に変えると、「豆腐の味噌汁」のシートになります。

試し終わったら、`dishes[0]` に戻しておきます。次は、[料理の数だけシートを作ります](/courses/basics-5/05-sheets)。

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
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each dishes[0].recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
