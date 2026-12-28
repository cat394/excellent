# テンプレートとYAML

変わる値を YAML に、形や色を XML に分けて書きます。値を入れて使う XML を、テンプレートと呼びます。

```yaml
# 見積書_A社.yaml
template: 見積書.xml
customer: 株式会社A
items:
  - name: 部品A
    price: 1200
  - name: 部品B
    price: 800
```

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <cell address="A1">{{ customer }} 御中</cell>
    <table address="A3">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.price }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

「ブックを作る」では、YAML のほうを選びます。ブックの名前は、YAML の名前と同じになります。

## 値を入れる `{{ 名前 }}` {#value}

| 書き方 | 入るもの |
|---|---|
| `{{ customer }}` | YAML の `customer` の値 |
| `{{ customer.name }}` | まとまりの中の値。`.` はいくつでもつなげます |
| `{{ items.length }}` | リストの件数 |
| `{{ item.price * 2 }}` | [式](/template/expression)の結果 |

- 値がないときは空にして、ログに残します。
- 値の `&` や `<` は、YAML にそのまま書けます。

## ほかの書き方 {#list}

| 書き方 | すること |
|---|---|
| [`{{#each items as item}}`](/template/each) | くり返す |
| [`{{#if note}}`](/template/if) | あるときだけ出す、切り替える |
| [`{{const total = price * qty}}`](/template/const) | 名前を付ける |
| [`price * qty`、`qty >= 10`](/template/expression) | 計算する、比べる |
| [`dates(…)`、`group(…)`](/functions/) | 日付を並べる、まとめる |

## コメント {#comment}

テンプレートの `<!-- … -->` は、値を入れる前に取り除きます。中の `{{ }}` は動きません。

> [!NOTE] メモ
> コメントの中に、`--` は書けません。XML の決まりで、`--` はコメントの終わり（`-->`）の印に使われるためです。変数の `--main` のことを書くときは、`main` と書きます。
