---
outline: 2
---

# 3. 値を YAML に分ける

毎週変わる値だけを、**YAML**（ヤムル）という別のファイルに書きます。まずは、題名で試します。

## なぜ分けるのか {#why}

| ファイル | 書いてあるもの |
|---|---|
| `今週の買い物.yaml` | 題名や、買う物の値 |
| `買い物帖.xml` | 表の形、色、計算 |

2つに分けると、次のことができるようになります。

- **XML を知らない人でも使えます。** 値を書くだけでブックができます。`買い物帖.xml` は開かないので、表の形を壊す心配がありません。
- **1つの XML を、何度も使えます。** 来週の値を書いた YAML を作れば、同じ XML から、来週のブックができます。

## YAML を書く {#step1}

メモ帳で新しいファイルを作り、次の3行を貼り付けて、`買い物帖` フォルダーに `今週の買い物.yaml` という名前で保存します。ファイルの種類と文字コードは、XML のときと同じです。

```yaml
# 今週の買い物.yaml
template: 買い物帖.xml
title: 今週の買い物
```

YAML には、`名前: 値` を1行に1つ書きます。`:` の後ろには、半角スペースを1つ入れます。`#` から後ろは、メモです。

- `template` は、どの XML を使うかです。
- `title` は、自分で決めた名前です。題名に使います。

## XML で受け取る {#step2}

`買い物帖.xml` の題名を、`{{ title }}` に変えます。

```xml
<!-- 買い物帖.xml -->
<book>
  <sheet name="買い物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">今週の買い物</cell> // [!code --]
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code ++]
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th>
      </tr>
      <tr class="h-24">
        <td>豆腐</td>
        <td format='#,##0"円"'>90</td>
        <td class="text-center">3</td>
      </tr>
      <tr class="h-24">
        <td>鮭（1切れ）</td>
        <td format='#,##0"円"'>220</td>
        <td class="text-center">5</td>
      </tr>
      <tr class="h-24">
        <td>菜の花</td>
        <td format='#,##0"円"'>180</td>
        <td class="text-center">2</td>
      </tr>
    </table>
  </sheet>
</book>
```

`{{ }}` は、「ここに値を入れる」という印です。`{{ title }}` と書いた所に、YAML の `title` の値が入ります。

「ブックを作る」を押して、**`今週の買い物.yaml` のほうを選びます。** `今週の買い物.xlsx` ができて、題名に「今週の買い物」と出ます。ブックの名前は、選んだ YAML の名前と同じになります。

これからは、いつも YAML のほうを選びます。Ctrl+Shift+R でも、作り直せます。

## 遊んでみる {#play}

YAML の `title` を、`四月の買い物` に変えて作り直してみてください。XML は、どこも直していません。

試し終わったら、`今週の買い物` に戻しておきます。次は、[買う物も YAML に移します](/courses/intermediate/04-each)。
