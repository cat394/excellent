---
outline: 2
---

# 3. 値を YAML に分ける

`title` と `dishes` の値を、**YAML**（ヤムル）という別のファイルに移します。

## なぜ分けるのか {#why}

| ファイル | 書いてあるもの |
|---|---|
| `春の献立.yaml` | 題名や、料理の値 |
| `献立帖.xml` | 表の形、色、計算 |

2つに分けると、次のことができるようになります。

- **XML を知らない人でも使えます。** 値を書くだけでブックができます。`献立帖.xml` は開かないので、表の形を壊す心配がありません。
- **1つの XML を、何度も使えます。** 夏の値を書いた YAML を作れば、同じ XML から、夏の献立帖ができます。

## YAML を書く {#step1}

メモ帳で新しいファイルを作り、次のコードを貼り付けて、`献立帖` フォルダーに `春の献立.yaml` という名前で保存します。ファイルの種類と文字コードは、XML のときと同じです。

```yaml
# 春の献立.yaml
template: 献立帖.xml
title: 春の献立
dishes:
  - name: ごはん
    picture: images/gohan.png
    minutes: 60
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15
  - name: 焼き鮭
    picture: images/yakizake.png
    minutes: 20
  - name: 菜の花のおひたし
    picture: images/nanohana.png
    minutes: 10
  - name: だし巻き卵
    picture: images/dashimaki.png
    minutes: 15
```

`#` から後ろは、メモです。

`template` は、どの XML を使うかです。その下に、`title` と `dishes` の値を書いています。`{{const}}` で書いたものとは、次のように対応します。

| | XML の中 | YAML |
|---|---|---|
| 値1つ | `{{const title = '春の献立'}}` | `title: 春の献立` |
| リスト | `['ごはん', '焼き鮭']` | `- ごはん` のように、縦に並べる |
| オブジェクト | `{name: 'ごはん', minutes: 60}` | `name: ごはん` のように、縦に並べる |

書き方の決まりは、次の3つです。

- `:` の後ろには、半角スペースを1つ入れます。
- 同じオブジェクトの値は、書き始めを縦にそろえます。行の始めのすき間は、半角スペースで作ります。タブは使えません。
- 文字を `' '` で囲まなくてかまいません。

`[ ]` や `{ }` の形は、YAML のファイルには書けません。

## XML から値を消す {#step2}

`献立帖.xml` の `{{const}}` を、2つとも消します。

```xml
<!-- 献立帖.xml -->
<book>
  {{const title = '春の献立'}} // [!code --]
  {{const dishes = [ // [!code --]
    {name: 'ごはん', picture: 'images/gohan.png', minutes: 60}, // [!code --]
    {name: '豆腐の味噌汁', picture: 'images/misoshiru.png', minutes: 15}, // [!code --]
    {name: '焼き鮭', picture: 'images/yakizake.png', minutes: 20}, // [!code --]
    {name: '菜の花のおひたし', picture: 'images/nanohana.png', minutes: 10}, // [!code --]
    {name: 'だし巻き卵', picture: 'images/dashimaki.png', minutes: 15} // [!code --]
  ]}} // [!code --]
  <sheet name="料理">
  <!-- … -->
```

直すのは、ここだけです。`{{ title }}` や `{{#each dishes as dish}}` は、そのままで、YAML の値を使います。

フォルダーの中は、こうなります。

```text
献立帖
├─ 春の献立.yaml   ← 「ブックを作る」で選ぶ
├─ 献立帖.xml
└─ images          ← 絵が5枚
```

「ブックを作る」を押して、**`春の献立.yaml` のほうを選びます。** `春の献立.xlsx` ができて、前と同じ5つの料理が並びます。ブックの名前は、選んだ YAML の名前と同じになります。

これからは、いつも YAML のほうを選びます。Ctrl+Shift+R でも、作り直せます。前の章でできた `献立帖.xlsx` は、もう使わないので、消してかまいません。

## 遊んでみる {#play}

YAML の `title` を、`わが家の献立` に変えて作り直してみてください。XML は、どこも直していません。

試し終わったら、`春の献立` に戻しておきます。次は、どのシートでも同じ見た目にできるよう、[色と見た目に名前を付けます](/courses/advanced/04-style)。

::: details ここまでのコード
```xml
<!-- 献立帖.xml -->
<book>
  <sheet name="料理">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      {{#each dishes as dish}}
      <tr>
        <td><img src="{{ dish.picture }}" height="3.3"/></td>
        <td>{{ dish.name }}</td>
        <td class="text-center" format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```yaml
# 春の献立.yaml
template: 献立帖.xml
title: 春の献立
dishes:
  - name: ごはん
    picture: images/gohan.png
    minutes: 60
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15
  - name: 焼き鮭
    picture: images/yakizake.png
    minutes: 20
  - name: 菜の花のおひたし
    picture: images/nanohana.png
    minutes: 10
  - name: だし巻き卵
    picture: images/dashimaki.png
    minutes: 15
```
:::
