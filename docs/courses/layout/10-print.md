---
outline: 2
---

# 10. 横向きに印刷する

「予定」シートは、横に長い表です。紙を横向きにして、1枚に収めます。

## 紙を横向きにする {#step1}

`<head>` に `<print>` を足します。

```xml
<!-- 旅のしおり.xml -->
<sheet name="予定" class="tab-[#316745]">
  <head>
    <column address="A" width="18"/>
    <column address="B" width="10"/>
    <column address="C" width="30"/>
    <column address="D" width="20"/>
    <column address="E" width="40"/>
    <print orientation="landscape" paper="a4" fit-width="1" fit-height="1" center="horizontal"/> // [!code ++]
  </head>
```

`orientation` は紙の向きです。`landscape` で横向き、`portrait` で縦向きになります。

`fit-width="1"` で横を、`fit-height="1"` で縦を、1ページに収めます。写真で表が縦に長くなっているので、両方を書きます。

## 紙の上に、宿の電話番号を出す {#step2}

紙の上の余白に出す文字は、`<header>` に書きます。下の余白に出す `<footer>` と、書き方は同じです。

```xml
<!-- 旅のしおり.xml -->
<print orientation="landscape" paper="a4" fit-width="1" fit-height="1" center="horizontal"/> // [!code --]
<print orientation="landscape" paper="a4" fit-width="1" fit-height="1" center="horizontal"> // [!code ++]
  <header> // [!code ++]
    <left>宿の電話 {{ inn.phone }}</left> // [!code ++]
    <right><printdate/> に印刷</right> // [!code ++]
  </header> // [!code ++]
</print> // [!code ++]
```

`<left>` は左端、`<right>` は右端です。真ん中に出すときは、`<center>` を使います。

`<printdate/>` は、印刷した日に置き換わります。予定を直して印刷し直したときに、どちらが新しいしおりかが分かります。

作り直して Ctrl+P を押すと、印刷の見本が出ます。横向きの紙の左上に、宿の電話番号があります。

## できあがり {#done}

**旅のしおりができました。**

次の旅行では、`春の京都.yaml` をコピーして、値を書き換えます。写真は、`images` フォルダーに入れて、名前を `photo` に書きます。スマートフォンで撮った写真は大きいので、先に小さくしておくと、ブックが重くなりません。日数や、1日の予定の数が変わっても、日にちのセルは自動でつながります。`旅のしおり.xml` は、直しません。

コースで使った写真は、撮った人が自由に使えるように公開しているものです。撮った人の名前は、[謝辞](/acknowledgements#photos)にあります。

このコースで覚えたのは、次の7つです。

| | 書き方 |
|---|---|
| 配列の中の配列 | `{{#each day.plans as plan, i}}` |
| 縦につなげる | `rowspan="{{ day.plans.length }}"` |
| 分けて書く | `{{#if}}`、`{{:else if}}`、`{{:else}}` |
| 値を選ぶ | `{{ 条件 ? 'bg-[#F7F6F1]' : '' }}` |
| 文字の一部を変える | `<span class="font-bold">要予約</span>` |
| セルの中で改行する | `<br/>` |
| リンク | `link="#'宿'!A1"` |

## 完成したコード {#full}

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
      <print orientation="landscape" paper="a4" fit-width="1" fit-height="1" center="horizontal">
        <header>
          <left>宿の電話 {{ inn.phone }}</left>
          <right><printdate/> に印刷</right>
        </header>
      </print>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" link="#'持ち物'!A1">持ち物へ</cell>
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
        <td link="#'宿'!A1">{{ plan.place }}に泊まる</td>
        {{:else}}
        <td link="https://www.google.com/maps/search/{{ plan.place }}">{{ plan.place }}</td>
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
    <cell address="A2" link="#'予定'!A1">予定へ</cell>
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
    <cell address="A2" link="#'予定'!A1">予定へ</cell>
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
