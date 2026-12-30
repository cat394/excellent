---
outline: 2
---

# 10. 渡す値を決めておく

ブックは、これでできあがりです。最後に、しばらくして使うときや、家族が使うときのために、どんな値が要るかを書いておきます。

## コンポーネントに渡す値を書く {#step1}

`page-title.xml` に渡すのは、`text` と `columns` でした。それを、`<param>` で書きます。

```xml
<!-- components/page-title.xml -->
<component>
  <head> // [!code ++]
    <param name="text" /> // [!code ++]
    <param name="columns" type="number" /> // [!code ++]
  </head> // [!code ++]
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

- `name` は、渡す値の名前です。
- `type` は、値の種類です。`number` は数です。文字のときは、書きません。

できるブックは変わりません。変わるのは、次の2つです。

- ファイルの上のほうを見るだけで、何を渡せばよいかが分かります。
- 渡し忘れると、「ログ」シートに `<page-title>の「columns」が渡されていません。` と残ります。

ほかの2つのコンポーネントにも書きます。

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml" />
    <param name="name" /> // [!code ++]
    <param name="title" /> // [!code ++]
    <param name="columns" type="number" /> // [!code ++]
  </head>
  <sheet name="{{ name }}">
    <page-title text="{{ title }}" columns="{{ columns }}" />
    <slot />
  </sheet>
</component>
```

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml" />
    <param name="name" /> // [!code ++]
    <param name="steps" type="array" /> // [!code ++]
  </head>
  <page-sheet name="{{ name }}" title="{{ name }}" columns="2">
  <!-- … -->
```

`type="array"` は、配列です。

## YAML に書く値を書く {#step2}

`献立帖.xml` に値を渡すのは、YAML です。`献立帖.xml` にも `<param>` を書いておくと、YAML の書き間違いに気づけます。

```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml" />
    <import src="components/recipe-sheet.xml" />
    <param name="title" /> // [!code ++]
    <param name="start" type="date" /> // [!code ++]
    <param name="end" type="date" /> // [!code ++]
    <param name="plan" type="array"> // [!code ++]
      <param name="date" type="date" /> // [!code ++]
      <param name="dish" /> // [!code ++]
    </param> // [!code ++]
    <param name="dishes" type="array"> // [!code ++]
      <param name="name" /> // [!code ++]
      <param name="picture" /> // [!code ++]
      <param name="minutes" type="number" /> // [!code ++]
      <param name="steps" type="array" /> // [!code ++]
    </param> // [!code ++]
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <!-- … -->
```

`type="date"` は、日付です。配列の中の値は、内側の `<param>` に書きます。

## 書き間違えてみる {#mistake}

ごはんの次の、豆腐の味噌汁の時間を、数ではなく文字で書いてみます。

```yaml
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15 # [!code --]
    minutes: 十五分 # [!code ++]
```

作ってみると、ブックはできますが、「ログ」シートに、直す所が残ります。

- `「dishes」の2番目の「minutes」は数値で書いてください: 十五分`

確かめたら、`15` に戻しておきます。

## できあがり {#done}

**7枚のシートが、短い XML と、3つのコンポーネントからできました。**

| ファイル | 書いてあるもの |
|---|---|
| `春の献立.yaml` | 料理、作り方、一週間の予定。毎週直すのは、ここだけ |
| `献立帖.xml` | 色と、シートごとの表 |
| `components` の3つのファイル | どのシートでも使う形 |

夏になったら、`春の献立.yaml` をコピーして `夏の献立.yaml` を作り、料理を書き換えます。同じ `献立帖.xml` から、夏の献立帖ができます。

表からグラフを作りたいときは、[グラフのコース](/courses/chart/01-open)があります。使わなかった機能は、[リファレンス](/reference)に、タグや関数の名前で並んでいます。必要になったときに、見に行ってください。

## 完成したコード {#full}

```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml" />
    <import src="components/recipe-sheet.xml" />
    <param name="title" />
    <param name="start" type="date" />
    <param name="end" type="date" />
    <param name="plan" type="array">
      <param name="date" type="date" />
      <param name="dish" />
    </param>
    <param name="dishes" type="array">
      <param name="name" />
      <param name="picture" />
      <param name="minutes" type="number" />
      <param name="steps" type="array" />
    </param>
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <var name="--line" value="#CFCCC2" />
    <class name="t-title" value="text-16 text-center align-middle h-45" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]" />
  </head>
  <page-sheet name="料理" title="{{ title }}" columns="3">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      {{#each dishes as dish}}
      <tr>
        <td><img src="{{ dish.picture }}" height="3.3"/></td>
        <td>{{ dish.name }}</td>
        <td class="text-center" format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
  <page-sheet name="予定" title="一週間の予定" columns="2">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>おかず</th></tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
  {{#each dishes as dish}}
  <recipe-sheet name="{{ dish.name }}" steps="{{ dish.steps }}" />
  {{/each}}
</book>
```

```xml
<!-- components/page-title.xml -->
<component>
  <head>
    <param name="text" />
    <param name="columns" type="number" />
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml" />
    <param name="name" />
    <param name="title" />
    <param name="columns" type="number" />
  </head>
  <sheet name="{{ name }}">
    <page-title text="{{ title }}" columns="{{ columns }}" />
    <slot />
  </sheet>
</component>
```

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml" />
    <param name="name" />
    <param name="steps" type="array" />
  </head>
  <page-sheet name="{{ name }}" title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>順番</th><th>作り方</th></tr>
      {{#each steps as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
</component>
```

```yaml
# 春の献立.yaml
template: 献立帖.xml
title: 春の献立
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
dishes:
  - name: ごはん
    picture: images/gohan.png
    minutes: 60
    steps:
      - 米を洗い、30分ほど水につける
      - 沸くまで強火、沸いたら弱火で10分炊く
      - 火を止めて、10分蒸らす
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15
    steps:
      - だしを温め、切った豆腐を入れる
      - 火を止めて、味噌をとく
      - 刻んだねぎを散らす
  - name: 焼き鮭
    picture: images/yakizake.png
    minutes: 20
    steps:
      - 鮭に塩をふり、10分おく
      - 出てきた水をふき取る
      - 両面を、中に火が通るまで焼く
  - name: 菜の花のおひたし
    picture: images/nanohana.png
    minutes: 10
    steps:
      - 菜の花を1分ゆでる
      - 冷たい水にとり、水気をしぼる
      - だしとしょうゆにひたす
  - name: だし巻き卵
    picture: images/dashimaki.png
    minutes: 15
    steps:
      - 卵をとき、だしを混ぜる
      - 3回に分けて焼きながら巻く
      - 少し休ませてから切る
```
