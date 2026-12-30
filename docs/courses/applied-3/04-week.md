---
outline: 2
---

# 4. 「一週間の予定」で使う

前の章で作った `page-sheet.xml` を、「一週間の予定」のシートで使います。できるブックは変わりません。

## ファイルを読み込む {#step1}

`今日の献立.xml` の `<head>` に、`<import>` を足します。

```xml
<book>
  <head>
    <import src="components/page-title.xml"/>
    <import src="components/page-sheet.xml"/> // [!code ++]
    <var name="--ink" value="#316745"/>
```

これで、`<page-sheet>` というタグが使えるようになりました。

## 中身を囲む {#wrap}

`<page-title/>` は、1つのタグだけで書きました。`<page-sheet>` は、`<table>` や `<sheet>` と同じように、始まりのタグと終わりのタグで書きます。

```xml
<page-sheet title="一週間の予定" columns="2">
  <!-- ここに書いたタグが、page-sheet.xml の <slot/> の場所に入る -->
</page-sheet>
```

値の渡し方が、2つになりました。

| 渡すもの | 使う側の書き方 | 使われる側の書き方 |
|---|---|---|
| 文字や数 | 属性に書く。`title="一週間の予定"` | `{{ title }}` |
| 列の幅や表などのタグ | 始まりと終わりのタグで囲む | `<slot/>` |

## シートを書き換える {#step2}

「一週間の予定」のシートを、`<page-sheet>` に変えます。直すのは、次の3か所です。

1. 始まりの `<sheet>` を、`<page-sheet>` に変える
2. `<page-title>` を消す。`page-sheet.xml` の中にあるので、もう要りません
3. 終わりの `</sheet>` を、`</page-sheet>` に変える

```xml
<sheet name="一週間の予定"> // [!code --]
<page-sheet title="一週間の予定" columns="2"> // [!code ++]
  <head>
    <column address="A" width="16"/>
    <column address="B" width="30"/>
    <print paper="a4" fit-width="1" center="horizontal"/>
  </head>
  <page-title text="一週間の予定" columns="2"/> // [!code --]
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
</sheet> // [!code --]
</page-sheet> // [!code ++]
```

列の幅、印刷の設定、表は、どこも直していません。

## 入った後の形を見る {#result}

ブックを作るとき、`<page-sheet>` は `page-sheet.xml` の中身に置き換わります。渡したものは、次の場所に入ります。

| 使う側に書いたもの | `page-sheet.xml` の中の場所 |
|---|---|
| `title="一週間の予定"` | `<sheet name="{{ title }}">` と `text="{{ title }}"` |
| `columns="2"` | `columns="{{ columns }}"` |
| 囲んだ `<head>` と `<table>` | `<slot/>` |

作ってみると、「一週間の予定」のシートは、前と同じです。

次は、[「今日の献立」と「買う物」でも使います](/courses/applied-3/05-two)。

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
```

```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-title.xml"/>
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
    <page-title text="{{ title }}" columns="3"/>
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
    <page-title text="買う物" columns="5"/>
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
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <page-title text="{{ dish.name }}" columns="2"/>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ dish.minutes }}分</cell>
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
:::
