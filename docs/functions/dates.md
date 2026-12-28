# 日付を並べる（dates）

`dates(開始日, 終了日)` は、開始日から終了日までの日付を、1日ずつ並べたリストを返します。

## 1日を1行にする {#rows}

次は、当番表の例です。

```yaml
# 当番表.yaml
template: 当番表.xml
start: 2027-01-01
end: 2027-01-31
```

```xml
<!-- 当番表.xml -->
<book>
  <sheet name="当番表">
    <table address="A1" class="border">
      <tr class="font-bold bg-[#E2EEDA]"><th>日付</th><th class="w-14">担当</th></tr>
      {{#each dates(start, end) as day}}
      <tr><td type="date" format="m/d">{{ day }}</td><td></td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`当番表.yaml` を選ぶと、1/1 から 1/31 までの31行の表ができます。開始日と終了日も入ります。`end` を変えると、行の数も変わります。

## 1日を1列にする（ガントチャート） {#gantt}

日付を横に並べると、作業の期間に色を付けた予定表を作れます。

```yaml
# 予定表.yaml
template: 予定表.xml
start: 2027-02-01
end: 2027-02-12
tasks:
  - name: 設計
    start: 2027-02-01
    end: 2027-02-03
  - name: 実装
    start: 2027-02-04
    end: 2027-02-09
  - name: 試験
    start: 2027-02-10
    end: 2027-02-12
```

```xml
<!-- 予定表.xml -->
<book>
  <head>
    <condition name="period">
      <highlight formula-r1c1="=AND(R4C>=RC2,RC3>=R4C)" class="bg-[#9BC2E6]" />
    </condition>
  </head>
  {{const days = dates(start, end)}}
  <sheet name="予定表">
    <cell address="A1" class="font-bold text-14">予定表（{{ days.length }}日間）</cell>
    <table address="A4" class="border">
      <tr class="font-bold bg-[#E2EEDA]">
        <th>作業</th><th>開始</th><th>終了</th>
        {{#each days as day}}<th type="date" format="d" class="w-4">{{ day }}</th>{{/each}}
      </tr>
      {{#each tasks as task}}
      <tr>
        <td>{{ task.name }}</td>
        <td type="date" format="m/d">{{ task.start }}</td>
        <td type="date" format="m/d">{{ task.end }}</td>
        {{#each days as day}}<td condition="period"/>{{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`予定表.yaml` を選ぶと、次のような表ができます。■ は、青い背景の所です。

| 作業 | 開始 | 終了 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 設計 | 2/1 | 2/3 | ■ | ■ | ■ | | | | | | | | | |
| 実装 | 2/4 | 2/9 | | | | ■ | ■ | ■ | ■ | ■ | ■ | | | |
| 試験 | 2/10 | 2/12 | | | | | | | | | | ■ | ■ | ■ |

同じ日付を2か所で使うので、[`{{const}}`](/template/expression#const) で `days` と名前を付けています。

色は、[条件付き書式](/xml/condition#formula)で付けています。4行目の日付が、開始（B列）から終了（C列）の間なら塗る、という式です。できたブックで開始日や終了日を直すと、色も変わります。

## 決まり {#rule}

- `( )` には、YAML の名前か、`'2027-01-01'` のように囲んだ日付を書きます。
- 日付は、`2027-01-01` の形で返ります。セルには `type="date"` を付け、見た目は `format` で決めます。
- 日数は、`{{ dates(start, end).length }}` です。
- 終了日が開始日より前なら、何も出しません。日付として読めないときも何も出さず、ログに残します。
