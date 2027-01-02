---
outline: 2
---

# 8. 書かなくてもよい値を決める

最後に、`items` を書きます。`items` には、書いてある物と書いていない物があるキー、`season` があります。この章では、`season` を「書かなくてもよい値」にします。

この章が終わると、「ログ」シートに残っていた `items` の文も、なくなります。

## items の種類を書く {#items}

`plan` や `dishes` と同じように、1つのオブジェクトが持つキーを並べます。

```xml
  recipe: string[],
}[]}}
{{param items: { // [!code ++]
  name: string, // [!code ++]
  price: number, // [!code ++]
  amount: number, // [!code ++]
  season: boolean, // [!code ++]
}[]}} // [!code ++]

<head>
```

| 書いたもの | 意味 |
|---|---|
| `{{param items: { … }[]}}` | `items` という名前で、`{ }` の中のキーを持つオブジェクトを並べた配列を受け取る |
| `name: string` | `name` というキーの値は、文字 |
| `price: number` | `price` というキーの値は、数 |
| `amount: number` | `amount` というキーの値は、数 |
| `season: boolean` | `season` というキーの値は、真偽値 |

このまま作ると、「ログ」シートに、次の5つの文が残ります。

- `「items」の1番目の「season」がYAMLにありません。`
- `「items」の2番目の「season」がYAMLにありません。`
- `「items」の4番目の「season」がYAMLにありません。`
- `「items」の5番目の「season」がYAMLにありません。`
- `「items」の6番目の「season」がYAMLにありません。`

`season` は、旬の物にだけ書くキーです。菜の花にだけ書いてあって、ほかの5つの買う物にはありません。param宣言に書いたキーが YAML にないと、excellent は、書き忘れだとみなします。

## season を書かなかったときの値を決める {#value}

`season` の種類の後ろに、`= false` を足します。

```xml
  amount: number,
  season: boolean, // [!code --]
  season: boolean = false, // [!code ++]
}[]}}
```

`=` の後ろには、キーを書かなかったときに使う値を書きます。`season` のない5つの買う物では、`season` の値が `false` になります。書き忘れとはみなされないので、「ログ」シートにも残りません。

| 買う物 | YAML に書いた `season` | 使われる値 |
|---|---|---|
| 豆腐 | なし | `false` |
| 鮭（1切れ） | なし | `false` |
| 菜の花 | `true` | `true` |
| 卵（10個） | なし | `false` |
| ねぎ | なし | `false` |
| りんご | なし | `false` |

作ってみると、「問題が ◯ 件ありました」というメッセージは、もう出ません。

## 書かなくてもよい値の書き方 {#optional}

`season` のように、書いても書かなくてもよい値を、**オプションの値**といいます。`=` で、書かなかったときの値を決めると、オプションの値になります。

| 書き方 | 値を書かなかったとき |
|---|---|
| `amount: number` | 「ログ」シートに、書き忘れとして残る |
| `season: boolean = false` | オプションの値なので、`false` を使う |

YAML に書く9つのキーを、全部 param宣言に書きました。

## 遊んでみる {#play}

`春の献立.yaml` で、菜の花の `season` を `seasn` に変えて、作り直してみましょう。「（旬）」が消えて、「ログ」シートに次の文が残ります。

- `「items」の3番目の「seasn」は、テンプレートの{{param}}にありません。`

試し終わったら、下の「[完成したコード](#full)」に戻しておきます。

## このコースのまとめ {#done}

**値を書き間違えたとき、直す所が「ログ」シートで分かるブックになりました。**

応用④で覚えたのは、次の4つです。

| | 書き方 | 章 |
|---|---|---|
| コンポーネントに渡す値を書く | `<component>` に `{{param recipe: string[]}}` | [3章](/courses/applied-4/03-recipe)、[4章](/courses/applied-4/04-others) |
| YAML の値を書く | `<book>` に `{{param start: date}}` | [5章](/courses/applied-4/05-book) |
| 中のキーを書く | `{ }` の中に、`名前: 種類` を並べる。配列なら、後ろに `[ ]` を付ける | [6章](/courses/applied-4/06-object)、[7章](/courses/applied-4/07-list) |
| オプションの値にする | 種類の後ろに `= false` を足す | [8章](/courses/applied-4/08-default) |

忘れたら、この表から戻ってきてください。

## 次に進むコース {#next}

[応用⑤](/courses/applied-5/01-open)では、このブックに絵を足しながら、コンポーネントの中でのファイルの場所の書き方を覚えます。[応用⑥](/courses/applied-6/01-open)では、シートごとに色を変えながら、コンポーネントの中での色や見た目の決まりを覚えます。

また、グラフを作りたいときは、[グラフのコース](/courses/chart/01-open)、写真や予定を並べた冊子を作りたいときは、[見せ方のコース](/courses/layout/01-open)に進みます。

## 完成したコード {#full}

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
    picture: string,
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
  {{import 'page-sheet.xml'}}
  {{param name: string}}
  {{param minutes: number}}
  {{param recipe: string[]}}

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
