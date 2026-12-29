# 条件付き書式（condition）

セルの値によって、見た目を変えます。Excel の「条件付き書式」です。

```xml
<head>
  <condition name="result">
    <highlight match="OK" class="bg-[#C6EFCE]" />
    <highlight match="NG*" class="bg-[#FFC7CE] font-bold" />
  </condition>
</head>
```

```xml
<td condition="result">OK</td>
```

`<book>` の `<head>` に書くとブック全体で、`<component>` の `<head>` に書くと[その中だけ](/components/#scope)で使えます。`condition` は、`<cell>`、`<th>`、`<td>` に書けます。

`{{#if}}` はブックを作るときに決まり、`<condition>` はできたブックで値を変えるたびに変わります。

## いつ変えるか {#when}

`<highlight>` に、1つを書きます。

| 書き方 | 変わるとき |
|---|---|
| `match="OK"` | OK と等しい |
| `match="*OK*"` | OK を含む |
| `match="OK*"` / `match="*OK"` | OK で始まる / OK で終わる |
| `min="80"` / `max="20"` | 80 以上 / 20 以下 |
| `min="0" max="100"` | 0 から 100 の間 |
| `formula-r1c1="…"` | [式](#formula)が TRUE |

- `*` は、前と後ろだけに書けます。大文字と小文字は区別しません。
- `match="100"` は、数として比べます。`1,000` のように数でない文字があれば、文字として比べます。

## 式で決める（formula-r1c1） {#formula}

[R1C1 形式](/xml/formula#r1c1)の式を書きます。`RC` は自分のセル、`RC4` は同じ行の4列目（D列）です。

```xml
<!-- 期限（D列）を過ぎて、状態（E列）が「完了」でない -->
<highlight formula-r1c1='=AND(TODAY()>RC4,NOT(RC5="完了"))' class="bg-[#FFC7CE]" />
```

行の全部のセルに付けると、行ごと色が変わります。

| 書けないもの | 代わりの書き方 |
|---|---|
| `RC4<TODAY()` | `TODAY()>RC4` |
| `RC5<>"完了"` | `NOT(RC5="完了")` |
| `"` を含む式 | 属性を `'` で囲む |
| `=$D5<TODAY()`（A1 形式） | R1C1 形式で書く |

> [!NOTE] メモ
> `<` を書けないのは、XML ではタグの始まりの印だからです。属性の中でも使えません。
>
> A1 形式を書けないのは、番地が「条件を付けた範囲の左上」から数えられるためです。左上がどこになるかは、テンプレートからは分かりません。

予定表では、日付が作業の期間に入る所を塗れます。

```xml
<!-- 1行目の日付が、開始（B列）から終了（C列）の間 -->
<highlight formula-r1c1="=AND(R1C>=RC2,RC3>=R1C)" class="bg-[#9BC2E6]" />
```

動く例は、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) にあります。

## 使えるクラス {#class}

`bg-[…]`、`text-[#…]`、`font-bold`、`italic`、`underline`、`line-through`、`font-normal`、`not-italic`、`no-underline` と、[`<class>` と `<var>`](/xml/alias) の名前です。

## 決まり {#rule}

- 2つ以上に当てはまるときは、先に書いたほうを優先します。背景と太字のように、違うものなら両方が付きます。
- `<highlight>` は、`{{#each}}` でくり返せます。
- `<highlight>` の書き方に誤りがあるときや、`<head>` にない名前を使ったときは、それを使わずにログに残します。使えないクラスは、無視します。
- Excel が受け付けない式も、使わずにログに残します。
