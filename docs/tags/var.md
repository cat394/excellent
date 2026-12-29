# \<var>

色や大きさなどの値1つに、名前を付けます。[`<head>`](/tags/head) に書きます。

```xml
<head>
  <var name="--main" value="#E2EEDA" />
  <var name="--big" value="18" />
</head>
```

```xml
<th class="bg-[--main] text-[--big]">品名</th>
```

| 属性 | 決めること |
|---|---|
| `name` | 名前。`--` で始めます |
| `value` | 値。大きさには、数だけを書きます |

- `bg-[--main]`、`text-[--main]`、`border-[--main]`、`h-[--big]`、`w-[--big]` の形で使います。[`<class>`](/tags/class) の `value` にも書けます。
- `<head>` にない名前を使うと、ログに残します。

> [!NOTE] メモ
> XML のコメントの中に、`--main` は書けません。コメントには、`--` を付けずに `<!-- main は見出しの色 -->` と書きます（[理由](/caveats#comment)）。

## コンポーネントの色を変えられるようにする {#component}

コンポーネントの `<var>` の `value` に、`<book>` で使う名前と、それがないときの値を、カンマで並べます。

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
