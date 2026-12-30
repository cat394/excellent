---
outline: 2
---

# 6. 題名を別のファイルに分ける

ここからは、後半です。できるブックは8枚のシートのままで、XML の書き方を整えていきます。

6章と7章では、どのシートにもある題名を、1つのファイルにまとめます。題名をまとめておくと、題名の形を変えたいとき、1か所を直すだけで、8枚のシート全部が変わります。

今の題名は、4か所に書いてあります。

| シート | 題名のセル |
|---|---|
| 今日の献立 | `<cell address="A1" colspan="3" class="t-title">{{ title }}</cell>` |
| 買う物 | `<cell address="A1" colspan="5" class="t-title">買う物</cell>` |
| 一週間の予定 | `<cell address="A1" colspan="2" class="t-title">一週間の予定</cell>` |
| 作り方 | `<cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell>` |

違うのは、題名の文字と、広げる列の数だけです。

この章では、「買う物」の題名だけを、別のファイルに分けます。ほかのシートは、次の章で変えます。

## 題名のファイルを作る {#step1}

`練習5` フォルダーの中に、`components` という名前のフォルダーを作ります。次のコードを、その中に `page-title.xml` という名前で保存します。

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="5" class="t-title">買う物</cell>
</component>
```

中の `<cell>` は、「買う物」のシートに書いてあるものと同じです。

このように、使い回すために別のファイルに分けたものを、**コンポーネント**といいます。ブックは全体を `<book>` で囲みますが、コンポーネントは `<component>` で囲みます。

フォルダーの中は、こうなりました。

```text
練習5
├─ 春の献立.yaml
├─ 今日の献立.xml
├─ images
└─ components
   └─ page-title.xml
```

## 題名のファイルを使う {#step2}

使うときは、2つのことを書きます。まず、`今日の献立.xml` の `<head>` に、どのファイルを使うかを書きます。

```xml
<book>
  <head>
    <import src="components/page-title.xml"/> // [!code ++]
    <var name="--ink" value="#316745"/>
```

`src` には、ファイルの場所を書きます。`今日の献立.xml` のあるフォルダーから見て、`components` フォルダーの中の `page-title.xml` です。

次に、「買う物」の題名のセルを、`<page-title/>` に変えます。

```xml
</head>
<cell address="A1" colspan="5" class="t-title">買う物</cell> // [!code --]
<page-title/> // [!code ++]
<cell address="A2" colspan="5" class="text-center">{{ meal.day }} {{ meal.shop }}</cell>
```

`<import>` で読み込むと、ファイルの名前が、そのままタグの名前になります。`page-title.xml` なので、`<page-title/>` です。名前に `-` を入れるのは、`<table>` や `<cell>` のような、もとからあるタグと見分けるためです。

作ってみると、「買う物」のシートは、前と同じです。`<page-title/>` と書いた所に、`page-title.xml` の `<cell>` が入りました。

`class="t-title"` は、`今日の献立.xml` の `<head>` で付けた名前です。`<book>` の `<head>` で付けた色と見た目の名前は、コンポーネントの中でも使えます。

## 遊んでみる {#play}

`page-title.xml` の「買う物」を「買い物メモ」に変えて、作り直してみてください。`今日の献立.xml` を直さなくても、シートの題名が変わります。

試し終わったら、元に戻しておきます。次は、[題名に値を渡します](/courses/basics-5/07-pass)。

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
