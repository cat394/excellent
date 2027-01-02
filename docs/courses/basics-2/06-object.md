---
outline: 2
---

# 6. 日にちと人数を書く

題名の下に、「4月5日 3人分」のように、日にちと人数を書きます。

## 日にちと人数に、それぞれ名前を付ける {#key}

書きたい値は、`4月5日` と `3` の2つです。まず、作る順番と同じように、配列にするとどうなるかを見てみます。

```xml
{{const meal = ['4月5日', 3]}}
```

`4月5日` は文字なので `' '` で囲み、`3` は数なので、そのまま書きます。

この書き方では、日にちは `{{ meal[0] }}`、人数は `{{ meal[1] }}` と書いて取り出します。番号だけを見ても、どちらが日にちで、どちらが人数なのかが分かりません。0番が日にち、1番が人数だと、覚えておくことになってしまいます。

そこで、番号の代わりに、値の1つずつに名前を付けます。日にちには `day`、人数には `people` という名前を付けて、その名前で値を取り出せるようにします。`title` の下に、次のように書きます。

```xml
{{const title = '今日の献立'}}
{{const meal = {day: '4月5日', people: 3} }} // [!code ++]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}}
```

このように、名前を付けた値を `{ }` で囲んで集めたものを、**オブジェクト**といいます。`day` や `people` のように、中の値に付けた名前は、**キー**といいます。

また、`day: '4月5日'` のように、キーと値を組み合わせたものを、**プロパティ**といいます。`meal` には、`day` と `people` の2つのプロパティがある、といいます。

書いたものの意味をまとめると、次のとおりです。

| 書いたもの | 意味 |
|---|---|
| `{` と `}` | オブジェクトの、始まりと終わり |
| `day` と `people` | キー。名前は自分で決める |
| `:` | 左のキーと、右の値を結び付ける |
| `,` | プロパティとプロパティの区切り |

## 日にちと人数を、題名の下に書く {#step2}

値を取り出すときは、変数の名前の後ろに、`.` とキーを書きます。`{{ meal.day }}` は「4月5日」に、`{{ meal.people }}` は「3」に置き換わります。

この書き方で、題名と表の間の、空いている2行目に、日にちと人数を書きます。

```xml
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
<cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.people }}人分</cell> // [!code ++]
<table address="A3" class="align-middle border border-[#CFCCC2]">
```

作ってみると、題名の下に「4月5日 3人分」と出ます。

`{{ }}` は、文の途中にも書けます。`人分` のような決まった文字は、そのまま続けて書きます。

## 配列とオブジェクトの使い分け {#difference}

次の章では、配列とオブジェクトを両方使います。その前に、どちらをどんなときに使うかを、まとめておきます。

| | 書き方 | 取り出し方 | 向いているもの |
|---|---|---|---|
| 配列 | `['ごはんを炊く', '味噌汁を作る']` | 番号で `steps[0]` | 同じ種類の値が並ぶ |
| オブジェクト | `{day: '4月5日', people: 3}` | キーで `meal.day` | 種類の違う値を集める |

## 遊んでみる {#play}

`day` を今日の日にちに、`people` を自分の家の人数に変えてみましょう。

気に入ったら、そのまま進んでかまいません。次は、配列とオブジェクトを組み合わせて、[料理を並べます](/courses/basics-2/07-dishes)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3} }}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く']}}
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
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      <tr>
        <td><img src="images/gohan.png" height="3.3"/></td>
        <td>ごはん</td>
        <td format='0"分"'>60</td>
      </tr>
      <tr>
        <td><img src="images/misoshiru.png" height="3.3"/></td>
        <td>豆腐の味噌汁</td>
        <td format='0"分"'>15</td>
      </tr>
      <tr>
        <td><img src="images/yakizake.png" height="3.3"/></td>
        <td>焼き鮭</td>
        <td format='0"分"'>20</td>
      </tr>
      <tr class="h-24">
        <td></td>
        <td>合計</td>
        <td type="formula" format='0"分"'>=SUM(C4:C6)</td>
      </tr>
    </table>
    <table address="A+2" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>作る順番</th>
      </tr>
      {{#each steps as step}}
      <tr class="h-24">
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
