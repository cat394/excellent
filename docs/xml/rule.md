# 入力規則（rule）

`<book>` の `<head>` に、Excel の「データの入力規則」を `<rule>` で定義します。セルには `rule="名前"` で付けます。

```xml
<!-- 進み具合.xml -->
<book>
  <head>
    <rule name="status" type="list">
      <option>未着手</option>
      <option>対応中</option>
      <option>完了</option>
    </rule>
    <rule name="percent" type="number" min="0" max="100" />
    <rule name="due" type="date" min="2026-01-01" />
  </head>
  <sheet name="進み具合">
    <table address="A1" class="border">
      <tr class="font-bold bg-[#DDEBF7]"><th>作業</th><th>状態</th><th>進み（%）</th><th class="w-12">期限</th></tr>
      <tr>
        <td>設計</td>
        <td rule="status">未着手</td>
        <td rule="percent" type="number">50</td>
        <td rule="due" type="date">2027-01-31</td>
      </tr>
    </table>
  </sheet>
</book>
```

できたブックで B2 を選ぶと ▼ が出て、3つの状態から選べます。C2 に 200 と入れると、エラーが出て入りません。

| type | 書き方 | 入れられる値 |
|---|---|---|
| `list` | 子に `<option>` を並べる | `<option>` のどれか。セルを選ぶと ▼ から選べます |
| `number` | `min`、`max` | その間の数値。片方だけ書くと、`min` 以上か `max` 以下 |
| `date` | `min`、`max`（`2026-01-01`） | その間の日付。片方だけ書くと、`min` 以降か `max` 以前 |

- 合わない値を入れたときにどうするかは、`alert` で決めます（Excel の「エラー メッセージ」）。書かなければ、Excel の初期設定と同じ `stop` です。

  | alert | 合わない値を入れたとき |
  |---|---|
  | `stop`（書かないとき） | 入れられない（停止） |
  | `warn` | 「続けますか？」と聞かれ、「はい」で入れられる（注意） |
  | `info` | 知らせが出て、そのまま入れられる（情報） |
  | `none` | 何も言われずに入れられる。リストは ▼ から選べる候補になるだけ |

- 空のセルは、どの `alert` でも入れられます（Excel の「空白を無視する」がオン）。
- `<option>` にはスペースを含められます。カンマは使えません（Excel の「元の値」と同じく、カンマでつないで渡すため）。つないだ長さは255文字までです。
- YAML のリストから選ぶ項目を作れます（`{{#each statuses as s}}<option>{{ s }}</option>{{/each}}`）。
- `rule` は `<cell>`、`<th>`、`<td>` に書きます。
- コンポーネントの `<head>` にも書けます。そのコンポーネントの中だけで使え、`<book>` の同じ名前より優先されます（`<class>` と同じです）。`<option>` には、属性で渡した値を埋め込めます。
- コンポーネントの `<rule>` は、`名前@番号` の名前にして `<book>` のすぐ後ろの `<head>` に足します。「XMLを作る」で保存したXMLでは、この名前になっています。
- 書き方に誤りがある `<rule>` は使わずに、ログに残します。定義していない名前を使ったときも、ログに残します。
