---
outline: 2
---

# 9. 1品ずつの作り方を作る

料理ごとに、作り方を書いたシートを1枚ずつ作ります。

## 作り方を書く {#step1}

YAML の料理に、作り方の `steps` を足します。`春の献立.yaml` を、次のように直します。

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
    steps: # [!code ++]
      - 米を洗い、30分ほど水につける # [!code ++]
      - 沸くまで強火、沸いたら弱火で10分炊く # [!code ++]
      - 火を止めて、10分蒸らす # [!code ++]
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15
    steps: # [!code ++]
      - だしを温め、切った豆腐を入れる # [!code ++]
      - 火を止めて、味噌をとく # [!code ++]
      - 刻んだねぎを散らす # [!code ++]
  - name: 焼き鮭
    picture: images/yakizake.png
    minutes: 20
    steps: # [!code ++]
      - 鮭に塩をふり、10分おく # [!code ++]
      - 出てきた水をふき取る # [!code ++]
      - 両面を、中に火が通るまで焼く # [!code ++]
  - name: 菜の花のおひたし
    picture: images/nanohana.png
    minutes: 10
    steps: # [!code ++]
      - 菜の花を1分ゆでる # [!code ++]
      - 冷たい水にとり、水気をしぼる # [!code ++]
      - だしとしょうゆにひたす # [!code ++]
  - name: だし巻き卵
    picture: images/dashimaki.png
    minutes: 15
    steps: # [!code ++]
      - 卵をとき、だしを混ぜる # [!code ++]
      - 3回に分けて焼きながら巻く # [!code ++]
      - 少し休ませてから切る # [!code ++]
```

`steps` のように、値だけを並べるときは、`-` の後ろにそのまま値を書きます。ごはんは、次の形になります。

```js
{
  name: 'ごはん',
  picture: 'images/gohan.png',
  minutes: 60,
  steps: [
    '米を洗い、30分ほど水につける',
    '沸くまで強火、沸いたら弱火で10分炊く',
    '火を止めて、10分蒸らす'
  ]
}
```

料理のオブジェクトの中に、`steps` のリストが入っています。

## 1品分のシートをコンポーネントにする {#step2}

`components` フォルダーに、`recipe-sheet.xml` を作ります。

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml" />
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

前の章の `<page-sheet>` を使っているので、題名の形は、ほかのシートとそろいます。

`{{#each steps as step, i}}` の `i` には、何回目かが入ります。数え始めは 0 なので、`{{ i + 1 }}` で、1、2、3 と番号を付けています。

## 料理の数だけシートを作る {#step3}

`献立帖.xml` に `<import>` を足して、`</book>` のすぐ上で使います。

```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml" />
    <import src="components/recipe-sheet.xml" /> // [!code ++]
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <!-- … -->
    </table>
  </page-sheet>
  {{#each dishes as dish}} // [!code ++]
  <recipe-sheet name="{{ dish.name }}" steps="{{ dish.steps }}" /> // [!code ++]
  {{/each}} // [!code ++]
</book>
```

`{{#each}}` でくり返しているのは、行ではなく、シートです。料理が5つあるので、5枚のシートができます。

`steps="{{ dish.steps }}"` のように、リストもそのまま渡せます。

作ってみると、「予定」の後ろに、「ごはん」から「だし巻き卵」までの5枚が増えています。

## 遊んでみる {#play}

YAML の `dishes` に、好きな料理を1つ足してみてください。料理の一覧に1行、作り方のシートに1枚、両方が増えます。絵は、`images` フォルダーにある名前を書きます。

次は、最後の章です。[渡す値を決めておきます](/courses/advanced/10-param)。

::: details ここまでのコード
```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml" />
    <import src="components/recipe-sheet.xml" />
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
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml" />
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
:::
