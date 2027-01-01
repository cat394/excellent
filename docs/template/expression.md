# 式

`{{ 式 }}` と書いた所に、式の結果が入ります。式は、[`{{#if}}`](/template/if) の条件にも書けます。

```xml
<sheet name="sheet1">
  <cell address="A1">{{ name1 }}</cell>
  <cell address="A2">{{ value1 * 2 }}</cell>
  <cell address="A3">{{ value1 > 0 ? value1 : '-' }}</cell>
  <cell address="A{{ items.length + 4 }}">cell1</cell>
</sheet>
```

| 書き方 | 入るもの |
|---|---|
| `{{ name1 }}` | YAML の `name1` の値 |
| `{{ item.name }}` | オブジェクトの中の値。`.` はいくつでもつなげる |
| `{{ items[0] }}` `{{ items[i] }}` | 配列から、[番号](#index)で取り出した値 |
| `{{ item[key] }}` | オブジェクトから、`key` の値を[キーの名前](#key)にして取り出した値 |
| `{{ items.length }}` | 配列の件数 |

| 記号 | すること |
|---|---|
| `+` `-` `*` `/` `( )` | 計算する。`*` と `/` を先に計算する |
| `%` | 割った余り。`*` や `/` と同じ順に計算する |
| `==` `!=` | 等しい、等しくない |
| `>` `>=` | より大きい、以上 |
| `and` `or` | かつ、または。小文字で書く。`and` を先に計算する |
| `条件 ? 値 : 値` | 成り立てば前の値、成り立たなければ後ろの値 |
| `'文字'` `"文字"` | 文字。属性の中では `'…'` を使う |
| `true` `false` | 真偽値。`{{#if done == true}}`、`{{const flag = true}}` のように書く |

「より小さい」は、左右を入れ替えて `1000 > value1` と書きます。`<` は、そのままでは書けません。

> [!NOTE] 理由
> テンプレートは、値を入れる前に XML として読みます。XML では `<` がタグの始まりなので、`{{ }}` の中でも読めなくなり、`<param>` と `<import>` が効きません。`&lt;` と書く方法もあります。`>` は、そのまま書けます。

答えは、ブックを作るときに決まります。できたブックで計算し直すには、[Excel の式](/attributes/type#formula)を使います。

## 配列の番号 {#index}

```xml
<sheet name="sheet1">
  {{const items = [{name: 'item1'}, {name: 'item2'}]}}
  <cell address="A1">{{ items[0].name }}</cell>
  {{#each 4 as n, i}}
  <!-- 0、1、0、1 と、順番にくり返す -->
  <cell address="B{{ n }}">{{ items[i % items.length].name }}</cell>
  {{/each}}
</sheet>
```

- 番号は、0から数えます。`{{#each}}` の[番号](/template/each)も同じです。
- `[ ]` の中には、数、名前、計算を書けます。`items[i + 1]` は次の値、`items[items.length - 1]` は最後の値です。
- 取り出した値がオブジェクトなら `items[0].name`、配列なら `items[0][1]` と続けられます。
- ない番号は、[値がないとき](#missing)と同じです。

## オブジェクトのキー {#key}

`[ ]` の中に文字を書くと、オブジェクトから、その名前のキーの値を取り出します。取り出すキーを、値で決めるときに使います。

```xml
<sheet name="sheet1">
  {{const item = {name: 'item1', price: 100}}}
  {{#each ['name', 'price'] as key, i}}
  <cell address="A{{ i + 1 }}">{{ item[key] }}</cell>
  {{/each}}
</sheet>
```

- `item['name']` は `item.name` と同じです。キーが決まっているときは、`item.name` と書けます。
- ないキーは、[値がないとき](#missing)と同じです。

## 計算 {#calculate}

- 割り切れないときは、そのままの桁で入ります。見せる桁は [`format`](/attributes/format) で決めます。
- キーに `-`、`?`、`:`、`,`、`[`、`]`、`{`、`}` は使えません（`unit-price` ではなく `unit_price`）。引き算、`? :`、配列、オブジェクトと見分けられないためです。
- 数字でない値の計算と、0で割ったときは、式の全体を空にしてログに残します。Excel のエラーと同じく、`1 / 0 == 0 ? 'A' : 'B'` も空です。`{{#if}}` では、成り立たないことにします。

## 比べ方 {#compare}

- 小数は、Excel と同じ15桁で比べます。`0.1 + 0.2 == 0.3` は成り立ちます。
- 両方が数字なら数として、そうでなければ文字として比べます。大文字と小文字は区別します。Excel の `=` は区別しないので、結果が変わります。
- 日付は、文字として比べます。`2027-01-09` のように、2けたにそろえて書きます。

## `and`、`or`、`? :` {#logic}

- 名前だけを書いたときは、`{{#if 名前}}` と[同じ決まり](/template/if#falsy)です。配列は、1件以上あるときに成り立ちます。
- 要らない側は計算しません。`b != 0 and 10 / b > 1` は、`b` が0でもログに残りません。
- `? :` は、`and` と `or` より後に計算します。`:` の後ろに、`? :` を続けられます。
- `? :` では、配列やオブジェクトも選べます（`{{const list = flag ? items1 : items2}}`）。[直接書いた配列](/template/const#literal)も選べます（`flag ? items1 : []`）。

## 条件でクラスを付ける {#class}

```xml
<sheet name="sheet1">
  <table address="A1">
    {{#each items as item, i}}
    <!-- 1行おきに色を付ける -->
    <tr class="{{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}">
      <td>{{ item.name }}</td>
    </tr>
    {{/each}}
  </table>
</sheet>
```

できたブックで値を直したときにも変えるときは、[`<condition>`](/tags/condition) を参照してください。

## 関数 {#function}

渡した値から配列を作る関数が、2つあります。[`dates`](/functions/dates) は日付を並べ、[`group`](/functions/group) は同じ値ごとにまとめます。

| 書ける所 | 例 |
|---|---|
| [`{{const}}`](/template/const) | `{{const days = dates(start, end)}}` |
| [`{{#each}}`](/template/each) | `{{#each dates(start, end) as day}}` |
| [コンポーネントの属性](/tags/component#attributes) | `items="{{ dates(start, end) }}"` |
| 式の中 | `{{const days = flag ? dates(start, end) : []}}` |

- 引数には、式を書けます。
- 後ろに `.length`、番号、キーを続けられます（`dates(start, end).length`、`group(items, 'type')[0].key`）。
- `{{#each}}` の中で何度使っても、同じ配列は作り直しません。
- YAML に同じ名前のキーがあっても、ぶつかりません。すぐ後ろに `(` があるものだけを、関数として読みます。

## 書き方の誤り {#error}

1つの式の中の誤りは、その式を空にして、ログに残します。ブックは作ります。`{{#if}}` では成り立たないことにし、`{{#each}}` では何も出しません。

| 例 | 誤り |
|---|---|
| `{{ (1 + 2 }}` `{{ items[0 }}` `{{ 'item1 }}` | カッコや引用符を閉じていない |
| `{{ 1 + }}` `{{ value1 = 1 }}` `{{ a && b }}` | 値が足りない、使えない記号がある |
| `{{ 1.2.3 }}` | 数として読めない。文字は `'1.2.3'` と囲む |
| `{{ dates(start) }}` | 関数の引数が足りない |

次の誤りは、ほかの所にも影響するので、ブックを作らずに中止します。

| 例 | 誤り |
|---|---|
| `{{ name1 }`、`{{/if}}` がない | どこまでがその書き方なのか、決められない |
| `{{const true = 1}}` `{{#each items as 1}}` | 名前に使えない。名前には、空白、`.`、`,`、カッコ、上の[計算の記号](#calculate)、数字で始まるもの、`true`、`false` を使えない |

## 値がないとき {#missing}

| 書き方 | 起きること |
|---|---|
| `{{ name1 }}` | 空にして、ログに残す |
| `{{ flag ? name1 : '-' }}` | `name1` を選んだら、空にして、ログに残す |
| `{{ name1 == 'item1' }}` | 空の値として比べる。ログには残らない |
| `{{ name1 * 2 }}` | 空にして、ログに残す |

名前の打ち間違いも、同じです。YAML の側の打ち間違いは、[`<param>`](/tags/param) で見つけられます。
