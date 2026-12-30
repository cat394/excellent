---
outline: 2
---

# 4. 買う物をくり返す

買う物の名前も変数にしておくと、いちばん上だけを直せば済みます。でも、前の章と同じように書くと、買う物の数だけ変数が要ります。

```xml
{{const item1 = '豆腐'}}
{{const item2 = '鮭（1切れ）'}}
{{const item3 = '菜の花'}}
```

買う物が増えるたびに、新しい名前を考えて、変数を作ることになります。

## まとめて1つの名前を付ける {#list}

3つとも、同じ「買う物」です。そこで、1つずつ名前を付ける代わりに、全部を並べたものに、`items` という名前を1つだけ付けます。

このように、値を順番に並べたものを、**リスト**といいます。

## リストを作る {#step1}

リストは、角かっこ `[ ]` で囲んで作ります。`title` の下に、次の1行を足します。

```xml
{{const title = '今週の買い物'}}
{{const items = ['豆腐', '鮭（1切れ）', '菜の花']}} // [!code ++]
```

`=` の左が名前、右が値なのは、`title` と同じです。右側だけが、新しい書き方です。

| 書いたもの | 意味 |
|---|---|
| `[` と `]` | リストの始まりと終わり |
| `'豆腐'` など | リストに並べる値 |
| `,` | 値と値の区切り |

## 番号で取り出す {#index}

リストの値には、前から順に番号が付いています。番号は、0から数えます。

| 番号 | 値 |
|---|---|
| 0 | 豆腐 |
| 1 | 鮭（1切れ） |
| 2 | 菜の花 |

値を取り出すときは、リストの名前の後ろに、`[ ]` で番号を書きます。`{{ items[0] }}` は「豆腐」に置き換わります。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th>
  </tr>
  <tr class="h-24">
    <td>豆腐</td> // [!code --]
    <td>{{ items[0] }}</td> // [!code ++]
  </tr>
  <tr class="h-24">
    <td>鮭（1切れ）</td> // [!code --]
    <td>{{ items[1] }}</td> // [!code ++]
  </tr>
  <tr class="h-24">
    <td>菜の花</td> // [!code --]
    <td>{{ items[2] }}</td> // [!code ++]
  </tr>
</table>
```

作ってみると、前と同じ3行の表ができます。

## 行をくり返す {#step2}

3つの行は、番号が違うだけで、形は同じです。行の形を1回だけ書いて、番号のほうは excellent に進めてもらいます。

```xml
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>買う物</th>
  </tr>
  <tr class="h-24"> // [!code --]
    <td>{{ items[0] }}</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>{{ items[1] }}</td> // [!code --]
  </tr> // [!code --]
  <tr class="h-24"> // [!code --]
    <td>{{ items[2] }}</td> // [!code --]
  </tr> // [!code --]
  {{#each items as item}} // [!code ++]
  <tr class="h-24"> // [!code ++]
    <td>{{ item }}</td> // [!code ++]
  </tr> // [!code ++]
  {{/each}} // [!code ++]
</table>
```

くり返しも、二重の波かっこの中に書きます。

| 書いたもの | 意味 |
|---|---|
| `#each` | 「くり返します」と、excellent に伝える言葉 |
| `items` | くり返すリスト |
| `as item` | 取り出した値に、`item` という名前を付ける。名前は自分で決める |
| `{{/each}}` | くり返すのは、ここまで |

リストに並べた数だけ、間に書いた行がくり返されます。`item` には、0番から順に、値が1つずつ入ります。

| 回 | `item` に入る値 | できる行 |
|---|---|---|
| 1回目 | `items[0]` | `<td>豆腐</td>` |
| 2回目 | `items[1]` | `<td>鮭（1切れ）</td>` |
| 3回目 | `items[2]` | `<td>菜の花</td>` |

今度も、同じ3行の表ができます。

## 買う物を増やす {#step3}

リストに、卵とねぎを足します。

```xml
{{const items = ['豆腐', '鮭（1切れ）', '菜の花']}} // [!code --]
{{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}} // [!code ++]
```

表が5行になりました。`<tr>` は、どこも直していません。

次は、題名の下に、[買い物に行く日にちと店を書きます](/courses/intermediate/05-object)。

::: details ここまでのコード
```xml
<!-- 買い物帖.xml -->
<book>
  {{const title = '今週の買い物'}}
  {{const items = ['豆腐', '鮭（1切れ）', '菜の花', '卵（10個）', 'ねぎ']}}
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="24"/>
    </head>
    <cell address="A1" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td>{{ item }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
