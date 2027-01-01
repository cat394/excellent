---
outline: 2
---

# 2. もとになるブックを用意する

まず、使ったお金を並べた「記録」シートを作ります。使うのは、これまでに覚えたものがほとんどです。

デスクトップなどに、`家計簿` という名前のフォルダーを作ります。準備が終わると、フォルダーの中は次のようになります。

```text
家計簿
├─ 家計簿.xml
└─ 4月の家計.yaml
```

次の2つのファイルを、`家計簿` フォルダーに保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- 家計簿.xml -->
<book>
  <sheet name="記録">
    <head>
      <column address="A" width="12"/>
      <column address="B" width="28"/>
      <column address="C:D" width="14"/>
    </head>
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>日付</th><th>内容</th><th>分類</th><th>金額</th>
      </tr>
      {{#each records as record}}
      <tr class="h-24">
        <td type="date" format="m/d" class="text-center">{{ record.date }}</td>
        <td>{{ record.name }}</td>
        <td class="text-center">{{ record.category }}</td>
        <td format="#,##0">{{ record.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`type="date"` は、「日付として入れる」という意味です。`m/d` は、「4/1」のように、月と日だけを出す見せ方です。

YAML には、4月に使ったお金を32件書いています。長いので、右上のボタンでコピーしてください。

```yaml
# 4月の家計.yaml
template: 家計簿.xml
title: 4月の家計
records:
  - date: 2027-04-01
    name: 米（5kg）
    category: 食費
    price: 3480
  - date: 2027-04-01
    name: 電気
    category: 光熱費
    price: 7260
  - date: 2027-04-02
    name: 野菜と魚
    category: 食費
    price: 2840
  - date: 2027-04-03
    name: 本
    category: 趣味
    price: 1650
  - date: 2027-04-04
    name: 洗剤
    category: 日用品
    price: 780
  - date: 2027-04-05
    name: 豆腐と卵
    category: 食費
    price: 620
  - date: 2027-04-06
    name: 電車
    category: 交通費
    price: 1280
  - date: 2027-04-07
    name: 野菜と肉
    category: 食費
    price: 2960
  - date: 2027-04-08
    name: パン
    category: 食費
    price: 540
  - date: 2027-04-10
    name: 野菜と魚
    category: 食費
    price: 3120
  - date: 2027-04-11
    name: 花の苗
    category: 趣味
    price: 1200
  - date: 2027-04-12
    name: 味噌としょうゆ
    category: 食費
    price: 1180
  - date: 2027-04-12
    name: ガス
    category: 光熱費
    price: 5420
  - date: 2027-04-14
    name: 野菜と肉
    category: 食費
    price: 2680
  - date: 2027-04-15
    name: ティッシュペーパー
    category: 日用品
    price: 640
  - date: 2027-04-16
    name: バス
    category: 交通費
    price: 460
  - date: 2027-04-17
    name: 果物
    category: 食費
    price: 980
  - date: 2027-04-18
    name: 野菜と魚
    category: 食費
    price: 3240
  - date: 2027-04-19
    name: 豆腐と卵
    category: 食費
    price: 620
  - date: 2027-04-20
    name: 水道
    category: 光熱費
    price: 4380
  - date: 2027-04-21
    name: 映画
    category: 趣味
    price: 1900
  - date: 2027-04-22
    name: 野菜と肉
    category: 食費
    price: 2740
  - date: 2027-04-23
    name: 電球
    category: 日用品
    price: 1280
  - date: 2027-04-24
    name: パン
    category: 食費
    price: 540
  - date: 2027-04-25
    name: 野菜と魚
    category: 食費
    price: 3060
  - date: 2027-04-26
    name: シャンプー
    category: 日用品
    price: 980
  - date: 2027-04-27
    name: 電車
    category: 交通費
    price: 1280
  - date: 2027-04-28
    name: 豆腐と卵
    category: 食費
    price: 620
  - date: 2027-04-28
    name: お茶
    category: 食費
    price: 1080
  - date: 2027-04-29
    name: 画用紙と絵の具
    category: 趣味
    price: 2350
  - date: 2027-04-30
    name: 野菜と肉
    category: 食費
    price: 2880
  - date: 2027-04-30
    name: スポンジとごみ袋
    category: 日用品
    price: 720
```

1件ごとに、日付（`date`）、内容（`name`）、分類（`category`）、金額（`price`）を書いています。日付は、`2027-04-01` のように、月と日を2けたで書きます。分類は、食費、光熱費、趣味、日用品、交通費の5つです。

「ブックを作る」で `4月の家計.yaml` を選ぶと、`4月の家計.xlsx` ができます。32件が、日付の順に並んでいます。

次は、[この長い表を見やすくします](/courses/chart/03-long)。
