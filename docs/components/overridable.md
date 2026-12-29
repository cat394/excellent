# 変えられる変数（overridable）

コンポーネントの色などを、使う人が `<book>` で変えられるようにします。

コンポーネントの [`<var>`](/xml/alias) に、`overridable="true"` を書きます。

```xml
<!-- コンポーネント -->
<var name="--accent" value="#E2EEDA" overridable="true" />

<!-- 使う側の <book> の <head> -->
<var name="--accent" value="#DDEBF7" />
```

| `overridable` | `<book>` に同じ名前があるとき | ないとき |
|---|---|---|
| `false`（書かないとき） | コンポーネントの値 | コンポーネントの値 |
| `true` | `<book>` の値 | コンポーネントの値 |

コンポーネントの中で使ったコンポーネントにも、`<book>` の値が届きます。1段ずつ渡す必要はありません。
