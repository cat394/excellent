---
outline: 2
---

# 8. 書かなくてもよい値を決める

最後に、`items` を書きます。`items` には、書いてある物と書いていない物があるキー、`season` があります。この章では、`season` を「書かなくてもよい値」にします。

終わると、「ログ」シートに残っていた `items` の文も、なくなります。できるブックの9枚のシートは、変わりません。

## items を書く {#items}

`plan` や `dishes` と同じように、1つのオブジェクトが持つキーを並べます。

```xml
  <param name="recipe" type="array"/>
</param>
<param name="items" type="array"> // [!code ++]
  <param name="name"/> // [!code ++]
  <param name="price" type="number"/> // [!code ++]
  <param name="amount" type="number"/> // [!code ++]
  <param name="season" type="boolean"/> // [!code ++]
</param> // [!code ++]
<var name="--ink" value="#316745"/>
```

このまま作ると、「ログ」シートに、次の5つの文が残ります。

- `「items」の1番目の「season」がYAMLにありません。`
- `「items」の2番目の「season」がYAMLにありません。`
- `「items」の4番目の「season」がYAMLにありません。`
- `「items」の5番目の「season」がYAMLにありません。`
- `「items」の6番目の「season」がYAMLにありません。`

`season` は、旬の物にだけ書くキーです。菜の花にだけ書いてあって、ほかの5つの買う物にはありません。`<param>` に書いたキーが YAML にないと、excellent は、書き忘れだとみなします。

## 書かなかったときの値を決める {#value}

`season` の `<param>` に、`value="false"` を足します。

```xml
  <param name="amount" type="number"/>
  <param name="season" type="boolean"/> // [!code --]
  <param name="season" type="boolean" value="false"/> // [!code ++]
</param>
```

`value` には、キーを書かなかったときに使う値を書きます。`season` のない5つの買う物では、`season` の値が `false` になります。書き忘れとはみなされないので、「ログ」シートにも残りません。

| 買う物 | YAML に書いた `season` | 使われる値 |
|---|---|---|
| 豆腐 | なし | `false` |
| 鮭（1切れ） | なし | `false` |
| 菜の花 | `true` | `true` |
| 卵（10個） | なし | `false` |
| ねぎ | なし | `false` |
| りんご | なし | `false` |

作ってみると、「問題が ◯ 件ありました」というメッセージは、もう出ません。

## オプションの値 {#optional}

`season` のように、書いても書かなくてもよい値を、**オプションの値**といいます。`<param>` に `value` を書くと、オプションの値になります。

| `<param>` の書き方 | 値を書かなかったとき |
|---|---|
| `<param name="amount" type="number"/>` | 「ログ」シートに、書き忘れとして残る |
| `<param name="season" type="boolean" value="false"/>` | オプションの値なので、`false` を使う |

コンポーネントに渡す値も、同じ書き方で、オプションの値にできます。

YAML に書く9つのキーを、全部 `<param>` に書きました。次は、最後の章です。[自分のブックに書きます](/courses/applied-4/09-yours)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
start: 2027-04-05
end: 2027-04-11
plan:
  - date: 2027-04-05
    dish: 焼き鮭
  - date: 2027-04-06
    dish: 菜の花のおひたし
  - date: 2027-04-07
    dish: だし巻き卵
  - date: 2027-04-09
    dish: 菜の花のおひたし
  - date: 2027-04-10
    dish: 焼き鮭
meal:
  day: 4月5日
  people: 3
  shop: 駅前のスーパー
steps:
  - ごはんを炊く
  - 味噌汁を作る
  - 鮭を焼く
  - 菜の花をゆでる
  - 卵を焼く
dishes:
  - picture: images/gohan.png
    name: ごはん
    minutes: 60
    recipe:
      - 米を洗い、30分ほど水につける
      - 沸くまで強火、沸いたら弱火で10分炊く
      - 火を止めて、10分蒸らす
  - picture: images/misoshiru.png
    name: 豆腐の味噌汁
    minutes: 15
    recipe:
      - だしを温め、切った豆腐を入れる
      - 火を止めて、味噌をとく
      - 刻んだねぎを散らす
  - picture: images/yakizake.png
    name: 焼き鮭
    minutes: 20
    recipe:
      - 鮭に塩をふり、10分おく
      - 出てきた水をふき取る
      - 両面を、中に火が通るまで焼く
  - picture: images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
    recipe:
      - 菜の花を1分ゆでる
      - 冷たい水にとり、水気をしぼる
      - だしとしょうゆにひたす
  - picture: images/dashimaki.png
    name: だし巻き卵
    minutes: 15
    recipe:
      - 卵をとき、だしを混ぜる
      - 3回に分けて焼きながら巻く
      - 少し休ませてから切る
items:
  - name: 豆腐
    price: 90
    amount: 2
  - name: 鮭（1切れ）
    price: 220
    amount: 3
  - name: 菜の花
    price: 180
    amount: 1
    season: true
  - name: 卵（10個）
    price: 280
    amount: 1
  - name: ねぎ
    price: 120
    amount: 1
  - name: りんご
    price: 150
    amount: 3
memos:
  - 味噌汁の豆腐は、小さめに切る
  - 鮭にふる塩は、少なめにする
  - 菜の花は、多めに買う
```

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
    <param name="memos" type="array"/>
    <param name="meal" type="object">
      <param name="day"/>
      <param name="people" type="number"/>
      <param name="shop"/>
    </param>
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
      {{#each memos as memo}}
      <tr class="h-24">
        <td>{{ memo }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
</book>
```

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml"/>
    <param name="name"/>
    <param name="minutes" type="number"/>
    <param name="recipe" type="array"/>
  </head>
  <page-sheet title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ minutes }}分</cell>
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
<!-- components/page-title.xml -->
<component>
  <head>
    <param name="text"/>
    <param name="columns" type="number"/>
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]">{{ text }}</cell>
</component>
```
:::
