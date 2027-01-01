---
outline: 2
---

# 2. もとになるブックを用意する

まず、日にちと、だいたいの行き先だけの表を作ります。使うのは、これまでに覚えたものだけです。

デスクトップなどに、`旅のしおり` という名前のフォルダーを作ります。

準備が終わると、フォルダーの中は次のようになります。

```text
旅のしおり
├─ 旅のしおり.xml
├─ 春の京都.yaml
└─ images
   ├─ fuji.jpg
   ├─ kamogawa.jpg
   ├─ kiyomizu.jpg
   ├─ tenryuji.jpg
   ├─ togetsukyo.jpg
   └─ toji.jpg
```

1章で使った `trip` フォルダーから、写真の入った `images` フォルダーをその中にコピーします。

次の2つのファイルも、`旅のしおり` フォルダーに保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- 旅のしおり.xml -->
<book>
  <sheet name="予定">
    <head>
      <column address="A" width="18"/>
      <column address="B" width="30"/>
    </head>
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>日にち</th><th>行き先</th>
      </tr>
      {{#each days as day}}
      <tr>
        <td class="text-center">{{ day.name }}</td>
        <td>{{ day.area }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```yaml
# 春の京都.yaml
template: 旅のしおり.xml
title: 春の京都
days:
  - name: 4月9日（金）
    area: 東山
  - name: 4月10日（土）
    area: 嵐山
  - name: 4月11日（日）
    area: 京都駅の近く
```

`days` は、日にちの配列です。1日ごとに、日にち（`name`）と、だいたいの行き先（`area`）を書いています。

「ブックを作る」で `春の京都.yaml` を選ぶと、`春の京都.xlsx` ができます。

```sheet 1
春の京都
-
| 日にち | 行き先 |
| 4月9日（金） | 東山 |
| 4月10日（土） | 嵐山 |
| 4月11日（日） | 京都駅の近く |
```

次は、[1日の予定を、時間の順に並べます](/courses/layout/03-plans)。
