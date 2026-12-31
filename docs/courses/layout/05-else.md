---
outline: 2
---

# 5. 種類によって書き方を変える

しおりに、電車での移動も入れます。移動には「どこから」と「どこへ」の2つの場所があるので、`東京駅 → 京都駅` のように書きます。

## 移動の予定を足す {#step1}

YAML に、移動の予定を3つ足します。

```yaml
# 春の京都.yaml
days:
  - name: 4月9日（金）
    area: 東山
    plans:
      - time: 9:00 # [!code ++]
        kind: 移動 # [!code ++]
        from: 東京駅 # [!code ++]
        to: 京都駅 # [!code ++]
        photo: images/fuji.jpg # [!code ++]
      - time: 12:00
        place: 鴨川
        photo: images/kamogawa.jpg
      - time: 14:00
        place: 清水寺
        photo: images/kiyomizu.jpg
      - time: 17:00
        place: 東山の宿
  - name: 4月10日（土）
    area: 嵐山
    plans:
      - time: 9:30 # [!code ++]
        kind: 移動 # [!code ++]
        from: 京都駅 # [!code ++]
        to: 嵯峨嵐山駅 # [!code ++]
      - time: 10:00
        place: 渡月橋
        photo: images/togetsukyo.jpg
      - time: 12:00
        place: 天龍寺
        photo: images/tenryuji.jpg
      - time: 17:00
        place: 東山の宿
  - name: 4月11日（日）
    area: 京都駅の近く
    plans:
      - time: 10:00
        place: 東寺
        photo: images/toji.jpg
      - time: 14:00 # [!code ++]
        kind: 移動 # [!code ++]
        from: 京都駅 # [!code ++]
        to: 東京駅 # [!code ++]
```

ほかの予定と見分けるために、`kind: 移動` と書きました。`kind` は「種類」という意味で付けた名前です。`place` の代わりに、`from`（どこから）と `to`（どこへ）を書いています。1つ目には、新幹線から見える富士山の写真も付けました。

## 移動と、そうでないものを分ける {#step2}

条件に合わないときの書き方も決めるには、`{{#if}}` の中に `{{:else}}` を書きます。

```text
{{#if 条件}}条件に合うときに出すもの{{:else}}合わないときに出すもの{{/if}}
```

行き先のセルを、2つに分けます。

```xml
<!-- 旅のしおり.xml -->
{{#if plan.kind == '移動'}} // [!code ++]
<td>{{ plan.from }} → {{ plan.to }}</td> // [!code ++]
{{:else}} // [!code ++]
<td>{{ plan.place }}</td>
{{/if}} // [!code ++]
<td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td>
```

`kind` が「移動」の行には、上の `<td>` が書かれます。清水寺のように `kind` のない行は、条件に合わないので、`{{:else}}` の下の `<td>` が書かれます。どちらか1つだけなので、列の数は変わりません。

作ってみると、`東京駅 → 京都駅` と `清水寺` が、同じ列に並びます。

## 宿も分ける {#step3}

宿は、「東山の宿に泊まる」と出します。YAML の2つの宿に、`kind: 宿` を足します。

```yaml
# 春の京都.yaml
- time: 17:00
  kind: 宿 # [!code ++]
  place: 東山の宿
```

3つに分けるときは、間に `{{:else if 条件}}` を書きます。

```xml
<!-- 旅のしおり.xml -->
{{#if plan.kind == '移動'}}
<td>{{ plan.from }} → {{ plan.to }}</td>
{{:else if plan.kind == '宿'}} // [!code ++]
<td>{{ plan.place }}に泊まる</td> // [!code ++]
{{:else}}
<td>{{ plan.place }}</td>
{{/if}}
<td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td>
```

上から順に調べて、最初に合った所だけが書かれます。

| `kind` | 書かれるセル |
|---|---|
| 移動 | `東京駅 → 京都駅` |
| 宿 | `東山の宿に泊まる` |
| なし | `清水寺` |

`{{:else if}}` は、いくつでも書けます。`{{:else}}` は、最後に1つだけです。

次は、[移動と宿の行に色を付けます](/courses/layout/06-choose)。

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

```yaml
# 春の京都.yaml
template: 旅のしおり.xml
title: 春の京都
days:
  - name: 4月9日（金）
    area: 東山
    plans:
      - time: 9:00
        kind: 移動
        from: 東京駅
        to: 京都駅
        photo: images/fuji.jpg
      - time: 12:00
        place: 鴨川
        photo: images/kamogawa.jpg
      - time: 14:00
        place: 清水寺
        photo: images/kiyomizu.jpg
      - time: 17:00
        kind: 宿
        place: 東山の宿
  - name: 4月10日（土）
    area: 嵐山
    plans:
      - time: 9:30
        kind: 移動
        from: 京都駅
        to: 嵯峨嵐山駅
      - time: 10:00
        place: 渡月橋
        photo: images/togetsukyo.jpg
      - time: 12:00
        place: 天龍寺
        photo: images/tenryuji.jpg
      - time: 17:00
        kind: 宿
        place: 東山の宿
  - name: 4月11日（日）
    area: 京都駅の近く
    plans:
      - time: 10:00
        place: 東寺
        photo: images/toji.jpg
      - time: 14:00
        kind: 移動
        from: 京都駅
        to: 東京駅
```
:::
