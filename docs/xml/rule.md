# 入力規則（rule）

セルに入れてよい値を決めます。Excel の「データの入力規則」です。

```xml
<head>
  <rule name="status" type="list">
    <option>未着手</option>
    <option>完了</option>
  </rule>
  <rule name="percent" type="number" min="0" max="100" />
</head>
```

```xml
<td rule="status">未着手</td>
<td rule="percent">50</td>
```

`<book>` の `<head>` に書くとブック全体で、`<component>` の `<head>` に書くと[その中だけ](/components/#scope)で使えます。`rule` は、`<cell>`、`<th>`、`<td>` に書けます。

| `type` | 書くもの | 入れられる値 |
|---|---|---|
| `list` | `<option>` | そのどれか。▼ から選べます |
| `number` | `min`、`max` | その間の数値 |
| `date` | `min`、`max`（`2026-01-01`） | その間の日付 |

- `min` と `max` は、片方だけでも書けます。
- 空のセルは、いつでも許します。
- `<option>` は、`{{#each}}` でくり返せます。
- `<rule>` の書き方に誤りがあるときや、`<head>` にない名前を使ったときは、決まりを付けずにログに残します。

> [!NOTE] メモ
> `<option>` に、カンマは使えません。全部つないで255文字までです。Excel には、選択肢をカンマでつないだ1つの文字で渡すためです。

## 合わない値を入れたとき（alert） {#alert}

```xml
<rule name="percent" type="number" min="0" max="100" alert="warn" />
```

| `alert` | どうなるか | Excel の「エラー メッセージ」 |
|---|---|---|
| `stop`（書かないとき） | 入れられない | 停止 |
| `warn` | 「はい」を押すと入れられる | 注意 |
| `info` | 知らせが出て、入れられる | 情報 |
| `none` | 何も出ずに入れられる。`list` は、選べる候補になるだけ | 表示しない |
