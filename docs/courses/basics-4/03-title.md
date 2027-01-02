---
outline: 2
---

# 3. タイトルを別のファイルに移す

来週の献立を作ろうとすると、今は `今日の献立.xml` を開いて、料理の名前や値段を書き換えることになります。同じファイルには、シートや表の形も書いてあります。値を直すだけのつもりが、表の形まで壊してしまうかもしれません。

そこで、3章から6章までで、値を別のファイルに移します。この章では、タイトルの「今日の献立」だけを移します。

## 値を別のファイルに分ける理由 {#why}

| ファイル | 書くもの |
|---|---|
| `春の献立.yaml` | タイトル、料理、値段などの値 |
| `今日の献立.xml` | シート、表、色、計算 |

値と形を分けておくと、次のことができるようになります。

- **XML を知らない人でも使えます。** 値を書くだけで、ブックができます。XML のファイルは開かないので、表の形を壊す心配がありません。
- **1つの XML を、何度も使えます。** 来週の日付とおかずを書いたファイルをもう1つ作れば、同じ XML から、来週の献立のブックができます。

値を書くファイルの書き方を、**YAML**（ヤムル）といいます。

## YAML のファイルを作る {#step1}

YAML では、`:` の左に名前、右に値を書きます。1行に1つずつです。

メモ帳で新しいファイルを作り、次の3行を貼り付けて、`練習4` フォルダーに `春の献立.yaml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
```

| 書いたもの | 意味 |
|---|---|
| `#` から後ろ | 自分のためのメモ。XML の `<!-- -->` と同じ |
| `template` | 使う XML のファイル |
| `title` | 変数の名前と同じ、キー。後ろに値を書く |

`template` は、どの XML からブックを作るかを excellent に伝えるためのキーです。YAML からブックを作るときは、必ず書きます。この名前は excellent が使うと決めているので、`title` のような、自分で付ける名前には使えません。

`:` の後ろには、半角スペースを1つ入れます。文字を `' '` で囲まなくてもよいのは、XML に書いたときと違う所です。

| | 書き方 |
|---|---|
| XML | `{{const title = '今日の献立'}}` |
| YAML | `title: 今日の献立` |

## XML からタイトルの値を消す {#step2}

`今日の献立.xml` から、`title` の行を消します。

```xml
<book>
  {{const title = '今日の献立'}} // [!code --]
  {{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }}
```

`{{ title }}` と書いた所は、そのままにします。これからは、YAML に書いた `title` の値が入ります。

## YAML からブックを作る {#step3}

フォルダーの中は、こうなりました。

```text
練習4
├─ 春の献立.yaml   ← 「ブックを作る」で選ぶ
├─ 今日の献立.xml
└─ images
```

「ブックを作る」を押して、今度は **`春の献立.yaml`** を選びます。`春の献立.xlsx` ができて、2枚のシートが入っています。ブックの名前は、選んだファイルの名前と同じになります。

次からは、**Ctrl+Shift+R** を押すだけで、YAML から作り直せます。2章でできた `今日の献立.xlsx` は、もう使わないので、消しておきます。

## 遊んでみる {#play}

YAML の `title` を、`わが家の献立` に変えて、ブックを作り直してみましょう。XML を開かずに、タイトルとシートの見出しが変わります。

試し終わったら、下の「ここまでのコード」に戻しておきます。次は、[YAML でオブジェクトを書きます](/courses/basics-4/04-object)。

::: details ここまでのコード
```yaml
# 春の献立.yaml
template: 今日の献立.xml
title: 今日の献立
```

```xml
<!-- 今日の献立.xml -->
<book>
  {{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
  {{const items = [
    {name: '豆腐', price: 90, amount: 2},
    {name: '鮭（1切れ）', price: 220, amount: 3},
    {name: '菜の花', price: 180, amount: 1, season: true},
    {name: '卵（10個）', price: 280, amount: 1},
    {name: 'ねぎ', price: 120, amount: 1},
    {name: 'りんご', price: 150, amount: 3}
  ]}}
  <head>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <case formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]"/>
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
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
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
    <table address="A+2" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>料理を作る順番</th>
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
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
    <table address="A3" class="align-middle border">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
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
</book>
```
:::
