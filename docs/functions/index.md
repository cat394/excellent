# 関数の使い方

**関数**は、渡した値を使って決まった仕事をし、結果を返すものです。名前の後ろの `( )` に、使ってほしい値を書きます。

```xml
{{#each dates(start, end) as day}}
<tr><td type="date" format="m/d">{{ day }}</td></tr>
{{/each}}
```

`dates` に、最初の日（`start`）と最後の日（`end`）を渡しています。その間の日付のリストが返るので、[`{{#each}}`](/template/#each) でくり返します。

## 関数の一覧 {#list}

| 関数 | 返すもの |
|---|---|
| [`dates(開始日, 終了日)`](/functions/dates) | 開始日から終了日までの、日付のリスト |
| [`group(リスト, 'キー')`](/functions/group) | キーの値が同じ項目をまとめた、グループのリスト |

どちらもリストなので、`.length` を付けると、日数やグループの数になります。

## 書ける所 {#place}

`dates` と `group` は、`{{#each}}` と [`{{const}}`](/template/expression#const) に書けます。ほかの所では、`.length` を付けたときだけ書けます。

```xml
<cell address="A1" colspan="{{ dates(start, end).length + 3 }}">予定表</cell>
```

## コンポーネントに渡す {#component}

コンポーネントには、`{{const}}` で名前を付けてから渡します。

```xml
{{const by_owner = group(tasks, 'owner')}}
<gantt-sheet groups="{{ by_owner }}" />
```

## 何度も使うとき {#reuse}

関数は、書いた所を通るたびに、リストを作り直します。何度も使うときや、大きいリストを `{{#each}}` の中で使うときは、`{{const}}` で名前を付けておくと、1回で済みます。

## YAML に同じ名前があるとき {#same-name}

YAML に `dates` や `group` というキーがあっても、ぶつかりません。すぐ後ろに `(` があるものだけを、関数として読みます。
