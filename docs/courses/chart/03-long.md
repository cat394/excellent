---
outline: 2
---

# 3. 長い表を見やすくする

32行の表は、下までスクロールすると、見出しが画面の外に出ます。見出しを残して、分類で絞り込めるようにします。

## 見出しの行を、画面の上に固定する {#step1}

`<head>` に、`<freeze>` を足します。

```xml
<!-- 家計簿.xml -->
<sheet name="記録">
  <head>
    <freeze address="A4"/> // [!code ++]
    <column address="A" width="12"/>
    <column address="B" width="28"/>
    <column address="C:D" width="14"/>
  </head>
```

`address="A4"` と書くと、A4 より上の行が固定されます。1行目の題名から、3行目の見出しまでです。

作り直して、下までスクロールしてみましょう。題名と見出しは、上に残ったままです。

## 見たい分類だけを表示できるようにする {#step2}

見出しの行に、`filter="true"` を足します。

```xml
<!-- 家計簿.xml -->
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]" filter="true"> // [!code ++]
  <th>日付</th><th>内容</th><th>分類</th><th>金額</th>
</tr>
```

作ってみると、見出しの4つのセルに ▼ が付きます。Excel の「フィルター」と同じものです。

「分類」の ▼ を押し、`光熱費` だけにチェックを付けると、電気、ガス、水道の3行だけになります。元に戻すときは、もう一度 ▼ を押して、「すべて選択」にチェックを付けます。

次は、[分類ごとの合計を出します](/courses/chart/04-group)。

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
</book>
```

`4月の家計.yaml` は、[2章](/courses/chart/02-base)から変わっていません。
:::
