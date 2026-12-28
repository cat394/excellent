# 日付を並べる（dates）

開始日から終了日までの日付を、1日ずつ並べます。

```xml
<!-- YAML の値
start: 2027-01-01
end: 2027-01-03
-->

<!-- dates(start, end) の戻り値
['2027-01-01', '2027-01-02', '2027-01-03']
-->

{{#each dates(start, end) as day}}
<tr><td type="date" format="m/d">{{ day }}</td></tr>
{{/each}}
```

## 引数 {#arguments}

`dates(開始日, 終了日)`

| 引数 | 渡す値 | 例 |
|---|---|---|
| 開始日 | 最初の日付 | `start`、`'2027-01-01'` |
| 終了日 | 最後の日付。この日も入ります | `end`、`'2027-01-31'` |

どちらも省略できません。YAML の値は名前で、日付を直接書くときは `'…'` で囲みます。

## 戻り値 {#returns}

| 渡した値 | 戻り値 |
|---|---|
| `'2027-01-01', '2027-01-03'` | `['2027-01-01', '2027-01-02', '2027-01-03']` |
| 終了日が、開始日より前 | `[]` |
| 日付として読めない値 | `[]`。ログに残します |

日付は、いつも `2027-01-01` の形の文字です。日数は、`{{ dates(start, end).length }}` です。

## ガントチャート {#gantt}

日付を横に並べて、作業の期間のセルに[条件付き書式](/xml/condition#formula)で色を付けます。

```xml
<!-- <book> の <head> -->
<condition name="period">
  <highlight formula-r1c1="=AND(R1C>=RC2,RC3>=R1C)" class="bg-[#9BC2E6]" />
</condition>
```

```xml
<!-- YAML の値
start: 2027-02-01
end: 2027-02-05
tasks:
  - name: 設計
    start: 2027-02-01
    end: 2027-02-03
  - name: 実装
    start: 2027-02-04
    end: 2027-02-05
-->

<table address="A1">
  <tr>
    <th>作業</th><th>開始</th><th>終了</th>
    {{#each dates(start, end) as day}}<th type="date" format="d">{{ day }}</th>{{/each}}
  </tr>
  {{#each tasks as task}}
  <tr>
    <td>{{ task.name }}</td>
    <td type="date">{{ task.start }}</td>
    <td type="date">{{ task.end }}</td>
    {{#each dates(start, end) as day}}<td condition="period"/>{{/each}}
  </tr>
  {{/each}}
</table>

<!-- 結果（■ は、色の付いたセル）
作業  開始      終了      1  2  3  4  5
設計  2027/2/1  2027/2/3  ■ ■ ■
実装  2027/2/4  2027/2/5           ■ ■
-->
```

1行目の日付が、開始（B列）から終了（C列）の間なら塗ります。動く例は、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) にあります。
