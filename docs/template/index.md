# テンプレートとYAML

変わる値を YAML に、表の形や色を XML に分けて書くと、同じ形のブックを何枚も作れます。値を入れて使う XML を、**テンプレート**と呼びます。

初めてのときは、先に[チュートリアルの中級](/guide/intermediate/01-open)を試すと、このページが読みやすくなります。

## まず動かす {#start}

新しいフォルダーに、次の2つのファイルを作ります。文字コードは UTF-8 です。

```yaml
# 見積書_A社.yaml
template: 見積書.xml
customer: 株式会社A
note: 納期は受注後2週間
items:
  - name: 部品A
    price: 1200
    qty: 3
  - name: 部品B
    price: 800
    qty: 5
```

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <head>
      <column address="B" width="16"/>
    </head>
    <cell address="A1" class="font-bold text-16">{{ customer }} 御中</cell>
    <table address="A3" class="border">
      <tr class="font-bold bg-[#E2EEDA]">
        <th>No</th><th>品名</th><th>単価</th><th>数量</th><th>金額</th>
      </tr>
      {{#each items as item, i}}
      <tr>
        <td type="number">{{ i + 1 }}</td>
        <td>{{ item.name }}</td>
        <td type="number" format="#,##0">{{ item.price }}</td>
        <td type="number">{{ item.qty }}</td>
        <td type="number" format="#,##0">{{ item.price * item.qty }}</td>
      </tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A+2">備考: {{ note }}</cell>{{/if}}
  </sheet>
</book>
```

「ブックを作る」で `見積書_A社.yaml` を選ぶと、`見積書_A社.xlsx` ができます。

| | A | B | C | D | E |
|---|---|---|---|---|---|
| **1** | **株式会社A 御中** | | | | |
| **2** | | | | | |
| **3** | **No** | **品名** | **単価** | **数量** | **金額** |
| **4** | 1 | 部品A | 1,200 | 3 | 3,600 |
| **5** | 2 | 部品B | 800 | 5 | 4,000 |
| **6** | | | | | |
| **7** | 備考: 納期は受注後2週間 | | | | |

この先の短い例は、`見積書.xml` の一部だけを載せたものです。`<sheet>` の中に書き足すか、同じ番地のものと置き換えて試します。ファイル名の付いた例は、それだけで動きます。

### このページで使う言葉 {#words}

| 言葉 | 意味 | 上の例 |
|---|---|---|
| キー | 値に付けた名前 | `customer`、`price` |
| リスト | `-` で並べたもの | `items` |
| 項目 | リストの1つ分 | 部品A の3行 |
| まとまり | 1つのキーの下に、字下げして集めた値 | [YAML の書き方](/template/yaml)の `customer` |

## 値を入れる `{{ 名前 }}` {#value}

`{{ }}` の中にキーを書くと、YAML の値が入ります。

```xml
<cell address="A1">{{ customer }} 御中</cell>
```

「株式会社A 御中」になります。値がないときは空にして、ログに残します。

まとまりの中の値は、`{{ customer.name }}` のように `.` でつなぎます。`{{ item.size.w }}` のように、いくつでもつなげます。

リストの件数は、`{{ items.length }}` です。

値に `&` や `<` があっても、YAML にはそのまま書けます。`{{` と `}}` の内側のスペースは、なくてもかまいません。

## くり返す `{{#each}}` {#each}

`{{#each リスト as 名前}}` から `{{/each}}` までを、項目の数だけくり返します。

```xml
<table address="A3">
  <tr><th>品名</th><th>単価</th></tr>
  {{#each items as item}}
  <tr><td>{{ item.name }}</td><td type="number">{{ item.price }}</td></tr>
  {{/each}}
</table>
```

| 品名 | 単価 |
|---|---|
| 部品A | 1200 |
| 部品B | 800 |

`as` の後ろの名前は、自分で決めます。`{{ item.キー }}` で、その項目の値を使います。くり返しの中にくり返しを書くときは、外側と別の名前にします。

### 番号を付ける {#index}

名前の後ろに `, i` と書くと、何回目かが `i` に入ります。0から数えるので、1から始めるときは `{{ i + 1 }}` と書きます。

```xml
{{#each items as item, i}}
<tr><td type="number">{{ i + 1 }}</td><td>{{ item.name }}</td></tr>
{{/each}}
```

### 決まった回数だけくり返す {#times}

リストの代わりに数を書くと、1からその数までくり返します。

```xml
{{#each 3 as n}}
<tr><td>{{ n }}</td><td></td></tr>
{{/each}}
```

`n` は、1、2、3 になります。

数の所には、YAML の数や[式](/template/expression)も書けます。0以下のときは、何も出しません。`{{#each 3 as n, i}}` と書くと、`i` には0からの番号が入ります。

次は、品物が少なくても、いつも10行の表にする例です。残りの数だけ、空の行を足します。

```xml
{{#each items as item, i}}
<tr><td>{{ i + 1 }}</td><td>{{ item.name }}</td></tr>
{{/each}}
{{#each 10 - items.length as n}}
<tr><td>{{ items.length + n }}</td><td></td></tr>
{{/each}}
```

## 切り替える `{{#if}}` {#if}

`{{#if 条件}}` から `{{/if}}` までは、条件が成り立つときだけ出ます。

```xml
{{#if note}}<cell address="A10">備考: {{ note }}</cell>{{/if}}
```

`見積書_A社.yaml` の `note` の行を消すと、「備考」が出なくなります。

成り立たないときに別のものを出すには、`{{:else}}` を使います。

```xml
{{#if note}}<cell address="A10">{{ note }}</cell>
{{:else}}<cell address="A10">備考なし</cell>
{{/if}}
```

条件には、`item.price >= 1000` のような[式](/template/expression)も書けます。

3つ以上に分けるときは、`{{:else if 条件}}` を足します。いくつでも書けます。上から順に調べて、最初に合った所だけを出します。

```xml
{{#if item.price >= 1000}}<td class="bg-[#FFC7CE]">高い</td>
{{:else if item.price >= 500}}<td class="bg-[#FFEB9C]">ふつう</td>
{{:else}}<td>安い</td>
{{/if}}
```

### 「ない」とみなす値 {#falsy}

`{{#if 名前}}` のように名前だけを書いたとき、成り立たないのは次の4つです。

- YAML にない
- 空（スペースだけのときも）
- 空のリスト
- `false`（`False`、`FALSE` も）

> [!IMPORTANT] 注意
> `0`、`no`、`off`、`null`、`なし` は、「ある」とみなします。数は、比べて書きます。

| 書き方 | 値が0や空のとき |
|---|---|
| `{{#if discount}}` | `discount: 0` でも出る |
| `{{#if discount > 0}}` | `discount: 0` なら出ない |
| `{{#if items.length}}` | 0件でも出る |
| `{{#if items}}` | 0件なら出ない |

## コメント {#comment}

テンプレートの `<!-- … -->` は、値を入れる前に取り除きます。コメントの中の `{{ }}` は、動きません。

## 続きのページ {#next}

| したいこと | ページ |
|---|---|
| 計算する、比べる、条件で見た目を変える | [式と名前](/template/expression) |
| 日付を並べる、同じ値ごとにまとめる | [日付とグループ](/template/functions) |
| 何行もある値や、`:` の入った値を書く | [YAML の書き方](/template/yaml) |
| YAML の書き間違いを見つける | [値の宣言](/template/param) |
| 数量を直したら金額も変わるようにする | [Excel の式](/xml/formula) |
