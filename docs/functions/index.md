# 関数の使い方

渡した値から、リストを作って返します。

| 関数 | 引数（渡す値） | 戻り値（返る値） |
|---|---|---|
| [`dates`](/functions/dates) | 開始日、終了日 | 日付のリスト |
| [`group`](/functions/group) | リスト、キー | グループのリスト |

## 書ける所 {#place}

```xml
{{const days = dates('2027-01-01', '2027-01-03')}}

<!-- days
['2027-01-01', '2027-01-02', '2027-01-03']
-->
```

| 書ける所 | 例 |
|---|---|
| [`{{const}}`](/template/const) | `{{const days = dates(start, end)}}` |
| [`{{#each}}`](/template/each) | `{{#each dates(start, end) as day}}` |
| `.length` を付けて、[式](/template/expression)の中 | `{{ dates(start, end).length }}` |

- コンポーネントには、`{{const}}` で名前を付けてから渡します。
- 書いた所を通るたびに、リストを作り直します。何度も使うときは、`{{const}}` で名前を付けます。
- YAML に同じ名前のキーがあっても、ぶつかりません。すぐ後ろに `(` があるものだけを、関数として読みます。
