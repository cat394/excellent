---
outline: 2
---

# 4. 一週間の日付を並べる

2枚目の「予定」シートを作ります。はじめに、7日分の日付を並べます。

## 最初の日と最後の日を書く {#step1}

日付を7つ書く代わりに、最初の日と最後の日だけを YAML に書きます。

```yaml
# 春の献立.yaml
template: 献立帖.xml
title: 春の献立
start: 2027-04-05 # [!code ++]
end: 2027-04-11 # [!code ++]
dishes:
  - name: ごはん
  # …
```

日付は、`2027-04-05` のように、月と日を2けたで書きます。

## 間の日付を並べる {#step2}

`献立帖.xml` に、「予定」シートを足します。

```xml
<!-- 献立帖.xml -->
<book>
  <head>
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
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell>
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
  <sheet name="予定"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="16"/> // [!code ++]
      <column address="B" width="30"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="t-title">一週間の予定</cell> // [!code ++]
    <table address="A3" class="t-table"> // [!code ++]
      <tr class="t-head"><th>日付</th><th>おかず</th></tr> // [!code ++]
      {{#each dates(start, end) as day}} // [!code ++]
      <tr class="h-24 text-center"> // [!code ++]
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td> // [!code ++]
        <td></td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

`dates(start, end)` のように、名前の後ろに `( )` が付いているものを、**関数**といいます。

- `( )` の中には、関数に使ってほしい値を書きます。これを、「値を渡す」といいます。
- 関数は、渡された値を使って決まった仕事をし、結果を返します。

`dates` は、最初の日と最後の日を渡すと、その間の日付を1日ずつ並べたリストを返します。

| | |
|---|---|
| 渡した値 | `2027-04-05` と `2027-04-11` |
| 返ってくる結果 | `2027-04-05`、`2027-04-06`、…、`2027-04-11` の7つ |

返ってきたのはリストなので、`{{#each}}` でくり返せます。`day` に、日付が1つずつ入ります。

セルには、`type="date"` と `format` を付けました。`type="date"` は、「日付として入れる」という意味です。`m/d([$-411]aaa)` は、「4/5(月)」のように、曜日まで出す見せ方です。

作ってみると、4/5(月) から 4/11(日) までが並びます。おかずは、まだ空です。

## 遊んでみる {#play}

`end` を `2027-04-18` に変えると、二週間分になります。

試し終わったら、`2027-04-11` に戻しておきます。次は、[おかずを入れます](/courses/advanced/05-plan)。
