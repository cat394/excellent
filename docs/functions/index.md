# 関数の使い方

渡した値から、リストを作って返します。

| 関数 | 返すもの |
|---|---|
| [`dates(開始日, 終了日)`](/functions/dates) | 日付のリスト |
| [`group(リスト, 'キー')`](/functions/group) | 同じ値ごとにまとめた、グループのリスト |

## 書ける所 {#place}

```xml
{{#each dates(start, end) as day}}…{{/each}}
{{const days = dates(start, end)}}
<cell address="A1" colspan="{{ dates(start, end).length }}">予定表</cell>
```

[`{{#each}}`](/template/#each) と [`{{const}}`](/template/expression#const) に書けます。ほかの所では、`.length` を付けたときだけ書けます。

- コンポーネントには、`{{const}}` で名前を付けてから渡します。
- 書いた所を通るたびに、リストを作り直します。何度も使うときは、`{{const}}` で名前を付けます。
- YAML に同じ名前のキーがあっても、ぶつかりません。
