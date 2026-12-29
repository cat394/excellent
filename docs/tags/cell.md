# \<cell>

1つのセルを表します。表にしない題名や日付などに使います。`<sheet>` の中に書きます。

```xml
<sheet name="sheet1">
  <cell address="A1" class="font-bold">cell1</cell>
</sheet>
```

## 属性

| 属性 | 値 | 必須 | 内容 |
|---|---|---|---|
| [`address`](/attributes/address) | `A1`、`A+2` | はい | 置く場所 |
<!--@include: ../parts/cell-attributes.md-->

## 中に書くタグ

| タグ | 内容 |
|---|---|
<!--@include: ../parts/cell-children.md-->

## メモ

- `address` に範囲（`A1:B2`）は書けません。結合するときは、`colspan` と `rowspan` を使います。
<!--@include: ../parts/cell-memo.md-->

## 例

```xml
<sheet name="sheet1">
  <!-- A1:C1 を結合する -->
  <cell address="A1" colspan="3" class="text-center">cell1</cell>
  <!-- 2027年1月31日 と表示する -->
  <cell address="A2" type="date" format="yyyy年m月d日">2027-01-31</cell>
  <!-- cell1 と 2027-01-31 の下に、1行空けて置く -->
  <cell address="A+2">cell2</cell>
</sheet>
```
