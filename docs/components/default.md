# 変えられる変数（default）

コンポーネントの色などを、使う人が `<book>` で変えられるようにします。

コンポーネントの [`<var>`](/xml/alias) に、`value` の代わりに `default` を書きます。

```xml
<!-- コンポーネント -->
<var name="--accent" default="#E2EEDA" />

<!-- 使う側の <book> の <head> -->
<var name="--accent" value="#DDEBF7" />
```

| コンポーネントの書き方 | `<book>` に同じ名前があるとき | ないとき |
|---|---|---|
| `value="…"` | コンポーネントの値 | コンポーネントの値 |
| `default="…"` | `<book>` の値 | `default` の値 |

- 両方書いたときは、`value` を使います。
- `<book>` の `<var>` には、`value` を書きます。
