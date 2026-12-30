---
outline: 2
---

# 3. 1日の予定を並べる

1日に行く所は、1つではありません。日にちごとに、いくつもの予定を書けるようにします。

## 1日の中に、予定の配列を書く {#step1}

YAML のそれぞれの日に、`plans` を足します。

```yaml
# 春の京都.yaml
days:
  - name: 4月9日（金）
    area: 東山
    plans: # [!code ++]
      - time: 12:00 # [!code ++]
        place: 鴨川 # [!code ++]
        photo: images/kamogawa.jpg # [!code ++]
      - time: 14:00 # [!code ++]
        place: 清水寺 # [!code ++]
        photo: images/kiyomizu.jpg # [!code ++]
      - time: 17:00 # [!code ++]
        place: 東山の宿 # [!code ++]
  - name: 4月10日（土）
    area: 嵐山
    plans: # [!code ++]
      - time: 10:00 # [!code ++]
        place: 渡月橋 # [!code ++]
        photo: images/togetsukyo.jpg # [!code ++]
      - time: 12:00 # [!code ++]
        place: 天龍寺 # [!code ++]
        photo: images/tenryuji.jpg # [!code ++]
      - time: 17:00 # [!code ++]
        place: 東山の宿 # [!code ++]
  - name: 4月11日（日）
    area: 京都駅の近く
    plans: # [!code ++]
      - time: 10:00 # [!code ++]
        place: 東寺 # [!code ++]
        photo: images/toji.jpg # [!code ++]
```

`plans` は、予定の配列です。予定を1つずつ、時間（`time`）、場所（`place`）、写真（`photo`）のオブジェクトにしています。宿には、写真がありません。`days` という配列の中に、`plans` という配列が入った形です。

`plans` の中身は、`plans` より深く字下げします。どの日の予定なのかが、字下げで決まるためです。

## くり返しの中で、くり返す {#step2}

表の列を4つにして、`{{#each days as day}}` の中に、もう1つ `{{#each}}` を書きます。

```xml
<!-- 旅のしおり.xml -->
<head>
  <column address="A" width="18"/>
  <column address="B" width="30"/> // [!code --]
  <column address="B" width="10"/> // [!code ++]
  <column address="C" width="30"/> // [!code ++]
  <column address="D" width="20"/> // [!code ++]
</head>
<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
<cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>日にち</th><th>行き先</th> // [!code --]
    <th>日にち</th><th>時間</th><th>行き先</th><th>写真</th> // [!code ++]
  </tr>
  {{#each days as day}}
  {{#each day.plans as plan}} // [!code ++]
  <tr>
    <td class="text-center">{{ day.name }}</td>
    <td>{{ day.area }}</td> // [!code --]
    <td class="text-center">{{ plan.time }}</td> // [!code ++]
    <td>{{ plan.place }}</td> // [!code ++]
    <td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td> // [!code ++]
  </tr>
  {{/each}} // [!code ++]
  {{/each}}
</table>
```

`day.plans` は、「その日の `plans`」です。外側の `{{#each}}` が1日を選び、内側の `{{#each}}` が、その日の予定を1つずつ行にします。

| 外側の `day` | 内側の `plan` | できる行 |
|---|---|---|
| 4月9日（金） | 鴨川 | 4月9日（金）、12:00、鴨川 |
| | 清水寺 | 4月9日（金）、14:00、清水寺 |
| | 東山の宿 | 4月9日（金）、17:00、東山の宿 |
| 4月10日（土） | 渡月橋 | 4月10日（土）、10:00、渡月橋 |
| | … | |

内側の予定が終わると、外側が次の日に進みます。内側からは、`day.name` のように、外側の値も使えます。

写真のセルは、`{{#if plan.photo}}` で囲んで、写真のある予定にだけ `<img>` を書きます。

作ってみると、7つの予定が、写真と一緒に並びます。予定の数は、日によって違ってもかまいません。

## 遊んでみる {#play}

4月11日に、`time: 12:00`、`place: 京都タワー` の予定を足してみてください。

写真は、書かなくてもかまいません。試し終わったら、消しておきます。同じ日にちが何度も出てくるので、次は、[日にちのセルを1つにつなげます](/courses/layout/04-rowspan)。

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
      {{#each day.plans as plan}}
      <tr>
        <td class="text-center">{{ day.name }}</td>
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

```yaml
# 春の京都.yaml
template: 旅のしおり.xml
title: 春の京都
days:
  - name: 4月9日（金）
    area: 東山
    plans:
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
```
:::
