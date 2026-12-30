---
outline: 2
---

# 9. 来週の買い物帖を作る

`買い物帖.xml` は、これで完成です。もう直しません。来週の買い物帖は、YAML だけで作ります。

## YAML をコピーする {#step1}

`買い物帖` フォルダーの `今週の買い物.yaml` をコピーして、`来週の買い物.yaml` という名前にします。

```text
買い物帖
├─ 今週の買い物.yaml
├─ 来週の買い物.yaml   ← コピーして作る
└─ 買い物帖.xml        ← 2つの週で使う
```

`来週の買い物.yaml` をメモ帳で開いて、題名と買う物を書き換えます。

```yaml
# 来週の買い物.yaml
template: 買い物帖.xml
title: 来週の買い物
items:
  - name: 豆腐
    price: 90
    amount: 2
  - name: 鶏肉（300g）
    price: 380
    amount: 2
  - name: たけのこ
    price: 450
    amount: 1
    season: true
```

`template` は `買い物帖.xml` のままです。どちらの YAML も、同じ XML に値を入れます。

「ブックを作る」で `来週の買い物.yaml` を選ぶと、`来週の買い物.xlsx` ができます。買う物は3つ、合計は1,390円です。計算も、「済」の線も、今週と同じように動きます。今週のブックは、そのまま残っています。

## 家族に頼むとき {#family}

買い物帖を書く人は、XML を知らなくてかまいません。伝えるのは、次の3つだけです。

- 買う物は、`- name:` から始まるまとまりをコピーして増やす。
- 旬の物には、`season: true` を足す。
- 書いたら、「ブックを作る」でその YAML を選ぶ。

## できあがり {#done}

**1つの XML から、毎週の買い物帖ができるようになりました。**

形を変えたいときは、`買い物帖.xml` を直します。たとえば見出しの色を変えて作り直すと、今週も来週も、同じ色になります。

## この先 {#next}

シートが何枚もあるブックを作ると、同じ題名や表の形を、シートごとに書くことになります。[上級](/courses/advanced/01-open)では、同じ形を部品にして使い回します。題材は、一週間の献立帖です。

## 完成したコード {#full}

```xml
<!-- 買い物帖.xml -->
<book>
  <head>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC5="済"' class="line-through text-[#8C8C8C]" />
    </condition>
  </head>
  <sheet name="買い物">
    <head>
      <column address="A" width="24"/>
      <column address="B:E" width="12"/>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>買う物</th><th>値段</th><th>数</th><th>金額</th><th>済み</th>
      </tr>
      {{#each items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}{{#if item.season}}（旬）{{/if}}</td>
        <td format='#,##0"円"' condition="done">{{ item.price }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="done">=RC[-2]*RC[-1]</td>
        <td class="text-center" rule="done" condition="done"></td>
      </tr>
      {{/each}}
      <tr class="h-28 font-bold">
        <td></td>
        <td></td>
        <td class="text-center">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
        <td></td>
      </tr>
    </table>
  </sheet>
</book>
```

```yaml
# 今週の買い物.yaml
template: 買い物帖.xml
title: 今週の買い物
items:
  - name: 豆腐
    price: 90
    amount: 3
  - name: 鮭（1切れ）
    price: 220
    amount: 5
  - name: 菜の花
    price: 180
    amount: 2
    season: true
  - name: 卵（10個）
    price: 280
    amount: 1
  - name: ねぎ
    price: 120
    amount: 1
```
