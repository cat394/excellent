# 日付を並べる（dates）

`dates(開始日, 終了日)` は、その間の日付を1日ずつ並べたリストを返します。開始日と終了日も入ります。

```xml
{{#each dates(start, end) as day}}
<tr><td type="date" format="m/d">{{ day }}</td></tr>
{{/each}}
```

- 日付は、YAML の名前か、`'2027-01-01'` のように囲んで書きます。
- 返る日付は、`2027-01-01` の形です。
- 日数は、`{{ dates(start, end).length }}` です。
- 終了日が開始日より前なら、何も出しません。日付として読めないときも何も出さず、ログに残します。

## ガントチャート {#gantt}

日付を横に並べて、作業の期間のセルに[条件付き書式](/xml/condition#formula)で色を付けます。

```xml
<!-- <book> の <head> -->
<condition name="period">
  <highlight formula-r1c1="=AND(R1C>=RC2,RC3>=R1C)" class="bg-[#9BC2E6]" />
</condition>
```

```xml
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
```

1行目の日付が、開始（B列）から終了（C列）の間なら塗ります。動く例は、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) にあります。
