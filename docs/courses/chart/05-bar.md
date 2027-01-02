---
outline: 2
---

<script setup>
import HouseholdChart from '../../figures/HouseholdChart.vue'
</script>

# 5. 棒グラフを作る

「まとめ」シートの表の下に、棒グラフを置きます。

## グラフにする表に名前を付ける {#step1}

グラフは、表の数字から作ります。どの表を使うかを書けるように、`<table>` に `name` で名前を付けます。

```xml
<!-- 家計簿.xml -->
{{const categories = group(records, 'category')}}
<table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code --]
<table address="A3" name="spending" class="align-middle border border-[#CFCCC2]"> // [!code ++]
  <!-- … -->
</table>
```

## 表の下に、棒グラフを置く {#step2}

表の下に、`<cell>` を足して、その中に `<chart>` を書きます。`data` には使う表の名前を、中の `<bar>` の `header` には、棒にする列の見出しを書きます。

```xml
<!-- 家計簿.xml -->
<table address="A3" name="spending" class="align-middle border border-[#CFCCC2]">
  <!-- … -->
</table>
<cell address="A+2" colspan="3"> // [!code ++]
  <chart data="spending" width="11.5" height="7"> // [!code ++]
    <bar header="金額"/> // [!code ++]
  </chart> // [!code ++]
</cell> // [!code ++]
```

作ってみると、次のグラフができます。

<HouseholdChart kind="plain" />

| 書いたもの | 意味 |
|---|---|
| `data="spending"` | `spending` という名前の表を使う |
| `width`、`height` | 幅と高さ。単位は cm |
| `<bar header="金額"/>` | 見出しが「金額」の列を、棒にする |

棒の下の名前には、表の1列目の「分類」が使われます。「回数」の列は、`<bar>` に書いていないので、グラフに出ません。

グラフを置くセルの場所は、`A+2` と書きました。A 列の一番下の行から、2行下という意味です。表との間が1行空きます。分類が増えて表が長くなっても、グラフはその下に置かれます。

また、グラフをセルの中に書くと、行の高さが、グラフに合わせて広がります。このすぐ下に、また別の表を置けます。

次は、[グラフに題名と数字を付けます](/courses/chart/06-label)。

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
        <bar header="金額"/>
      </chart>
    </cell>
  </sheet>
</book>
```

`4月の家計.yaml` は、[2章](/courses/chart/02-base)から変わっていません。
:::
