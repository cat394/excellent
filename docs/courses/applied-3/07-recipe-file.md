---
outline: 2
---

# 7. 作り方のシートを別のファイルに書く

`今日の献立.xml` を短くするために、作り方のシートの列の幅や表も、別のファイルに書きます。

次の章が終わると、`今日の献立.xml` の作り方のシートは、次の3行だけになります。

```xml
{{#each dishes as dish}}
<recipe-sheet name="…" minutes="…" recipe="…"/>
{{/each}}
```

「料理の数だけ、作り方のシートを作る」と、ひと目で分かります。

この章では、`recipe-sheet.xml` のファイルを作ります。使うのは次の章なので、できるブックは変わりません。

## 今の書き方を見る {#now}

作り方のシートでは、`dish` から、次の3つの値を取り出しています。

| 書いたもの | 値 |
|---|---|
| `dish.name` | 料理の名前。シートの名前と題名に使う |
| `dish.minutes` | かかる時間 |
| `dish.recipe` | 作り方の文を並べた配列 |

`dish` は、`今日の献立.xml` のくり返しで付けた名前なので、別のファイルの中では使えません。この3つの値を、使う側から渡すことにします。渡す値の名前は、`name`、`minutes`、`recipe` にします。

## 作り方のファイルを作る {#step1}

`components` フォルダーに、`recipe-sheet.xml` という名前で、次のコードを保存します。

```xml
<!-- components/recipe-sheet.xml -->
<component>
  <head>
    <import src="page-sheet.xml"/>
  </head>
  <page-sheet title="{{ name }}" columns="2">
    <head>
      <column address="A" width="8"/>
      <column address="B" width="56"/>
      <print paper="a4" fit-width="1" center="horizontal"/>
    </head>
    <cell address="A2" colspan="2" class="text-center">かかる時間 {{ minutes }}分</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>順番</th><th>作り方</th>
      </tr>
      {{#each recipe as step, i}}
      <tr class="h-24">
        <td class="text-center">{{ i + 1 }}</td>
        <td>{{ step }}</td>
      </tr>
      {{/each}}
    </table>
  </page-sheet>
</component>
```

`<page-sheet>` から `</page-sheet>` までは、`今日の献立.xml` に書いてあるものを写しました。変えたのは、値の名前だけです。

| `今日の献立.xml` | `recipe-sheet.xml` |
|---|---|
| `{{ dish.name }}` | `{{ name }}` |
| `{{ dish.minutes }}` | `{{ minutes }}` |
| `{{#each dish.recipe as step, i}}` | `{{#each recipe as step, i}}` |

外側の `{{#each dishes as dish}}` は、写しません。`recipe-sheet.xml` に書くのは、料理1つ分のシートです。料理の数だけくり返すのは、使う側の `今日の献立.xml` です。

3つのコンポーネントは、次のようにつながりました。

| ファイル | 書いてあるもの | 中で使うコンポーネント |
|---|---|---|
| `recipe-sheet.xml` | 作り方のシート | `<page-sheet>` |
| `page-sheet.xml` | シートの形 | `<page-title>` |
| `page-title.xml` | 題名の形 | なし |

次は、[作り方の配列を渡します](/courses/applied-3/08-array)。
