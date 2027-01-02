---
outline: 2
---

# 7. メモを読みやすくする

右端に「メモ」の列を作り、気を付けることを書けるようにします。

## メモの列を足す {#step1}

YAML の、必要な予定にだけ `memo` を書きます。

```yaml
# 春の京都.yaml
days:
  - name: 4月9日（金）
    area: 東山
    plans:
      - time: 9:00
        kind: 移動
        from: 東京駅
        to: 京都駅
        photo: images/fuji.jpg
        memo: 新幹線。富士山の見える席 # [!code ++]
      - time: 12:00
        place: 鴨川
        photo: images/kamogawa.jpg
        memo: 川べりでお弁当を食べる # [!code ++]
      - time: 14:00
        place: 清水寺
        photo: images/kiyomizu.jpg
        memo: 坂が多いので、歩きやすい靴で行く。雨が降ったら、先に三十三間堂へ行く # [!code ++]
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
        memo: 橋を渡った先の公園で休む # [!code ++]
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
        memo: 乗る前に、駅でお土産を買う # [!code ++]
```

XML に、5つ目の列を足します。

```xml
<!-- 旅のしおり.xml -->
<head>
  <column address="A" width="18"/>
  <column address="B" width="10"/>
  <column address="C" width="30"/>
  <column address="D" width="20"/>
  <column address="E" width="40"/> // [!code ++]
</head>
<cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
<cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
    <th>日にち</th><th>時間</th><th>行き先</th><th>写真</th> // [!code --]
    <th>日にち</th><th>時間</th><th>行き先</th><th>写真</th><th>メモ</th> // [!code ++]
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
    <td>{{#if plan.memo}}{{ plan.memo }}{{/if}}</td> // [!code ++]
  </tr>
  {{/each}}
  {{/each}}
</table>
```

`{{#if plan.memo}}` は、「メモがあるなら」という意味です。メモのない予定にそのまま `{{ plan.memo }}` と書くと、書き忘れとみなされて、「ログ」シートに残ります。

## 長いメモを、セルの中で折り返す {#wrap}

作ってみると、清水寺のメモが、表の右にはみ出しています。文が長くて、セルの幅に入りきらないからです。

幅に入りきらない文字を、セルの中で折り返すには、`wrap` というクラスを使います。

```xml
<!-- 旅のしおり.xml -->
<td>{{#if plan.memo}}{{ plan.memo }}{{/if}}</td> // [!code --]
<td class="wrap"> // [!code ++]
  {{#if plan.memo}}{{ plan.memo }}{{/if}} // [!code ++]
</td> // [!code ++]
```

作り直すと、清水寺のメモが、セルの中で2行になります。

## 「要予約」だけを赤くする {#step2}

席の予約が要る予定に、`reserve: true` を足します。東京駅から京都駅と、京都駅から東京駅の2つです。

```yaml
# 春の京都.yaml
- time: 9:00
  kind: 移動
  from: 東京駅
  to: 京都駅
  photo: images/fuji.jpg
  reserve: true # [!code ++]
  memo: 新幹線。富士山の見える席
```

メモの前に、赤い太字で「要予約」と出します。`<td>` の `class` に色を書くと、メモの文字も全部赤くなります。一部の文字だけを変えるときは、その文字を `<span>` で囲みます。

```xml
<!-- 旅のしおり.xml -->
<td class="wrap">
  {{#if plan.reserve}}<span class="font-bold text-[#B4532A]">要予約</span>{{/if}} // [!code ++]
  {{#if plan.memo}}{{ plan.memo }}{{/if}}
</td>
```

`class` に書ける文字の色や太さは、`<td>` のときと同じです。

## 日にちの下に、小さく行き先を書く {#step3}

3章からは、`area` を表に出していませんでした。日にちのセルの中で改行して、灰色の小さな文字で出します。

```xml
<!-- 旅のしおり.xml -->
{{#if i == 0}}
<td rowspan="{{ day.plans.length }}" class="text-center bg-[#FFFFFF]">{{ day.name }}</td> // [!code --]
<td rowspan="{{ day.plans.length }}" class="text-center bg-[#FFFFFF]"> // [!code ++]
  {{ day.name }}<br/><span class="text-9 text-[#8C8C8C]">{{ day.area }}</span> // [!code ++]
</td> // [!code ++]
{{/if}}
```

XML のファイルの中で改行しても、セルの中では改行になりません。改行したい所に、`<br/>` と書きます。

作ってみると、日にちの下に「東山」と小さく出ます。

次は、[宿と持ち物のシートを足します](/courses/layout/08-sheets)。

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
      <column address="E" width="40"/>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>日にち</th><th>時間</th><th>行き先</th><th>写真</th><th>メモ</th>
      </tr>
      {{#each days as day}}
      {{#each day.plans as plan, i}}
      <tr class="{{ plan.kind == '移動' or plan.kind == '宿' ? 'bg-[#F7F6F1]' : '' }}">
        {{#if i == 0}}
        <td rowspan="{{ day.plans.length }}" class="text-center bg-[#FFFFFF]">
          {{ day.name }}<br/><span class="text-9 text-[#8C8C8C]">{{ day.area }}</span>
        </td>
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
        <td class="wrap">
          {{#if plan.reserve}}<span class="font-bold text-[#B4532A]">要予約</span>{{/if}}
          {{#if plan.memo}}{{ plan.memo }}{{/if}}
        </td>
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
        reserve: true
        memo: 新幹線。富士山の見える席
      - time: 12:00
        place: 鴨川
        photo: images/kamogawa.jpg
        memo: 川べりでお弁当を食べる
      - time: 14:00
        place: 清水寺
        photo: images/kiyomizu.jpg
        memo: 坂が多いので、歩きやすい靴で行く。雨が降ったら、先に三十三間堂へ行く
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
        memo: 橋を渡った先の公園で休む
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
        reserve: true
        memo: 乗る前に、駅でお土産を買う
```
:::
