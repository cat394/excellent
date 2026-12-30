---
outline: 2
---

<script setup>
import HouseholdChart from '../../figures/HouseholdChart.vue'
</script>

# 8. 割合を円グラフにする

分類の表を使って、支出の割合を円グラフにします。

## 表の横に置く {#step1}

「まとめ」シートの分類の表のすぐ後に、`<chart>` を足します。

```xml
<!-- 家計簿.xml -->
<table address="A3" name="spending" class="align-middle border border-[#CFCCC2]">
  <!-- … -->
</table>
<chart address="E3" data="spending" width="8" height="7"> // [!code ++]
  <title>支出の割合</title> // [!code ++]
  <pie header="金額"/> // [!code ++]
</chart> // [!code ++]
<cell address="A+2" colspan="3">
  <!-- … -->
</cell>
```

円グラフは、`<pie>` です。棒グラフと同じ `spending` の表を、もう一度使えます。

今度は、`<cell>` の中ではなく、`<sheet>` の中に直接書きました。`address="E3"` は、グラフの左上を合わせるセルです。

| 書く場所 | 行の高さ | 向いている所 |
|---|---|---|
| `<cell>` の中 | グラフに合わせて広がる | 表の下 |
| `<sheet>` の中に直接 | 変わらない | 表の横 |

表の横のセルの中に書くと、隣の表の行まで高くなります。直接書けば、表の形はそのままです。

## 割合を出す {#step2}

扇の横に割合を出し、凡例を右に移します。

```xml
<!-- 家計簿.xml -->
<chart address="E3" data="spending" width="8" height="7">
  <title>支出の割合</title>
  <legend position="right"/> // [!code ++]
  <pie header="金額"/> // [!code --]
  <pie header="金額"> // [!code ++]
    <label type="percent" position="outside"/> // [!code ++]
  </pie> // [!code ++]
</chart>
```

`<label>` に `type="percent"` と書くと、金額の代わりに、割合が出ます。`position="outside"` は、円の外に出すという意味です。

<HouseholdChart kind="pie" />

食費が、全体の半分ほどだと分かります。扇の色は、Excel が決めます。

次は、最後の章です。[印刷の設定をします](/courses/chart/09-print)。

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

`4月の家計.yaml` は、[7章](/courses/chart/07-line)から変わっていません。
:::
