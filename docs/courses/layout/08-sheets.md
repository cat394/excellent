---
outline: 2
---

# 8. 宿と持ち物のシートを足す

しおりに、シートを2枚足します。宿の電話番号などを書いた「宿」と、「持ち物」です。

## 値を書く {#step1}

YAML のいちばん下に、`inn` と `bags` を足します。

```yaml
# 春の京都.yaml
inn:
  name: 東山の宿
  phone: 075-000-0000
  check_in: 15:00
  check_out: 10:00
bags:
  - name: 着る物
    items:
      - 上着
      - 着がえ 2日分
      - 歩きやすい靴
  - name: 小物
    items:
      - 充電器
      - 折りたたみ傘
```

`inn` は、宿のオブジェクトです。`bags` は配列で、その中に `items` という配列が入っています。3章の `days` と `plans` と、同じ形です。

`items` には、オブジェクトではなく、物の名前だけを並べました。

## シートを足す {#step2}

`</book>` の前に、2枚のシートを足します。

```xml
<!-- 旅のしおり.xml -->
  </sheet>
  <sheet name="宿"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="14"/> // [!code ++]
      <column address="B" width="40"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">宿</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code ++]
      <tr><th>名前</th><td>{{ inn.name }}</td></tr> // [!code ++]
      <tr><th>電話</th><td>{{ inn.phone }}</td></tr> // [!code ++]
      <tr><th>時間</th><td>{{ inn.check_in }} から入れる<br/>{{ inn.check_out }} までに出る</td></tr> // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
  <sheet name="持ち物"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="14"/> // [!code ++]
      <column address="B" width="40"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">持ち物</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code ++]
      {{#each bags as bag}} // [!code ++]
      {{#each bag.items as item, i}} // [!code ++]
      <tr> // [!code ++]
        {{#if i == 0}} // [!code ++]
        <th rowspan="{{ bag.items.length }}">{{ bag.name }}</th> // [!code ++]
        {{/if}} // [!code ++]
        <td>{{ item }}</td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
      {{/each}} // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

「宿」の時間のセルでは、`<br/>` で、入れる時間と出る時間を2行に分けています。

「持ち物」では、「予定」と同じく、くり返しを2つ重ね、最初の行にだけ `rowspan` の付いた `<th>` を書いています。`items` には名前だけが並んでいるので、`item.name` ではなく、`{{ item }}` と書きます。

## 表を見やすくする {#step3}

このままだと、2枚とも白い表です。見出しに色を付け、行を高くします。

「宿」は、黄土色にします。急いでいるときに見る電話番号は、大きな太字にします。

```xml
<!-- 旅のしおり.xml -->
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr><th>名前</th><td>{{ inn.name }}</td></tr> // [!code --]
  <tr><th>電話</th><td>{{ inn.phone }}</td></tr> // [!code --]
  <tr><th>時間</th><td>{{ inn.check_in }} から入れる<br/>{{ inn.check_out }} までに出る</td></tr> // [!code --]
  <tr class="h-30"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">名前</th><td>{{ inn.name }}</td></tr> // [!code ++]
  <tr class="h-30"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">電話</th><td class="text-14 font-bold">{{ inn.phone }}</td></tr> // [!code ++]
  <tr class="h-48"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">時間</th><td>{{ inn.check_in }} から入れる<br/>{{ inn.check_out }} までに出る</td></tr> // [!code ++]
</table>
```

「持ち物」は、青にします。いちばん上に見出しの行を、右に「確認」の列を足します。`□` を並べておくと、印刷したときに、入れた物から印を付けられます。

```xml
<!-- 旅のしおり.xml -->
<head>
  <column address="A" width="14"/>
  <column address="B" width="40"/>
  <column address="C" width="10"/> // [!code ++]
</head>
<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">持ち物</cell> // [!code --]
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">持ち物</cell> // [!code ++]
<table address="A3" class="align-middle border border-[#CFCCC2]">
  <tr class="text-center h-24 text-[#2F6690] bg-[#DEEAF3]"> // [!code ++]
    <th>種類</th><th>持ち物</th><th>確認</th> // [!code ++]
  </tr> // [!code ++]
  {{#each bags as bag}}
  {{#each bag.items as item, i}}
  <tr> // [!code --]
  <tr class="h-24"> // [!code ++]
    {{#if i == 0}}
    <th rowspan="{{ bag.items.length }}">{{ bag.name }}</th> // [!code --]
    <th rowspan="{{ bag.items.length }}" class="text-center text-[#2F6690] bg-[#F3F7FA]">{{ bag.name }}</th> // [!code ++]
    {{/if}}
    <td>{{ item }}</td>
    <td class="text-14 text-center">□</td> // [!code ++]
  </tr>
  {{/each}}
  {{/each}}
</table>
```

題名の `colspan` も、列に合わせて3にします。

## シート見出しに色を付ける {#step4}

画面の下の、シートの名前が出ている所にも、色を付けられます。`<sheet>` の `class` に、`tab-[ ]` で書きます。それぞれの表の見出しと、同じ色合いにします。

```xml
<!-- 旅のしおり.xml -->
<sheet name="予定"> // [!code --]
<sheet name="予定" class="tab-[#316745]"> // [!code ++]
<!-- … -->
<sheet name="宿"> // [!code --]
<sheet name="宿" class="tab-[#B8860B]"> // [!code ++]
<!-- … -->
<sheet name="持ち物"> // [!code --]
<sheet name="持ち物" class="tab-[#2F6690]"> // [!code ++]
```

作ってみると、緑、黄土色、青の見出しが並びます。

次は、[シートの間を行き来できるようにします](/courses/layout/09-link)。

::: details ここまでのコード
```xml
<!-- 旅のしおり.xml -->
<book>
  <sheet name="予定" class="tab-[#316745]">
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
  <sheet name="宿" class="tab-[#B8860B]">
    <head>
      <column address="A" width="14"/>
      <column address="B" width="40"/>
    </head>
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">宿</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="h-30"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">名前</th><td>{{ inn.name }}</td></tr>
      <tr class="h-30"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">電話</th><td class="text-14 font-bold">{{ inn.phone }}</td></tr>
      <tr class="h-48"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">時間</th><td>{{ inn.check_in }} から入れる<br/>{{ inn.check_out }} までに出る</td></tr>
    </table>
  </sheet>
  <sheet name="持ち物" class="tab-[#2F6690]">
    <head>
      <column address="A" width="14"/>
      <column address="B" width="40"/>
      <column address="C" width="10"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">持ち物</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#2F6690] bg-[#DEEAF3]">
        <th>種類</th><th>持ち物</th><th>確認</th>
      </tr>
      {{#each bags as bag}}
      {{#each bag.items as item, i}}
      <tr class="h-24">
        {{#if i == 0}}
        <th rowspan="{{ bag.items.length }}" class="text-center text-[#2F6690] bg-[#F3F7FA]">{{ bag.name }}</th>
        {{/if}}
        <td>{{ item }}</td>
        <td class="text-14 text-center">□</td>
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
inn:
  name: 東山の宿
  phone: 075-000-0000
  check_in: 15:00
  check_out: 10:00
bags:
  - name: 着る物
    items:
      - 上着
      - 着がえ 2日分
      - 歩きやすい靴
  - name: 小物
    items:
      - 充電器
      - 折りたたみ傘
```
:::
