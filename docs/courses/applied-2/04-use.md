---
outline: 2
---

# 4. 題名のファイルを使う

前の章で作った `page-title.xml` を、「買う物」のシートで使います。

「買う物」の題名の `<cell>` を消して、代わりに `page-title.xml` の `<cell>` を入れます。同じ `<cell>` なので、できるブックは変わりません。

することは、次の2つです。

1. `今日の献立.xml` に、`page-title.xml` を読み込む
2. 「買う物」のシートに、`page-title.xml` の中身を入れる場所を書く

## ファイルを読み込む {#step1}

ブック全体の `<head>` に、`<import>` を足します。

```xml
<book>
  <head>
    <import src="components/page-title.xml"/> // [!code ++]
    <var name="--ink" value="#316745"/>
```

`<import>` は、コンポーネントのファイルを読み込むタグです。`src` には、ファイルの場所を書きます。`今日の献立.xml` のあるフォルダーから見て、`components` フォルダーの中の `page-title.xml` です。

ファイルを読み込むと、**ファイルの名前が、そのままタグの名前になります**。`page-title.xml` を読み込んだので、`<page-title/>` というタグが使えるようになりました。

名前に `-` が入っているのは、`<table>` や `<cell>` のような、もとからあるタグと見分けるためです。コンポーネントのファイルの名前には、必ず `-` を入れます。

## 中身を入れる場所を書く {#step2}

「買う物」のシートの、題名の `<cell>` を、`<page-title/>` に変えます。

```xml
</head>
<cell address="A1" colspan="5" class="t-title">買う物</cell> // [!code --]
<page-title/> // [!code ++]
<cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
```

ブックを作るとき、excellent は `<page-title/>` の場所に、`page-title.xml` の `<component>` の中身を入れます。

| `今日の献立.xml` に書いたもの | 入るもの |
|---|---|
| `<page-title/>` | `<cell address="A1" colspan="5" class="t-title">買う物</cell>` |

作ってみると、「買う物」のシートは、前と同じです。

`t-title` は、`今日の献立.xml` の `<head>` で付けた、見た目の名前です。`<book>` の `<head>` で付けた色と見た目の名前は、コンポーネントの中でも使えます。

## 遊んでみる {#play}

`page-title.xml` の「買う物」を、「買い物メモ」に変えて、作り直してみてください。`今日の献立.xml` を直さなくても、「買う物」のシートの題名が変わります。

```xml
<component>
  <cell address="A1" colspan="5" class="t-title">買う物</cell> // [!code --]
  <cell address="A1" colspan="5" class="t-title">買い物メモ</cell> // [!code ++]
</component>
```

試し終わったら、元に戻しておきます。次は、[題名の文字を渡します](/courses/applied-2/05-text)。

::: details ここまでのコード
```xml
<!-- 今日の献立.xml -->
<book>
  <head>
    <import src="components/page-title.xml"/>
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
    <page-title/>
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
  {{#each dishes as dish}}
  <sheet name="{{ dish.name }}">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell>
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
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="5" class="t-title">買う物</cell>
</component>
```
:::
