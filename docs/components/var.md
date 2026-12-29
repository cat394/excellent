# 変えられる変数（var）

コンポーネントの色などを、使う人が `<book>` で変えられるようにします。

コンポーネントの [`<var>`](/xml/alias) の `value` に、`<book>` で使う名前と、それがないときの値を、カンマで並べます。

```xml
<!-- コンポーネント -->
<var name="--accent" value="--invoice-accent, #E2EEDA" />

<!-- 使う側の <book> の <head> -->
<var name="--invoice-accent" value="#DDEBF7" />
```

コンポーネントの中では、`bg-[--accent]` のように、`name` の名前で使います。

| コンポーネントの `value` | `<book>` に `--invoice-accent` があるとき | ないとき |
|---|---|---|
| `--invoice-accent, #E2EEDA` | `<book>` の値 | `#E2EEDA` |
| `#E2EEDA` | `#E2EEDA` | `#E2EEDA` |

- 先頭から見て、最初に使えるものを使います。`--a, --b, #E2EEDA` のように、いくつでも並べられます。
- 中で使う名前と同じでもかまいません（`name="--accent" value="--accent, #E2EEDA"`）。いくつものコンポーネントで同じ名前にすると、`<book>` の1行で全部の色が変わります。
- 並べて書けるのは、コンポーネントの `<var>` だけです。
- コンポーネントの中で使ったコンポーネントにも、`<book>` の値が届きます。1段ずつ渡す必要はありません。
