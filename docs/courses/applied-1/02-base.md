---
outline: 2
---

# 2. 基礎④のブックを用意する

これから育てていく、基礎④のブックを用意します。一緒に、基礎④で使った書き方をおさらいします。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`応用①の練習` という名前のフォルダーを作ります。応用①で作るファイルは、全部ここに入れます。

   準備が終わると、フォルダーの中は次のようになります。

   ```text
   応用①の練習
   ├─ 春の献立.yaml
   ├─ 今日の献立.xml
   └─ images
      ├─ gohan.png
      ├─ misoshiru.png
      ├─ yakizake.png
      ├─ nanohana.png
      └─ dashimaki.png
   ```

2. 1章で使った `applied-1` フォルダーから、`images` フォルダーを `応用①の練習` フォルダーにコピーします。

3. メモ帳に次のコードを貼り付けて、`応用①の練習` フォルダーに `春の献立.yaml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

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
  - picture: images/misoshiru.png
    name: 豆腐の味噌汁
    minutes: 15
  - picture: images/yakizake.png
    name: 焼き鮭
    minutes: 20
  - picture: images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
  - picture: images/dashimaki.png
    name: だし巻き卵
    minutes: 15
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

4. 同じように、次のコードを、`応用①の練習` フォルダーに `今日の献立.xml` という名前で保存します。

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
      <case formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
    </condition>
    <condition name="weekend">
      <case formula-r1c1="=WEEKDAY(RC1,2)>5" class="bg-[--main]"/>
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
</book>
```

5. `excellent.xlsm` の「ブックを作る」を押し、`応用①の練習` フォルダーの **`春の献立.yaml`** を選びます。

「今日の献立」「買う物」「一週間の予定」の、3枚のシートができました。

## 前回のおさらい {#remember}

| 書いたもの | 意味 | 参照 |
|---|---|---|
| `template: 今日の献立.xml` | この YAML の値を使う、XML のファイル | [基礎④の3章](/courses/basics-4/03-title) |
| `meal:` の下の `day: 4月5日` | オブジェクト。`{{ meal.day }}` で値を取り出す | [基礎④の4章](/courses/basics-4/04-object) |
| `steps:` の下の `- ごはんを炊く` | 配列。`{{#each steps as step}}` で値を1つずつ取り出す | [基礎④の5章](/courses/basics-4/05-array) |
| `<var name="--main" …>` と `bg-[--main]` | 色の名前 | [基礎④の7章](/courses/basics-4/07-var) |
| `<class name="t-title" …>` と `class="t-title"` | 見た目の名前 | [基礎④の8章](/courses/basics-4/08-class) |
| `dates(start, end)` | 最初の日から最後の日までの日付を並べた配列を返す | [基礎④の9章](/courses/basics-4/09-dates) |
| `{{#if p.date == day}}` | 日付が同じときだけ、間にあるものをセルに書く | [基礎④の10章](/courses/basics-4/10-plan) |

シート、計算、`<rule>`、`<condition>` は、[基礎④の2章](/courses/basics-4/02-base#remember)に表があります。

## 遊んでみる {#play}

次の3つを、上から順に書き換えてみましょう。

- `春の献立.yaml` の人数を、`3` から `4` に変える。「今日の献立」のタイトルの下が、「4月5日 4人分」になります。
- `春の献立.yaml` の `plan` に、4/8 のおかずを足す。
- `今日の献立.xml` の `--main` の色を、`#DCE9F5` に変える。3枚のシートの、表の見出しが青くなります。

::: details 書き換えるコード
```yaml
meal:
  day: 4月5日
  people: 3 # [!code --]
  people: 4 # [!code ++]
```

```yaml
- date: 2027-04-07
  dish: だし巻き卵
- date: 2027-04-08 # [!code ++]
  dish: 焼き鮭 # [!code ++]
- date: 2027-04-09
  dish: 菜の花のおひたし
```

```xml
<var name="--ink" value="#316745"/>
<var name="--main" value="#E2EEDA"/> // [!code --]
<var name="--main" value="#DCE9F5"/> // [!code ++]
<var name="--line" value="#CFCCC2"/>
```
:::

試し終わったら、下の「ここまでのコード」に戻しておきます。

次は、[ごはんの作り方を YAML に書きます](/courses/applied-1/03-recipe)。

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
  - picture: images/misoshiru.png
    name: 豆腐の味噌汁
    minutes: 15
  - picture: images/yakizake.png
    name: 焼き鮭
    minutes: 20
  - picture: images/nanohana.png
    name: 菜の花のおひたし
    minutes: 10
  - picture: images/dashimaki.png
    name: だし巻き卵
    minutes: 15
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
</book>
```
:::
