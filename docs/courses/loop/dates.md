# 日付を並べる

`dates(開始日, 終了日)` は、開始日から終了日までの日付を1日ずつ並べた配列を返します。

```xml
<!-- book.xml -->
<book>
  {{const start = '2027-01-01'}}
  {{const end = '2027-01-03'}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- 2027-01-01、2027-01-02、2027-01-03 の3行 -->
      {{#each dates(start, end) as day}}
      <tr><td type="date" format="yyyy-mm-dd">{{ day }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 終了日も入ります。
- `type="date"` を付けると、セルに日付として入ります。見せ方は `format` で変えられます。
- 横に並べるときは、`<tr>` の中に `{{#each}}` を書きます。[列をくり返す](/courses/loop/column)を参照してください。

詳しくは、[`dates`](/functions/dates)を参照してください。

## 注意事項 {#notes}

日付として読めない値を渡すと、何も書かずに、ログに残ります。

```xml
<!-- book.xml -->
<book>
  <!-- 日付ではない -->
  {{const end = '未定'}}
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>cell1</th></tr>
      <!-- この行は書かれない -->
      {{#each dates('2027-02-01', end) as day}}
      <tr><td type="date" format="yyyy-mm-dd">{{ day }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```text
日付として読めないため、dates('2027-02-01', end)は空にしました: 未定
```

終了日が開始日より前のときも、何も書きません。このときは、ログに残りません。
