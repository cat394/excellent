# クラスに名前を付ける（class、var）

クラスの組み合わせは `<class>` で、値1つは `<var>` で名前を付けます。

```xml
<head>
  <var name="--main" value="#E2EEDA" />
  <class name="t-head" value="font-bold border bg-[--main]" />
</head>
```

```xml
<th class="t-head">品名</th>
```

`<book>` の `<head>` に書くとブック全体で、`<component>` の `<head>` に書くと[その中だけ](/components/#scope)で使えます。

- `<class>` は、ほかのクラスと並べられます。後ろに書いたほうを優先します。
- `<var>` の名前は、`--` で始めます。`bg-[--main]`、`text-[--main]`、`border-[--main]`、`h-[--big]`、`w-[--big]` の形で使います。大きさには、数だけを書きます（`value="18"`）。
- YAML の値から名前を作れます（`class="color-{{ item.color }}"`）。
- `<head>` にない名前を使うと、ログに残します。
- コンポーネントでは、[使う人が変えられる変数](/components/overridable)も作れます。

> [!NOTE] メモ
> XML のコメントの中に、`--main` は書けません。コメントには、`--` を付けずに `<!-- main は見出しの色 -->` と書きます（[理由](/caveats#comment)）。
