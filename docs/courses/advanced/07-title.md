---
outline: 2
---

# 7. 題名をコンポーネントにする

題名のセルが、2つのシートにあります。

```xml
<cell address="A1" colspan="3" class="t-title">{{ title }}</cell>
<cell address="A1" colspan="2" class="t-title">一週間の予定</cell>
```

違うのは、文字と、広げる列の数だけです。同じ形を1つのファイルに書いて、どのシートでも使えるようにします。

## 別のファイルに分ける {#step1}

まずは、「料理」シートの題名を、そのまま別のファイルに移してみます。

`献立帖` フォルダーの中に、`components` という名前のフォルダーを作ります。次のコードを、その中に `page-title.xml` という名前で保存します。

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="3" class="t-title">春の献立</cell>
</component>
```

このように、使い回すために別のファイルに分けたものを、**コンポーネント**といいます。ブックは全体を `<book>` で囲みましたが、コンポーネントは `<component>` で囲みます。中には、これまでと同じタグを書けます。

## コンポーネントを使う {#step2}

`献立帖.xml` の `<head>` に `<import>` を足して、「料理」シートの題名をコンポーネントに変えます。

```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-title.xml" /> // [!code ++]
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <var name="--line" value="#CFCCC2" />
    <!-- … -->
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell> // [!code --]
    <page-title /> // [!code ++]
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>絵</th><th>料理</th><th>時間</th>
        <!-- … -->
```

- `src` は、コンポーネントのファイルの場所です。`献立帖.xml` のあるフォルダーから見た場所を書きます。
- ファイルの名前が、そのままタグの名前になります。`page-title.xml` なので、`<page-title />` です。`<table>` のような、もとからあるタグと見分けるために、名前には `-` を入れます。

作ってみると、前と同じ題名が出ます。`<page-title />` と書いた所に、`page-title.xml` の中身が入りました。

## 文字と列の数を渡す {#step3}

このまま「予定」シートで使うと、同じ「春の献立」になってしまいます。シートごとに変わる所を、`{{ }}` に変えます。

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="3" class="t-title">春の献立</cell> // [!code --]
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell> // [!code ++]
</component>
```

`text` と `columns` は、自分で決めた名前です。入れる値は、コンポーネントを使うタグに、属性として書きます。

```xml
<!-- 献立帖.xml -->
<book>
<!-- … -->
      <column address="C" width="12"/>
    </head>
    <page-title /> // [!code --]
    <page-title text="{{ title }}" columns="3" /> // [!code ++]
    <table address="A3" class="t-table">
      <tr class="t-head">
      <!-- … -->
      <column address="B" width="30"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">一週間の予定</cell> // [!code --]
    <page-title text="一週間の予定" columns="2" /> // [!code ++]
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>おかず</th></tr>
      <!-- … -->
```

| タグに書いた属性 | コンポーネントの中の `{{ }}` | 入る値 |
|---|---|---|
| `text="一週間の予定"` | `{{ text }}` | 一週間の予定 |
| `columns="2"` | `{{ columns }}` | 2 |

YAML に書いた値が、XML の `{{ }}` に入るのと同じです。コンポーネントのときは、値をタグの属性に書きます。

**コンポーネントの中で使えるのは、属性で渡した値だけです。** `page-title.xml` の中に `{{ title }}` と書いても、YAML の題名は入りません。使いたいときは、`text="{{ title }}"` のように渡します。

## 遊んでみる {#play}

`page-title.xml` の `class="t-title"` を `class="t-title font-bold"` に変えてみてください。1か所直しただけで、2枚のシートの題名が太くなります。

試し終わったら、元に戻しておきます。次は、[シートの形もコンポーネントにします](/courses/advanced/08-sheet)。

::: details ここまでのコード
```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <import src="components/page-title.xml" />
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <var name="--line" value="#CFCCC2" />
    <class name="t-title" value="text-16 text-center align-middle h-45" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]" />
  </head>
  <sheet name="料理">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <page-title text="{{ title }}" columns="3" />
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
  </sheet>
  <sheet name="予定">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
    </head>
    <page-title text="一週間の予定" columns="2" />
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>おかず</th></tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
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
