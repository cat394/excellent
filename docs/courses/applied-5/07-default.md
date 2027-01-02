---
outline: 2
---

# 7. 写真のない料理を足す

`春の献立.yaml` に、写真のない料理「りんご」を足します。写真の代わりに、「写真なし」と書いた絵が入るようにします。

## 写真のないりんごを足す {#step1}

`春の献立.yaml` の、`items:` のすぐ上に、りんごを足します。写真がないので、`picture` は書きません。

```yaml
      - 少し休ませてから切る
  - name: りんご # [!code ++]
    minutes: 5 # [!code ++]
    recipe: # [!code ++]
      - よく洗い、8つに切る # [!code ++]
      - 芯を取る # [!code ++]
      - 塩水に1分つける # [!code ++]
items:
```

作ってみると、「りんご」のシートが増えて、10枚になりました。ただし、写真の場所は空いたままです。「ログ」シートには、次の文も残ります。

- `「dishes」の6番目の「picture」がYAMLにありません。`

`今日の献立.xml` の param宣言では、`picture` は、どの料理にも書く値になっているからです。

## 写真がないときに入れる絵を決める {#step2}

そこで、`picture` を、[オプションの値](/courses/applied-4/08-default#optional)にします。種類の後ろに `=` と、書かなかったときに使う絵の場所を書きます。

「写真なし」の絵は、`images` フォルダーの `no-picture.png` です。2章で `images` フォルダーをコピーしたときに、一緒に入っています。

`今日の献立.xml` の、`dishes` の param宣言を変えます。

```xml
{{param dishes: {
  picture: path, // [!code --]
  picture: path = 'images/no-picture.png', // [!code ++]
  name: string,
  minutes: number,
```

作ってみると、「りんご」のシートに、「写真なし」の絵が入ります。「今日の献立」のシートの、りんごの行にも、同じ絵が入ります。

`=` の後ろに書く場所も、書いたファイルがある位置が基準です。今度は `今日の献立.xml` に書いたので、`../` は付けません。

```text
応用⑤の練習
├─ 今日の献立.xml  ← 絵の場所を書くファイル
└─ images
   └─ no-picture.png  ← 入れたい絵
```

## このコースのまとめ {#done}

**どのフォルダーに置いたファイルからでも、絵を入れられるブックになりました。**

覚えた決まりは、1つだけです。**パス（ファイルの場所）は、常にそれを書いたファイルがある位置を基準として書きます。**

| 書く所 | どのファイルから見た場所か | 章 |
|---|---|---|
| `<img>` の `src` と、import宣言 | それを書いたファイル | [3章](/courses/applied-5/03-mark)、[4章](/courses/applied-5/04-photo) |
| コンポーネントに渡す値（受け取る param宣言の種類は `path`） | 値を渡したファイル | [5章](/courses/applied-5/05-pass) |
| YAML の値（`<book>` の param宣言の種類は `path`） | YAML のファイル | [6章](/courses/applied-5/06-folder) |
| param宣言の `=` の後ろ | param宣言を書いたファイル | [7章](/courses/applied-5/07-default) |

忘れたら、この表から戻ってきてください。細かい決まりは、[`src`](/attributes/src) のページにあります。

## 次のコースで作るもの {#next}

作り方のシートの色は、ほかのシートと同じ緑です。

そこで、[応用⑥](/courses/applied-6/01-open)では、作り方のシートだけ、違う色に変えます。コンポーネントの中だけで使う色や見た目の決め方を覚えます。

## 完成したコード {#full}

```yaml
# 春の献立.yaml
template: ../今日の献立.xml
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
  - picture: ../images/gohan.png
    name: ごはん
    minutes: 60
    recipe:
      - 米を洗い、30分ほど水につける
      - 沸くまで強火、沸いたら弱火で10分炊く
      - 火を止めて、10分蒸らす
  - picture: ../images/misoshiru.png
    name: 豆腐の味噌汁
    minutes: 15
    recipe:
      - だしを温め、切った豆腐を入れる
      - 火を止めて、味噌をとく
      - 刻んだねぎを散らす
  - picture: ../images/yakizake.png
    name: 焼き鮭
    minutes: 20
    recipe:
      - 鮭に塩をふり、10分おく
      - 出てきた水をふき取る
      - 両面を、中に火が通るまで焼く
  - picture: ../images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
    recipe:
      - 菜の花を1分ゆでる
      - 冷たい水にとり、水気をしぼる
      - だしとしょうゆにひたす
  - picture: ../images/dashimaki.png
    name: だし巻き卵
    minutes: 15
    recipe:
      - 卵をとき、だしを混ぜる
      - 3回に分けて焼きながら巻く
      - 少し休ませてから切る
  - name: りんご
    minutes: 5
    recipe:
      - よく洗い、8つに切る
      - 芯を取る
      - 塩水に1分つける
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
  {{import 'components/page-sheet.xml'}}
  {{import 'components/recipe-sheet.xml'}}
  {{param title: string}}
  {{param start: date}}
  {{param end: date}}
  {{param steps: string[]}}
  {{param memos: string[]}}
  {{param meal: {
    day: string,
    people: number,
    shop: string,
  }}}
  {{param plan: {
    date: date,
    dish: string,
  }[]}}
  {{param dishes: {
    picture: path = 'images/no-picture.png',
    name: string,
    minutes: number,
    recipe: string[],
  }[]}}
  {{param items: {
    name: string,
    price: number,
    amount: number,
    season: boolean = false,
  }[]}}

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
      <case formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
    <condition name="weekend">
      <case formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[--main]"/>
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
  <recipe-sheet name="{{ dish.name }}" minutes="{{ dish.minutes }}" recipe="{{ dish.recipe }}" picture="{{ dish.picture }}"/>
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
  {{import 'page-sheet.xml'}}
  {{param name: string}}
  {{param minutes: number}}
  {{param recipe: string[]}}
  {{param picture: path}}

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
    <cell address="A+2" colspan="2"><img src="{{ picture }}" height="6"/></cell>
  </page-sheet>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  {{import 'page-title.xml'}}
  {{param title: string}}
  {{param columns: number}}

  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/>
  </sheet>
</component>
```

```xml
<!-- components/page-title.xml -->
<component>
  {{param text: string}}
  {{param columns: number}}

  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]"><img src="mark.png" height="1.2"/>{{ text }}</cell>
</component>
```
