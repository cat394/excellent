# \<rule>

セルに入れてよい値を決めます。できたブックに、人が入力するときに使います。Excel の「データの入力規則」です。`<book>` か `<component>` の `<head>` に書き、セルの `rule` 属性で使います。

```xml
<book>
  <head>
    <rule name="rule1" type="list">
      <option>item1</option>
      <option>item2</option>
    </rule>
    <rule name="rule2" type="number" min="0" max="100" />
  </head>
  <sheet name="sheet1">
    <cell address="A1" rule="rule1">item1</cell>
    <cell address="A2" rule="rule2">50</cell>
  </sheet>
</book>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `name` | [文字](/attributes/values#text) | `rule1` | はい | 名前 |
| [`type`](#type) | `list`、`number`、`date` | | はい | 値の種類 |
| `min` | [数](/attributes/values#number)、[日付](/attributes/values#date) | `0`、`2027-01-01` | `number` と `date` では、どちらか | これ以上 |
| `max` | [数](/attributes/values#number)、[日付](/attributes/values#date) | `100`、`2027-12-31` | 同上 | これ以下 |
| [`alert`](#alert) | `stop`、`warn`、`info`、`none` | | | 合わない値を入れたときに、どうするか。省略すると `stop` |

### type {#type}

| 値 | 書くもの | 入れられる値 |
|---|---|---|
| `list` | [`<option>`](/tags/option) | `<option>` のどれか。▼ から選べる |
| `number` | `min`、`max` | その間の数値。小数も入れられる |
| `date` | `min`、`max`（`2027-01-31`） | その間の日付 |

### alert {#alert}

| 値 | 合わない値を入れたとき | Excel の「エラー メッセージ」 |
|---|---|---|
| `stop` | 入れられない | 停止 |
| `warn` | 「はい」を押すと入れられる | 注意 |
| `info` | 知らせが出て、入れられる | 情報 |
| `none` | 何も出ずに入れられる。`list` は、選べる候補になるだけ | 表示しない |

## 許可する内容

- `type="list"` のとき：1つ以上の [`<option>`](/tags/option)
- ほかの `type` のとき：なし

## メモ

- 調べるのは、Excel で人が入力した値だけです。テンプレートで書いた値は、合わなくてもそのまま入ります。
- 空のセルは、いつでも許します。
- 書き方に誤りのある `<rule>`（`min` が `max` より大きいなど）は、使わずにログに残します。`<head>` にない名前を使ったセルも、ログに残します。
- 同じ名前を2回書くと、後に書いたほうを使い、ログに残します。
- 使える範囲は、[`<head>`](/tags/head#scope) にあります。

## 例

表の列に付けます。

```xml
<book>
  <head>
    <rule name="rule1" type="number" min="1" />
    <rule name="rule2" type="date" min="2027-01-01" max="2027-12-31" alert="warn" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <tr><th>1以上の数</th><th>2027年の日付</th></tr>
      <tr><td rule="rule1">10</td><td rule="rule2" type="date">2027-01-31</td></tr>
      <tr><td rule="rule1"></td><td rule="rule2"></td></tr>
    </table>
  </sheet>
</book>
```
