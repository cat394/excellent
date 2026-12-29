# \<cell>

1つのセルです。`<sheet>` の中に書きます。

```xml
<cell address="A1" colspan="2" class="font-bold">御見積書</cell>
<cell address="A2" type="date" format="yyyy年m月d日">2027-01-31</cell>
```

| 属性 | 決めること |
|---|---|
| [`address`](/attributes/address) | 置く場所。省略できません |
<!--@include: ../parts/cell-attributes.md-->

| 中に書くタグ | 書くもの |
|---|---|
<!--@include: ../parts/cell-children.md-->
