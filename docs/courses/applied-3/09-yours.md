---
outline: 2
---

# 9. メモのシートを足す

ブックの最後に、「メモ」のシートを足します。料理をして気づいたことを、次に作るときのために書いておく表です。

| 次に作るときのために |
|---|
| 味噌汁の豆腐は、小さめに切る |
| 鮭にふる塩は、少なめにする |
| 菜の花は、多めに買う |

これで、応用③のブックは完成です。そのあと、自分の使いたいシートを足します。

## メモの文を YAML に書く {#yaml}

気づいたことの文は、値なので YAML に書きます。`春の献立.yaml` のいちばん下に、`memos` という配列を足します。

```yaml
  - name: りんご
    price: 150
    amount: 3
memos: # [!code ++]
  - 味噌汁の豆腐は、小さめに切る # [!code ++]
  - 鮭にふる塩は、少なめにする # [!code ++]
  - 菜の花は、多めに買う # [!code ++]
```

`memos` は、`items` や `dishes` と同じように、いちばん左から書き始めます。

## page-sheet でシートを足す {#step1}

`</book>` のすぐ上に、`<page-sheet>` を足します。

```xml
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}"/>
  {{/each}}
  <page-sheet title="メモ" columns="1"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="60"/> // [!code ++]
      <print paper="a4" fit-width="1" center="horizontal"/> // [!code ++]
    </head> // [!code ++]
    <table address="A3" class="t-table"> // [!code ++]
      <tr class="t-head"> // [!code ++]
        <th>次に作るときのために</th> // [!code ++]
      </tr> // [!code ++]
      {{#each memos as memo}} // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>{{ memo }}</td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
    </table> // [!code ++]
  </page-sheet> // [!code ++]
</book>
```

`{{#each memos as memo}}` で、メモの文を1つずつ取り出して、行を作ります。

書いたのは、列の幅、印刷の設定、表だけです。シートの名前と題名は、`title="メモ"` から作られます。

作ってみると、9枚目に「メモ」のシートができます。題名は、ほかの8枚と同じ、緑の太字です。

## 自分のシートを足す {#mine}

同じ書き方で、自分の使いたいシートを足せます。たとえば、次のようなシートです。

- 冷蔵庫に残っている物を書いておくシート。
- 家族が食べたい料理を書くシート。
- お弁当のおかずを、曜日ごとに書くシート。

どのシートも、`title` に名前を、`columns` に表の列の数を書きます。

## できあがり {#done}

**シートを足すときに、シートごとに違う所だけを書けばよいブックになりました。**

| ファイル | 書いてあるもの |
|---|---|
| `春の献立.yaml` | 値。料理、作り方、買う物、一週間のおかず、メモ |
| `今日の献立.xml` | 色と見た目の名前、シートごとの表 |
| `page-title.xml`、`page-sheet.xml`、`recipe-sheet.xml` | 何度も使う形 |

応用③で覚えたのは、次の3つです。

| | 書き方 | 章 |
|---|---|---|
| コンポーネントにタグを渡す | 使う側で `<page-sheet>` と `</page-sheet>` で囲み、使われる側に `<slot/>` を書く | [3章](/courses/applied-3/03-file)、[4章](/courses/applied-3/04-week) |
| コンポーネントの中のコンポーネント | `page-sheet.xml` の `<head>` に、`<import src="page-title.xml"/>` | [3章](/courses/applied-3/03-file)、[7章](/courses/applied-3/07-recipe-file) |
| コンポーネントに配列を渡す | `recipe="{{ dish.recipe }}"` | [8章](/courses/applied-3/08-array) |

忘れたら、この表から戻ってきてください。

## この先 {#next}

ブックは、これで十分に使えます。

値が増えてくると、YAML に書き忘れたり、キーの名前を打ち間違えたりすることがあります。[応用④](/courses/applied-4/01-open)では、そのような間違いを、excellent に見つけてもらえるようにします。

グラフを作りたいときは、[グラフのコース](/courses/chart/01-open)、写真や予定を並べた冊子を作りたいときは、[見せ方のコース](/courses/layout/01-open)に進みます。

## 完成したコード {#full}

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
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]">{{ text }}</cell>
</component>
```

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
