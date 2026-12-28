# 日付とグループ（dates と group）

日付を並べるには `dates` を、項目をまとめるには `group` を使います。どちらも、リストを返す**関数**です。

関数は、名前の後ろの `( )` に値を渡して使います。返ってきたリストは、[`{{#each}}`](/template/#each) でくり返します。

## 日付を並べる `dates(開始日, 終了日)` {#dates}

`dates` は、開始日から終了日までの日付を、1日ずつ並べたリストを返します。

次は、1日を1行にした当番表です。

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

- `( )` には、YAML の名前か、`'2027-01-01'` のように囲んだ日付を書きます。
- 日付は、`2027-01-01` の形で返ります。セルには `type="date"` を付け、見た目は `format` で決めます。
- 日数は、`{{ dates(start, end).length }}` です。
- 終了日が開始日より前なら、何も出しません。日付として読めないときも何も出さず、ログに残します。

### ガントチャート {#gantt}

1日を1列にすると、作業の期間に色を付けた予定表を作れます。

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

## 同じ値ごとにまとめる `group(リスト, 'キー')` {#group}

`group` は、キーの値が同じ項目をまとめて、グループのリストを返します。担当者ごとに見出しを付ける、部署ごとに件数を出す、というときに使います。

```yaml
# 担当者別.yaml
template: 担当者別.xml
tasks:
  - name: 設計
    owner: 佐藤
  - name: 実装
    owner: 鈴木
  - name: 試験
    owner: 佐藤
```

```xml
<!-- 担当者別.xml -->
<book>
  <sheet name="担当者別">
    <table address="A1" class="border">
      {{#each group(tasks, 'owner') as g}}
      <tr class="font-bold bg-[#E2EEDA]">
        <td class="w-20">{{ g.key }}（{{ g.items.length }}件）</td>
      </tr>
      {{#each g.items as task}}
      <tr><td>{{ task.name }}</td></tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```

`担当者別.yaml` を選ぶと、離れて書いた佐藤さんの2つの作業が、1つの見出しの下に集まります。

| | A |
|---|---|
| **1** | **佐藤（2件）** |
| **2** | 設計 |
| **3** | 試験 |
| **4** | **鈴木（1件）** |
| **5** | 実装 |

グループには、次の2つが入っています。

| 名前 | 中身 |
|---|---|
| `g.key` | まとめた値（`佐藤`） |
| `g.items` | その値の項目のリスト |

### まとめ方の決まり {#group-rule}

- キーは、`'owner'` のように囲みます。まとまりの中のキーは、`'owner.name'` と書けます。
- グループも項目も、リストに出てきた順に並びます。
- 値は、文字として比べます。`佐藤` と `佐藤さん` は、別のグループです。
- キーのない項目は、`g.key` が空のグループにまとまります。
- 2つのキーで分けるときは、`{{#each}}` の中に、もう1つ書きます（`{{#each group(g.items, 'phase') as p}}`）。
- グループの数は、`{{ group(tasks, 'owner').length }}` です。

`dates` と組み合わせて、同じリストから担当者別と工程別のガントチャートを作る例が、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) にあります。ダウンロードした ZIP にも入っています。

## 関数を書ける所 {#function}

`dates` と `group` は、`{{#each}}` と `{{const}}` に書けます。ほかの所では、`.length` を付けたときだけ書けます。

```xml
<cell address="A1" colspan="{{ dates(start, end).length + 3 }}">予定表</cell>
```

コンポーネントには、`{{const}}` で名前を付けてから渡します。

```xml
{{const by_owner = group(tasks, 'owner')}}
<gantt-sheet groups="{{ by_owner }}" />
```

関数は、書いた所を通るたびに、リストを作り直します。何度も使うときや、大きいリストを `{{#each}}` の中で使うときは、`{{const}}` で名前を付けておくと、1回で済みます。

YAML に `dates` や `group` というキーがあっても、ぶつかりません。すぐ後ろに `(` があるものだけを、関数として読みます。
