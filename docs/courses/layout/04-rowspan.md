---
outline: 2
---

# 4. 日にちのセルをつなげる

同じ日の行を、1つの長い日にちのセルにまとめます。

<div class="sheet">
<table>
<thead><tr><td></td><th scope="col">A</th><th scope="col">B</th><th scope="col">C</th></tr></thead>
<tbody>
<tr class="head"><th scope="row">3</th><td>日にち</td><td>時間</td><td>行き先</td></tr>
<tr><th scope="row">4</th><td rowspan="3">4月9日（金）</td><td>12:00</td><td>鴨川</td></tr>
<tr><th scope="row">5</th><td>14:00</td><td>清水寺</td></tr>
<tr><th scope="row">6</th><td>17:00</td><td>東山の宿</td></tr>
</tbody>
</table>
</div>

## 縦に並んだセルをつなげる書き方 {#rowspan}

縦につなげるには、いちばん上のセルに `rowspan` を書きます。上の表を、くり返しを使わずに書くと、こうなります。

```xml
<tr>
  <td rowspan="3">4月9日（金）</td>
  <td>12:00</td>
  <td>鴨川</td>
</tr>
<tr>
  <td>14:00</td>
  <td>清水寺</td>
</tr>
<tr>
  <td>17:00</td>
  <td>東山の宿</td>
</tr>
```

`rowspan="3"` は、「3行分つなげる」という意味です。横につなげる `colspan` の、縦の形です。

2行目と3行目には、日にちの `<td>` を書きません。その場所は、上から伸びたセルが使っているためです。

しおりの表も、これと同じ形にします。必要なのは、次の2つです。

- 日にちの `<td>` を、その日の最初の行にだけ書く
- `rowspan` に、その日の予定の数を入れる

## 日にちのセルを、その日の予定の数だけつなげる {#step1}

```xml
<!-- 旅のしおり.xml -->
{{#each day.plans as plan}} // [!code --]
{{#each day.plans as plan, i}} // [!code ++]
<tr>
  <td class="text-center">{{ day.name }}</td> // [!code --]
  {{#if i == 0}} // [!code ++]
  <td rowspan="{{ day.plans.length }}" class="text-center">{{ day.name }}</td> // [!code ++]
  {{/if}} // [!code ++]
  <td class="text-center">{{ plan.time }}</td>
```

`as plan, i` と書くと、`i` に、何番目の予定かが入ります。番号は、[基礎②の4章](/courses/basics-2/04-array#index)の配列と同じで、0から始まります。

`==` は、「左と右が同じなら」という意味です。`{{#if i == 0}}` で囲んだ日にちの `<td>` は、その日の最初の予定のときにだけ書かれます。

`day.plans.length` は、`day.plans` に入っているものの数です。4月9日は予定が3つなので、`rowspan="3"` になります。

作り直すと、日にちが3つのセルにまとまります。予定を足したり消したりしても、つなげる数は自動で合います。

次は、[移動の予定を足します](/courses/layout/05-else)。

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
      <tr>
        {{#if i == 0}}
        <td rowspan="{{ day.plans.length }}" class="text-center">{{ day.name }}</td>
        {{/if}}
        <td class="text-center">{{ plan.time }}</td>
        <td>{{ plan.place }}</td>
        <td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```

`春の京都.yaml` は、[3章](/courses/layout/03-plans)から変わっていません。
:::
