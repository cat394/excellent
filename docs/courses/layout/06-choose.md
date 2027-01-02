---
outline: 2
---

# 6. 移動と宿の行に色を付ける

電車に乗る時間と、宿に入る時間は、遅れると困ります。見落とさないように、その行の背景に薄い色を付けます。

## 移動の行に色を付ける {#step1}

`class` に入れる値を、予定の種類で変えます。値を2つのうちから選ぶときは、`? :` を使います。

```text
{{ 条件 ? '合うときの値' : '合わないときの値' }}
```

#ifブロックと `{{:else}}` を、1つの値のために短くした書き方です。

```xml
<!-- 旅のしおり.xml -->
{{#each day.plans as plan, i}}
<tr> // [!code --]
<tr class="{{ plan.kind == '移動' ? 'bg-[#F7F6F1]' : '' }}"> // [!code ++]
```

`<tr>` には、次のように書かれます。

| `kind` | 書かれるもの |
|---|---|
| 移動 | `<tr class="bg-[#F7F6F1]">` |
| 宿、なし | `<tr class="">` |

`' '` の中に何も書かないと、空の値になります。`class=""` は、何も書かないのと同じです。

`class="…"` の中なので、値は `" "` ではなく `' '` で囲みます。

## 日にちのセルに付いた色を消す {#white}

作ってみると、移動の行に色が付きました。ところが、4月9日の日にちのセルまで、4行分、全部に色が付いています。このセルは、移動の行から始まって、下まで伸びているからです。

日にちのセルには、`bg-[#FFFFFF]` で、白を付けます。行とセルの両方に背景があるときは、セルのほうが使われます。

```xml
<!-- 旅のしおり.xml -->
{{#if i == 0}}
<td rowspan="{{ day.plans.length }}" class="text-center">{{ day.name }}</td> // [!code --]
<td rowspan="{{ day.plans.length }}" class="text-center bg-[#FFFFFF]">{{ day.name }}</td> // [!code ++]
{{/if}}
```

作り直すと、日にちのセルが白に戻ります。

## 宿の行にも色を付ける {#step2}

「移動か、宿なら」という条件にするには、2つの条件を `or` でつなげます。

```xml
<!-- 旅のしおり.xml -->
<tr class="{{ plan.kind == '移動' ? 'bg-[#F7F6F1]' : '' }}"> // [!code --]
<tr class="{{ plan.kind == '移動' or plan.kind == '宿' ? 'bg-[#F7F6F1]' : '' }}"> // [!code ++]
```

`or` は、どちらか1つでも合えば、合ったことになります。

`plan.kind ==` は、2回とも書きます。`plan.kind == '移動' or '宿'` とは書けません。

作ってみると、移動の3行と、宿の2行に、薄い色が付きます。

次は、[長いメモを書けるようにします](/courses/layout/07-memo)。

::: details ここまでのコード
```xml
<!-- 旅のしおり.xml -->
<book>
  <sheet name="予定">
    <head>
      <column address="A" width="18"/>
      <column address="B" width="10"/>
      <column address="C" width="30"/>
      <column address="D" width="20"/>
    </head>
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>日にち</th><th>時間</th><th>行き先</th><th>写真</th>
      </tr>
      {{#each days as day}}
      {{#each day.plans as plan, i}}
      <tr class="{{ plan.kind == '移動' or plan.kind == '宿' ? 'bg-[#F7F6F1]' : '' }}">
        {{#if i == 0}}
        <td rowspan="{{ day.plans.length }}" class="text-center bg-[#FFFFFF]">{{ day.name }}</td>
        {{/if}}
        <td class="text-center">{{ plan.time }}</td>
        {{#if plan.kind == '移動'}}
        <td>{{ plan.from }} → {{ plan.to }}</td>
        {{:else if plan.kind == '宿'}}
        <td>{{ plan.place }}に泊まる</td>
        {{:else}}
        <td>{{ plan.place }}</td>
        {{/if}}
        <td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```

`春の京都.yaml` は、[5章](/courses/layout/05-else)から変わっていません。
:::
