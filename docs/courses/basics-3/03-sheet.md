---
outline: 2
---

# 3. 2枚目のシートを足す

今までは、シートが1枚でした。買う物は、店に持って行けるように、別のシートにします。

この章では、「買う物」というシートを足して、題名と、「4月5日 駅前のスーパー」という1行を入れます。買う物の表は、次の章で作ります。

## シートをもう1つ書く {#step1}

シートを増やすには、`<sheet>` をもう1つ書きます。献立の `</sheet>` の下、`</book>` の上に足します。

```xml
    </table>
  </sheet>
  <sheet name="買う物"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="24"/> // [!code ++]
      <column address="B:E" width="12"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">買う物</cell> // [!code ++]
  </sheet> // [!code ++]
</book>
```

`<book>` の中に、`<sheet>` を2つ並べました。書いた順に、シートも左から並びます。

`address="B:E"` は、「B 列から E 列まで」です。4つの列の幅を、まとめて決めています。D 列と E 列は、後の章で使います。

作ってみると、「今日の献立」の右に、「買う物」というシートができます。題名だけが入っています。

## 店の名前を足す {#step2}

題名の下に、買い物に行く日にちと、店を書きます。

日にちは、もう `meal` の中にあります。そこに、店の名前も足します。オブジェクトには、キーをいくつでも足せます。

```xml
{{const title = '今日の献立'}}
{{const meal = {day: '4月5日', people: 3} }} // [!code --]
{{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }} // [!code ++]
{{const dishes = [
```

## 2枚目のシートで使う {#step3}

日にちと店を、「買う物」のシートで取り出します。

```xml
  <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">買う物</cell>
  <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.shop }}</cell> // [!code ++]
</sheet>
```

作ってみると、題名の下に「4月5日 駅前のスーパー」と出ます。

`<book>` のすぐ下に作った変数は、どのシートでも使えます。`{{ meal.day }}` は、献立のシートにも書いてあります。日にちを共有しているので、直すのは1か所です。

## 遊んでみる {#play}

`day` を `'4月6日'` に変えて、作り直してみてください。2枚のシートの日にちが、両方とも変わります。

試し終わったら、元に戻しておきます。次は、[買う物を並べます](/courses/basics-3/04-items)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3, shop: '駅前のスーパー'} }}
  {{const dishes = [
    {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
    {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
    {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
    {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
    {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}
  ]}}
  {{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}}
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
  <sheet name="買う物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">買う物</cell>
    <cell address="A2" colspan="3" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
  </sheet>
</book>
```
:::
