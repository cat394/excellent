---
outline: 2
---

# 2. 基礎②の献立を用意する

基礎②で完成した献立を、もう一度作ります。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`練習3` という名前のフォルダーを作ります。基礎③で作るファイルは、全部ここに入れます。

   準備が終わると、フォルダーの中は次のようになります。

   ```text
   練習3
   ├─ 今日の献立.xml
   └─ images
      ├─ gohan.png
      ├─ misoshiru.png
      ├─ yakizake.png
      ├─ nanohana.png
      └─ dashimaki.png
   ```

2. 1章で使った `basics-3` フォルダーから、`images` フォルダーを `練習3` フォルダーにコピーします。

3. メモ帳に次のコードを貼り付けて、`練習3` フォルダーに `今日の献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3} }}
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
</book>
```

4. `excellent.xlsm` の「ブックを作る」を押し、`練習3` フォルダーの `今日の献立.xml` を選びます。

料理が5品並んだ、献立ができました。次の章からは、保存して **Ctrl+Shift+R** を押すだけで、作り直せます。

## 前回のおさらい {#remember}

`<sheet>` から上に、値が4つ並んでいます。

| 名前 | 中身 | 取り出し方 | 参照 |
|---|---|---|---|
| `title` | 文字 | `{{ title }}` | [基礎②の3章](/courses/basics-2/03-const) |
| `steps` | 配列 | 番号で `steps[0]` | [基礎②の4章](/courses/basics-2/04-array) |
| `meal` | オブジェクト | キーで `meal.day` | [基礎②の6章](/courses/basics-2/06-object) |
| `dishes` | オブジェクトの配列 | 番号とキーで `dishes[0].name` | [基礎②の7章](/courses/basics-2/07-dishes) |

`<sheet>` の中では、次の2つを使っています。

| 書いたもの | 意味 | 参照 |
|---|---|---|
| `{{#each dishes as dish}}` … `{{/each}}` | 料理の数だけ、間の行をくり返す | [基礎②の5章](/courses/basics-2/05-each)、[8章](/courses/basics-2/08-rows) |
| `=SUM(R4C:R[-1]C)` | 4行目から、1つ上の行までの合計 | [基礎②の9章](/courses/basics-2/09-total) |

`<table>` や `class` を忘れているときは、[基礎②の2章](/courses/basics-2/02-base#remember)に、タグの表があります。

## 遊んでみる {#play}

次の3つを、上から順に書き換えます。

- 人数を、3人から4人に変える。
- ごはんの時間を、`60` から `50` に変える。合計が「110分」になります。
- 作る順番の最後に、「お茶をいれる」を足す。

::: details 書き換えるコード
```xml
{{const meal = {day: '4月5日', people: 3} }} // [!code --]
{{const meal = {day: '4月5日', people: 4} }} // [!code ++]
```

```xml
{picture: 'images/gohan.png', name: 'ごはん', minutes: 60}, // [!code --]
{picture: 'images/gohan.png', name: 'ごはん', minutes: 50}, // [!code ++]
```

```xml
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く']}} // [!code --]
{{const steps = ['ごはんを炊く', '味噌汁を作る', '鮭を焼く', '菜の花をゆでる', '卵を焼く', 'お茶をいれる']}} // [!code ++]
```
:::

試し終わったら、下の「ここまでのコード」に戻しておきます。

次は、[2枚目のシートを足します](/courses/basics-3/03-sheet)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  {{const title = '今日の献立'}}
  {{const meal = {day: '4月5日', people: 3} }}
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
</book>
```
:::
