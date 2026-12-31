# 三項演算子

三項演算子は、`{{#if}}` と `{{:else}}` と同じように、条件によって値を切り替えたいときに使える書き方です。切り替えるのが1つの値だけなら、`{{#if}}` と `{{:else}}` で書くよりも短く済みます。ただし、タグの切り替えには使えないので、[`{{#if}}`](/template/if)を使ってください。

`条件 ? 値1 : 値2` と書くと、条件が `true` なら `値1`、`false` なら `値2` になります。

```xml
<cell address="A1">{{ flag == true ? "flagはtrue" : "flagはfalse" }}</cell>
```

- `{{ }}`、属性、`{{const}}`、`{{#each}}` のどこにでも書けます。
- 条件に書ける記号は、[式](/template/expression)を参照してください。

## 役立つ場面 {#use}

表の行に、1行おきに色を付けるときに使えます。番号 `i` を2で割った余りは、0、1、0、1 と続くので、余りが1の行に色を付けます。

`{{#if}}` と `{{:else}}` では、次のように書きます。

```xml
<table address="A1">
  {{#each items as item, i}}
  {{#if i % 2 == 1}}
  <tr class="bg-[#F2F2F2]">
    <td>{{ item }}</td>
  </tr>
  {{:else}}
  <tr>
    <td>{{ item }}</td>
  </tr>
  {{/if}}
  {{/each}}
</table>
```

違うのは色だけなのに、同じ行を2回書いています。`<td>` を1つ足すときも、2か所に足さなければいけません。

三項演算子では、違う所だけを選べるので、行を1回書くだけで済みます。

```xml
<table address="A1">
  {{#each items as item, i}}
  <tr class="{{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}">
    <td>{{ item }}</td>
  </tr>
  {{/each}}
</table>
```

- 何も付けないときは、`''` と書きます。
- Excel で値を書き換えたときに色も変えたいときは、[`<condition>`](/tags/condition)を検討してください。

全部の行に付ける `class` は、`{{ }}` の外に書きます。次の行では、行の高さの `h-24` が全部の行に付き、色は1行おきに付きます。

```xml
<tr class="h-24 {{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }}">
```

### 注意事項 {#notes}

`0` は `true` として扱います。`== 1` を省くと、全部の行に色が付き、ログにも残りません。

```xml
<!-- 余りが0の行にも、1の行にも、色が付く -->
<tr class="{{ i % 2 ? 'bg-[#F2F2F2]' : '' }}">
```

`false` として扱う値は、[`{{#if}}`](/template/if#falsy)を参照してください。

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

## 3つ以上から選ぶ {#many}

`:` の後ろに、次の `条件 ? 値` を続けます。前から順に調べて、最初に `true` になった条件の値を選びます。

```xml
<!-- 10より多ければ「多い」、1から10なら「少ない」、0なら「なし」 -->
<cell address="A1">{{
  count > 10 ? '多い'
  : count > 0 ? '少ない'
  : 'なし'
}}</cell>
```

## 計算の順番 {#order}

`? :` は、`and` と `or` より後に計算します。`( )` で囲まなくても、条件の全体を先に調べます。

```xml
<!-- (flag1 and flag2) ? 'cell1' : 'cell2' と同じ -->
<cell address="A1">{{ flag1 and flag2 ? 'cell1' : 'cell2' }}</cell>
```

選ばなかった側は、計算しません。
