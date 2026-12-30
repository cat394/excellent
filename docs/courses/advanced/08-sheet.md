---
outline: 2
---

# 8. シートの形をコンポーネントにする

2枚のシートは、どちらも次の形をしています。

```xml
<sheet name="シートの名前">
  <!-- 列の幅 -->
  <page-title text="題名" columns="列の数" />
  <!-- 表 -->
</sheet>
```

列の幅と表は、シートごとに違います。それ以外は同じです。同じ所をコンポーネントにして、違う所だけをシートごとに書けるようにします。

## シートのコンポーネントを作る {#step1}

`components` フォルダーに、`page-sheet.xml` を作ります。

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

コンポーネントの中でも、別のコンポーネントを使えます。ここでは、前の章で作った `<page-title>` を使っています。`src` には、この `page-sheet.xml` から見た場所を書きます。同じフォルダーにあるので、ファイルの名前だけです。

新しいのは、`<slot />` です。ここには、このコンポーネントを使うタグの**中に書いたもの**が入ります。

## 2枚のシートで使う {#step2}

`<sheet>` を `<page-sheet>` に変えて、題名の行を消します。

```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-title.xml" /> // [!code --]
    <import src="components/page-sheet.xml" /> // [!code ++]
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <var name="--line" value="#CFCCC2" />
    <class name="t-title" value="text-16 text-center align-middle h-45" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]" />
  </head>
  <sheet name="料理"> // [!code --]
  <page-sheet name="料理" title="{{ title }}" columns="3"> // [!code ++]
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <page-title text="{{ title }}" columns="3" /> // [!code --]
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
  </sheet> // [!code --]
  <sheet name="予定"> // [!code --]
  </page-sheet> // [!code ++]
  <page-sheet name="予定" title="一週間の予定" columns="2"> // [!code ++]
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
    </head>
    <page-title text="一週間の予定" columns="2" /> // [!code --]
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>おかず</th></tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </sheet> // [!code --]
  </page-sheet> // [!code ++]
</book>
```

`<page-title />` は、1つのタグで終わっていました。`<page-sheet>` は、始まりと終わりのタグで中身を囲みます。「料理」シートでは、次のように入ります。

| 書いたもの | 入る所 |
|---|---|
| `name="料理"` | `<sheet name="{{ name }}">` |
| `title="{{ title }}"` | `<page-title text="{{ title }}">` |
| `columns="3"` | `<page-title columns="{{ columns }}">` |
| 囲んだ `<head>` と `<table>` | `<slot />` |

`<page-title>` を直接使う所はなくなったので、`<import>` は `page-sheet.xml` のものに変えました。

作ってみると、2枚のシートは前と同じです。

次は、このコンポーネントを使って、[1品ずつの作り方のシート](/courses/advanced/09-recipe)を作ります。

::: details ここまでのコード
```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-sheet.xml" />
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
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15
  - name: 焼き鮭
    picture: images/yakizake.png
    minutes: 20
  - name: 菜の花のおひたし
    picture: images/nanohana.png
    minutes: 10
  - name: だし巻き卵
    picture: images/dashimaki.png
    minutes: 15
```
:::
