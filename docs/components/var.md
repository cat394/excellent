# 変えられる変数（var）

コンポーネントの色などを、使う人が `<book>` で変えられるようにします。

コンポーネントの [`<var>`](/xml/alias) の `value` に、`var(--名前, 初めの値)` と書きます。

```xml
<!-- コンポーネント -->
<var name="--accent" value="var(--invoice-accent, #E2EEDA)" />

<!-- 使う側の <book> の <head> -->
<var name="--invoice-accent" value="#DDEBF7" />
```

コンポーネントの中では、`bg-[--accent]` のように、`name` の名前で使います。

| コンポーネントの `value` | `<book>` に `--invoice-accent` があるとき | ないとき |
|---|---|---|
| `var(--invoice-accent, #E2EEDA)` | `<book>` の値 | `#E2EEDA` |
| `#E2EEDA` | `#E2EEDA` | `#E2EEDA` |

- 中で使う名前と同じでもかまいません（`name="--accent" value="var(--accent, #E2EEDA)"`）。いくつものコンポーネントで同じ名前にすると、`<book>` の1行で全部の色が変わります。
- 初めの値は、省略できません。
- `var(…)` と書けるのは、コンポーネントの `<var>` の `value` だけです。
- コンポーネントの中で使ったコンポーネントにも、`<book>` の値が届きます。1段ずつ渡す必要はありません。
