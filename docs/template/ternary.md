# 三項演算子

`条件 ? 値1 : 値2` と書くと、条件が成り立てば `値1`、成り立たなければ `値2` になります。

```xml
<!-- book.xml -->
<book>
  {{const count = 3}}
  <sheet name="sheet1">
    <!-- count は3なので、「在庫あり」 -->
    <cell address="A1">{{ count > 0 ? '在庫あり' : '在庫なし' }}</cell>
  </sheet>
</book>
```

- `{{ }}`、属性、`{{const}}`、`{{#each}}` のどこにでも書けます。
- 3つから選ぶときは、`:` の後ろに続けて `count > 10 ? '多い' : count > 0 ? '少ない' : 'なし'` と書きます。
- 選べるのは値だけです。タグを書き分けるときは、[`{{#if}}`](/template/if)を使います。
- `and` と `or` より後に計算します。選ばなかった側は計算しません。

条件に書ける記号は、[式](/template/expression)を参照してください。

## 1行おきに色を付ける {#stripe}

`class` を選びます。番号 `i` を2で割った余りは、0、1、0、1 と続くので、1の行だけに色が付きます。

```xml
<!-- book.xml -->
<book>
  {{const items = ['item1', 'item2', 'item3', 'item4']}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- item2 と item4 の行に、色が付く -->
      {{#each items as item, i}}
      <tr class="{{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}">
        <td>{{ item }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 何も付けないときは、`''` と書きます。
- いつも付ける `class` は、`class="h-24 {{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}"` のように、外に書きます。
- できたブックで値を直したときにも変えるときは、[`<condition>`](/tags/condition)を参照してください。

## 配列を選ぶ {#array}

文字や数と同じように、配列やオブジェクトも選べます。

```xml
<!-- book.xml -->
<book>
  {{const flag = true}}
  {{const items1 = ['item1', 'item2']}}
  {{const items2 = ['item3', 'item4', 'item5']}}
  <sheet name="sheet1">
    <table address="A1">
      <!-- flag は true なので、item1 と item2 の2行 -->
      {{#each flag ? items1 : items2 as item}}
      <tr><td>{{ item }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 何もくり返さないときは、`flag ? items1 : []` と、[配列を直接](/template/const#literal)書きます。

## 注意事項 {#notes}

### `0` は「ある」とみなす {#zero}

`== 1` を省くと、全部の行に色が付きます。ログには残りません。

```xml
<!-- 余りが0の行にも、1の行にも、色が付く -->
<tr class="{{ i % 2 ? 'bg-[#F2F2F2]' : '' }}">
```

「ない」とみなす値は、[`{{#if}}`](/template/if#falsy)を参照してください。

### `:` は省略できない {#else}

`:` の後ろを書かないと、空になります。

```xml
<!-- count が3でも、空になる -->
<cell address="A1">{{ count > 0 ? '在庫あり' }}</cell>
```

```text
式「count > 0 ? '在庫あり'」: 「?」の後ろに「:」が足りません。
```

### 文字は `'…'` で囲む {#quote}

囲まないと、名前として読みます。その名前の値がないので、空になります。

```xml
<cell address="A1">{{ count > 0 ? 在庫あり : 在庫なし }}</cell>
```

```text
「count > 0 ? 在庫あり : 在庫なし」の値がないため、空にしました。
```
