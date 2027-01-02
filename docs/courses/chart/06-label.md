---
outline: 2
---

<script setup>
import HouseholdChart from '../../figures/HouseholdChart.vue'
</script>

# 6. グラフに題名と数字を付ける

前の章のグラフに、題名と、読むのに要る数字を足します。

## グラフに題名を付けて、棒の色を変える {#step1}

題名は、`<chart>` の中に `<title>` で書きます。棒の色は、`<bar>` の `class` に、セルと同じ `bg-[…]` で書きます。

```xml
<!-- 家計簿.xml -->
<chart data="spending" width="11.5" height="7">
  <title>分類ごとの支出</title> // [!code ++]
  <bar header="金額"/> // [!code --]
  <bar header="金額" class="bg-[#316745]"/> // [!code ++]
</chart>
```

グラフの上に「分類ごとの支出」と出て、棒が、表の見出しの文字と同じ緑になります。

## 棒の上に金額を出す {#step2}

棒の上に金額を出すときは、`<bar>` の中に `<label/>` を書きます。`<bar … />` を、`<bar …>` と `</bar>` に分けて、間に入れます。

```xml
<!-- 家計簿.xml -->
<chart data="spending" width="11.5" height="7">
  <title>分類ごとの支出</title>
  <bar header="金額" class="bg-[#316745]"/> // [!code --]
  <bar header="金額" class="bg-[#316745]"> // [!code ++]
    <label/> // [!code ++]
  </bar> // [!code ++]
</chart>
```

表と同じ `33,180` の形で、棒の上に金額が出ます。

## 目盛りに「円」を付けて、グラフの下の「金額」を消す {#step3}

左の目盛りには、`<axis>` で単位を付けます。

また、グラフの下に出ている「金額」は、**凡例**です。どの色が何かを見分けるためのものですが、このグラフの棒は1種類なので、消します。

```xml
<!-- 家計簿.xml -->
<chart data="spending" width="11.5" height="7">
  <title>分類ごとの支出</title>
  <axis>円</axis> // [!code ++]
  <legend hidden="true"/> // [!code ++]
  <bar header="金額" class="bg-[#316745]">
    <label/>
  </bar>
</chart>
```

<HouseholdChart kind="named" />

次は、[先月までの支出と、予算を比べます](/courses/chart/07-line)。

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
  </sheet>
</book>
```

`4月の家計.yaml` は、[2章](/courses/chart/02-base)から変わっていません。
:::
