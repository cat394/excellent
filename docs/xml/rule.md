# 入力規則（rule）

セルに入れてよい値を決めます。Excel の「データの入力規則」と同じものです。

決まりは、`<head>` の中に `<rule>` で書きます。書けるのは、次の2か所です。

- `<book>` のすぐ下の `<head>`：ブック全体で使えます。
- `<component>` のすぐ下の `<head>`：その[コンポーネント](/components)の中だけで使えます（[書き方](#component)）。

使うセルには、`rule="決まりの名前"` と書きます。次は、`<book>` に書いた例です。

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
      <tr class="font-bold bg-[#E2EEDA]">
        <th>作業</th><th>状態</th><th>進み（%）</th>
        <th class="w-12">期限</th>
      </tr>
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

できたブックで B2 を選ぶと、▼ から3つの状態を選べます。C2 に 200 と入れると、エラーが出て入りません。

`rule` を書けるのは、`<cell>`、`<th>`、`<td>` です。

## 決まりの種類（type） {#type}

| `type` | 書くもの | 入れられる値 |
|---|---|---|
| `list` | 中に `<option>` を並べる | `<option>` のどれか |
| `number` | `min` と `max` | その間の数値 |
| `date` | `min` と `max`（`2026-01-01` の形） | その間の日付 |

`min` と `max` は、片方だけでも書けます。`min="0"` だけなら、0以上の数値を入れられます。

空のセルは、どの決まりでも空のままにできます。

## 合わない値を入れたとき（alert） {#alert}

`<rule>` の `alert` で決めます。書かなければ、入れられません。

```xml
<rule name="percent" type="number" min="0" max="100" alert="warn" />
```

| `alert` | 合わない値を入れたとき | Excel の「エラー メッセージ」 |
|---|---|---|
| `stop`（書かないとき） | 入れられない | 停止 |
| `warn` | 「続けますか？」と聞かれ、「はい」で入れられる | 注意 |
| `info` | 知らせが出て、そのまま入れられる | 情報 |
| `none` | 何も言われずに入れられる | 表示しない |

`list` で `alert="none"` にすると、▼ は入力を助ける候補になります。候補にない値も、手で入れられます。

## 選ぶ項目を書く（option） {#option}

項目には、スペースを使えます。カンマは使えません。Excel には、項目をカンマでつないで渡すためです。

つないだ長さは、255文字までです。

項目を YAML に書いて、くり返すこともできます。

```yaml
statuses:
  - 未着手
  - 対応中
  - 完了
```

```xml
<rule name="status" type="list">
  {{#each statuses as s}}<option>{{ s }}</option>{{/each}}
</rule>
```

## コンポーネントで使う {#component}

`<component>` のすぐ下の `<head>` に、同じように書きます。

```xml
<!-- components/task-row.xml -->
<component>
  <head>
    <rule name="status" type="list">
      <option>未着手</option>
      <option>完了</option>
    </rule>
  </head>
  <tr>
    <td>{{ name }}</td>
    <td rule="status">未着手</td>
  </tr>
</component>
```

- 決まりを使えるのは、このコンポーネントの中だけです。
- `<book>` に同じ名前の決まりがあれば、コンポーネントのほうを使います。
- `<option>` には、属性で渡した値を入れられます。

「XMLを作る」で保存した XML では、コンポーネントの決まりは `<book>` の `<head>` に移り、`status@1` のような番号の付いた名前になります。

## うまくいかないとき {#log}

次のときは、決まりを付けずにブックを作り、「ログ」シートに残します。

- `<rule>` の書き方に誤りがある
- `<head>` にない名前を、`rule` に書いた
