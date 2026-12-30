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

| 属性 | 内容 | 値 | 必須 | 例 |
|---|---|---|---|---|
| `name` | 名前。セルの `rule` に書く | [文字](/attributes/values#text) | はい | `rule1` |
| [`type`](#type) | 値の種類 | `list`、`number`、`date` | はい | |
| `min` | この値以上 | [数](/attributes/values#number)、[日付](/attributes/values#date) | 場合による | `0`、`2027-01-01` |
| `max` | この値以下 | [数](/attributes/values#number)、[日付](/attributes/values#date) | 場合による | `100`、`2027-12-31` |
| [`alert`](#alert) | 合わない値を入れたときの動き。省略すると `stop` | `stop`、`warn`、`info`、`none` | いいえ | |

`number` と `date` では、`min` と `max` のどちらかが必須です。

### type {#type}

| 値 | 書くもの | 入れられる値 |
|---|---|---|
| `list` | [`<option>`](/tags/option) | `<option>` のどれか。▼ から選べる |
| `number` | `min`、`max` | その間の数。小数も入れられる |
| `date` | `min`、`max` | その間の日付 |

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

- 調べるのは、Excel で人が入力した値だけです。テンプレートで書いた値と、貼り付けた値は、合わなくてもそのまま入ります。
- 空のセルは、いつでも許します。
- 名前のスコープについては、[スコープ](/scope)を参照してください。
- 書き方に誤りのある `<rule>`（`min` が `max` より大きいなど）は、使わずにログに残します。`<head>` にない名前を使ったセルも、ログに残します。
- 同じ名前を2回書くと、後に書いたほうを使い、ログに残します。

## 例

```xml
<book>
  <head>
    <!-- 1以上の数。合わない値は入れられない -->
    <rule name="rule1" type="number" min="1" />
    <!-- 2027年の日付。合わない値は、確認してから入れる -->
    <rule name="rule2" type="date" alert="warn"
          min="2027-01-01" max="2027-12-31" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <tr>
        <td rule="rule1">10</td>
        <td rule="rule2" type="date">2027-01-31</td>
      </tr>
    </table>
  </sheet>
</book>
```
