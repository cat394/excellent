---
outline: 2
---

# 9. 印刷する

2枚のシートを、紙に印刷できるようにします。

## 2ページになる表を印刷する {#step1}

「記録」シートは長いので、A4 の紙で2ページになります。`<head>` に、`<print>` を足します。

```xml
<!-- 家計簿.xml -->
<sheet name="記録">
  <head>
    <freeze address="A4"/>
    <column address="A" width="12"/>
    <column address="B" width="28"/>
    <column address="C:D" width="14"/>
    <print paper="a4" fit-width="1" center="horizontal" title-rows="3:3"> // [!code ++]
      <footer> // [!code ++]
        <center><pagenumber/> / <pagecount/></center> // [!code ++]
      </footer> // [!code ++]
    </print> // [!code ++]
  </head>
```

| 書いたもの | 意味 |
|---|---|
| `title-rows="3:3"` | 3行目の見出しを、2ページ目にも出す |
| `<pagenumber/>` | ページ番号 |
| `<pagecount/>` | 全部のページ数 |

`title-rows` は、`3:3` のように、最初の行と最後の行を書きます。1行だけのときは、同じ数を2つ書きます。

作り直して、Ctrl+P を押すと、印刷の見本が出ます。紙の下に `1 / 2` と出て、2ページ目にも、日付や内容の見出しがあります。

## 1ページに収める {#step2}

「まとめ」シートは、表とグラフを1枚で見たいので、1ページに収めます。

```xml
<!-- 家計簿.xml -->
<sheet name="まとめ">
  <head>
    <column address="A:C" width="18"/>
    <print paper="a4" fit-width="1" fit-height="1" center="horizontal"/> // [!code ++]
  </head>
```

`fit-width="1"` で横を、`fit-height="1"` で縦を1ページに収めます。Excel が、入る大きさまで縮めます。

## できあがり {#done}

**使ったお金を書いておくだけで、合計と3つのグラフができる家計簿になりました。**

5月になったら、`4月の家計.yaml` をコピーして、`5月の家計.yaml` を作ります。

- `title` と `month` を、5月に直します。
- `months` の一番下に、4月の合計と予算を足します。
- `records` を、5月の記録に書き換えます。

```yaml
# 5月の家計.yaml
template: 家計簿.xml
title: 5月の家計
month: 5月
budget: 70000
months:
  # …
  - name: 3月
    total: 69500
    budget: 70000
  - name: 4月 # [!code ++]
    total: 64760 # [!code ++]
    budget: 70000 # [!code ++]
records:
  # …
```

`家計簿.xml` は、直しません。

横に伸びる棒、積み上げた棒、2つの目盛りなど、使わなかったグラフの書き方は、[`<chart>`](/tags/chart) にまとめてあります。

## 完成したコード {#full}

```xml
<!-- 家計簿.xml -->
<book>
  <sheet name="記録">
    <head>
      <freeze address="A4"/>
      <column address="A" width="12"/>
      <column address="B" width="28"/>
      <column address="C:D" width="14"/>
      <print paper="a4" fit-width="1" center="horizontal" title-rows="3:3">
        <footer>
          <center><pagenumber/> / <pagecount/></center>
        </footer>
      </print>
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
      <print paper="a4" fit-width="1" fit-height="1" center="horizontal"/>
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
    <chart address="E3" data="spending" width="8" height="7">
      <title>支出の割合</title>
      <legend position="right"/>
      <pie header="金額">
        <label type="percent" position="outside"/>
      </pie>
    </chart>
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
