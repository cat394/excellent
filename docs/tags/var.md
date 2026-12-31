# \<var>

色や大きさなどの値1つに、名前を付けます。何か所にも使う値を、1か所で変えられるようにします。`<book>` か `<component>` の `<head>` に書きます。

```xml
<book>
  <head>
    <var name="--main" value="#E2EEDA" />
    <var name="--big" value="18" />
  </head>
  <sheet name="sheet1">
    <cell address="A1" class="bg-[--main] text-[--big]">cell1</cell>
  </sheet>
</book>
```

## 属性

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| `name` | 名前。スペースは入れられない | `--` で始まる[文字](/attributes/values#text) | はい |
| `value` | 値。色は `#E2EEDA`、大きさは単位のない数 | [文字](/attributes/values#text) | はい |

## メモ

- クラスの `[ ]` の中に、`bg-[--main]` のように書きます。[`<class>`](/tags/class) の `value` にも書けます。
- 大きさのクラスは、ふだん `text-18` と書きますが、名前を使うときは `text-[--big]`、`h-[--big]`、`w-[--big]` と `[ ]` を付けます。
- `class` のほか（セルの文字や `width` など）には使えません。[const](/template/const) を使います。
- 名前のスコープについては、[スコープ](/scope)を参照してください。
- `<head>` にない名前を使うと、そのクラスを付けずにログに残します。
- 同じ名前を2回書くと、後に書いたほうを使い、ログに残します。
- XML のコメントの中に、`--main` は書けません。`--` は、コメントの終わりの印だからです。[注意点](/caveats#comment)を参照してください。

### コンポーネントの色を、使う側で変える {#component}

コンポーネントの `<var>` の `value` には、使う側の `<var>` の名前と、それがないときの値を、カンマで並べて書けます。使う側は、`<book>` でも、別のコンポーネントでもかまいません。

| コンポーネントの `value` | 使う側に `--list-accent` があるとき | ないとき |
|---|---|---|
| `--list-accent, #E2EEDA` | 使う側の値 | `#E2EEDA` |
| `#E2EEDA` | `#E2EEDA` | `#E2EEDA` |

- 先頭から見て、最初に使えるものを使います。`--a, --b, #E2EEDA` のように、いくつでも並べられます。
- コンポーネントが入れ子のときは、近い外側から順に探し、最後に `<book>` を見ます。間のコンポーネントに同じ名前がなければ、その外側の値が届くので、1段ずつ渡す必要はありません。
- 間のコンポーネントは、`<book>` から変えられるようにするかを選べます。
  - `name="--list-accent" value="#DDEBF7"`：この色に決まり、`<book>` からは変えられない
  - `name="--list-accent" value="--list-accent, #DDEBF7"`：`<book>` からも変えられる
- [`<slot />`](/tags/slot) に入れる中身では、中身を書いたファイルから外側へ探します。
- `name` と同じ名前でもかまいません（`name="--accent" value="--accent, #E2EEDA"`）。いくつものコンポーネントで同じ名前にすると、`<book>` の1行で全部の色が変わります。
- 並べて書けるのは、コンポーネントの `<var>` だけです。
- `value="{{ color }}"` のように、[渡した値](/tags/component#head-value)も書けます。

## 例

```xml
<!-- components/list-sheet.xml -->
<component>
  <head>
    <var name="--accent" value="--list-accent, #E2EEDA" />
  </head>
  <sheet name="sheet1">
    <cell address="A1" class="bg-[--accent]">cell1</cell>
  </sheet>
</component>
```

```xml
<!-- 使う側 -->
<book>
  <head>
    <import src="components/list-sheet.xml" />
    <!-- list-sheet の色を変える -->
    <var name="--list-accent" value="#DDEBF7" />
  </head>
  <list-sheet />
</book>
```
