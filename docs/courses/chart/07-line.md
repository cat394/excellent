---
outline: 2
---

<script setup>
import HouseholdChart from '../../figures/HouseholdChart.vue'
</script>

# 7. 予算の線を重ねる

11月から4月までの支出を棒で並べ、そこに予算の線を重ねます。

## 予算と、先月までの合計を書く {#step1}

YAML に、今月の予算と、先月までの合計を足します。

```yaml
# 4月の家計.yaml
template: 家計簿.xml
title: 4月の家計
month: 4月 # [!code ++]
budget: 70000 # [!code ++]
months: # [!code ++]
  - name: 11月 # [!code ++]
    total: 66400 # [!code ++]
    budget: 70000 # [!code ++]
  - name: 12月 # [!code ++]
    total: 84200 # [!code ++]
    budget: 85000 # [!code ++]
  - name: 1月 # [!code ++]
    total: 72300 # [!code ++]
    budget: 70000 # [!code ++]
  - name: 2月 # [!code ++]
    total: 61800 # [!code ++]
    budget: 70000 # [!code ++]
  - name: 3月 # [!code ++]
    total: 69500 # [!code ++]
    budget: 70000 # [!code ++]
records:
  # …
```

4月の合計は、書いていません。「記録」シートから計算するからです。

## 月ごとの合計の表を作る {#step2}

「まとめ」シートのグラフの下に、表を足します。

```xml
<!-- 家計簿.xml -->
<cell address="A+2" colspan="3">
  <!-- … -->
</cell>
<table address="A+2" name="monthly" class="align-middle border border-[#CFCCC2]"> // [!code ++]
  <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code ++]
    <th>月</th><th>合計</th><th>予算</th> // [!code ++]
  </tr> // [!code ++]
  {{#each months as item}} // [!code ++]
  <tr class="h-24"> // [!code ++]
    <td type="text">{{ item.name }}</td> // [!code ++]
    <td format="#,##0">{{ item.total }}</td> // [!code ++]
    <td format="#,##0">{{ item.budget }}</td> // [!code ++]
  </tr> // [!code ++]
  {{/each}} // [!code ++]
  <tr class="h-24"> // [!code ++]
    <td type="text">{{ month }}</td> // [!code ++]
    <td type="formula" format="#,##0">=SUM('記録'!D:D)</td> // [!code ++]
    <td format="#,##0">{{ budget }}</td> // [!code ++]
  </tr> // [!code ++]
</table> // [!code ++]
```

#eachブロックで、先月までの5行を並べています。その下の `<tr>` が、4月の行です。合計は、「記録」シートの D 列を全部足して出します。

`type="text"` は、「書いたとおりの文字で入れる」という意味です。「4月」を、Excel が日付として読まないようにします。

## 合計の棒に、予算の線を重ねる {#step3}

表の下に、2つ目のグラフを足します。

```xml
<!-- 家計簿.xml -->
<table address="A+2" name="monthly" class="align-middle border border-[#CFCCC2]">
  <!-- … -->
</table>
<cell address="A+2" colspan="3"> // [!code ++]
  <chart data="monthly" width="11.5" height="7"> // [!code ++]
    <title>月ごとの支出</title> // [!code ++]
    <axis>円</axis> // [!code ++]
    <bar header="合計" class="bg-[#316745]"/> // [!code ++]
    <line header="予算" class="border-[#B8860B]"/> // [!code ++]
  </chart> // [!code ++]
</cell> // [!code ++]
```

線は、`<line>` で書きます。`<bar>` と同じように、`header` に列の見出しを書きます。線の色は、`border-[…]` です。

`<bar>` と `<line>` を1つの `<chart>` に書くと、同じグラフに重なります。

<HouseholdChart kind="months" />

1月は、棒が線より上に出ているので、予算を超えています。棒と線の2つがあるので、今度は凡例を残しました。

次は、[食費が全体のどのくらいかを、円グラフで見ます](/courses/chart/08-pie)。

::: details ここまでのコード
```xml
<!-- 家計簿.xml -->
<book>
  <sheet name="記録">
    <head>
      <freeze address="A4"/>
      <column address="A" width="12"/>
      <column address="B" width="28"/>
      <column address="C:D" width="14"/>
    </head>
    <cell address="A1" colspan="4" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]" filter="true">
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
  <sheet name="まとめ">
    <head>
      <column address="A:C" width="18"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}のまとめ</cell>
    {{const categories = group(records, 'category')}}
    <table address="A3" name="spending" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>分類</th><th>回数</th><th>金額</th>
      </tr>
      {{#each categories as category}}
      <tr class="h-24">
        <td>{{ category.key }}</td>
        <td class="text-center">{{ category.items.length }}</td>
        <td type="formula" format="#,##0">=SUMIF('記録'!C:C,"{{ category.key }}",'記録'!D:D)</td>
      </tr>
      {{/each}}
    </table>
    <cell address="A+2" colspan="3">
      <chart data="spending" width="11.5" height="7">
        <title>分類ごとの支出</title>
        <axis>円</axis>
        <legend hidden="true"/>
        <bar header="金額" class="bg-[#316745]">
          <label/>
        </bar>
      </chart>
    </cell>
    <table address="A+2" name="monthly" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>月</th><th>合計</th><th>予算</th>
      </tr>
      {{#each months as item}}
      <tr class="h-24">
        <td type="text">{{ item.name }}</td>
        <td format="#,##0">{{ item.total }}</td>
        <td format="#,##0">{{ item.budget }}</td>
      </tr>
      {{/each}}
      <tr class="h-24">
        <td type="text">{{ month }}</td>
        <td type="formula" format="#,##0">=SUM('記録'!D:D)</td>
        <td format="#,##0">{{ budget }}</td>
      </tr>
    </table>
    <cell address="A+2" colspan="3">
      <chart data="monthly" width="11.5" height="7">
        <title>月ごとの支出</title>
        <axis>円</axis>
        <bar header="合計" class="bg-[#316745]"/>
        <line header="予算" class="border-[#B8860B]"/>
      </chart>
    </cell>
  </sheet>
</book>
```

```yaml
# 4月の家計.yaml
template: 家計簿.xml
title: 4月の家計
month: 4月
budget: 70000
months:
  - name: 11月
    total: 66400
    budget: 70000
  - name: 12月
    total: 84200
    budget: 85000
  - name: 1月
    total: 72300
    budget: 70000
  - name: 2月
    total: 61800
    budget: 70000
  - name: 3月
    total: 69500
    budget: 70000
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
:::
