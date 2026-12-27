---
outline: 2
---

# 13. 買い出しに行く

初心者編 ●●●●●●● ・ 中級者編 ●●●● ・ **上級者編 ●●○**

来週の材料を買いに行くリストを作ります。

## 段階1: 買う物を並べる {#step1}

YAML のいちばん下に、買う物を足します。思い付いた順に書いてあります。

```yaml
supplies:
  - name: コーヒー豆
    store: 豆の店
    amount: 2袋
  - name: 牛乳
    store: スーパー
    amount: 6本
  - name: いちご
    store: 八百屋
    amount: 4パック
  - name: 卵
    store: スーパー
    amount: 3パック
  - name: レタス
    store: 八百屋
    amount: 3個
```

これまでと同じように、`{{#each}}` で並べます。`カフェ.xml` の `</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="買い出し" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">買い出しリスト</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>買う物</th><th>数</th><th>店</th></tr>
      {{#each supplies as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td class="text-center">{{ item.store }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
```

## 段階2: 店ごとにまとめる {#step2}

### 困ったこと

| 買う物 | 数 | 店 |
|---|---|---|
| コーヒー豆 | 2袋 | 豆の店 |
| 牛乳 | 6本 | **スーパー** |
| いちご | 4パック | 八百屋 |
| 卵 | 3パック | **スーパー** |
| レタス | 3個 | 八百屋 |

上から順に買うと、スーパーと八百屋に2回ずつ行くことになります。

YAML の順番を並べ替えれば、店ごとに並びます。でも、思い付いた物を書き足すたびに、同じ店を探して、間に入れることになります。

### 解決: `group` で、同じ店どうしをまとめる

`group` も関数です。`group(supplies, 'store')` は、`store` の値が同じものを、1つのグループにまとめます。

「買い出し」シートを、次のコードに置き換えます。「店」の列は見出しの行になったので、代わりに「済み」の列にしています。

```xml {8-11,15,17}
  <sheet name="買い出し" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">買い出しリスト</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>買う物</th><th>数</th><th>済み</th></tr>
      {{#each group(supplies, 'store') as g}}
      <tr class="font-bold h-24 bg-[--total]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr>
      {{#each g.items as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td class="text-center"></td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
```

- 外側の `{{#each}}` で、グループを1つずつくり返します。
- `g.key` が店の名前、`g.items` がその店で買う物の配列です。
- 内側の `{{#each}}` で、その店で買う物を1つずつ並べます。

YAML を並べ替えなくても、店ごとにまとまりました。

### 遊んでみる

YAML の `supplies` のいちばん下に、パン屋で買う物を足してみてください。

```yaml
  - name: マフィン
    store: パン屋
    amount: 20個
```

XML を直さなくても、パン屋の見出しとマフィンが出ます。確かめたら、足したマフィンは消してもかまいません。

## 段階3: 買った物に線を引く {#step3}

### まず、知っているやり方で

「済み」のセルで「済」を選んだら、灰色になって線が付くようにします。5章で覚えた `<rule>` と `<condition>` を、ブックの `<head>` の、`</head>` のすぐ上に足します。

```xml
<rule name="done" type="list">
  <option>済</option>
</rule>
<condition name="done">
  <highlight match="済" class="line-through text-[#8C8C8C]" />
</condition>
```

「済み」のセルに、それを付けます。

```xml
<td class="text-center" rule="done" condition="done"></td>
```

### 困ったこと

「済」を選ぶと、**そのセルだけが灰色になります。** 線を引きたいのは、左の「卵」や「3パック」のほうです。`match` は、自分のセルの値しか見ません。

### 解決: 同じ行の、別のセルを見る

`<condition>` の中の `<highlight>` を、次の行に変えます。

```xml
<highlight formula-r1c1='=RC3="済"' class="line-through text-[#8C8C8C]" />
```

`RC3` は、「同じ行の、3列目」です。どの列から見ても、「済み」の列を調べます。この条件を、同じ行の3つのセル全部に付けます。

```xml {13-15}
  <sheet name="買い出し" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">買い出しリスト</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>買う物</th><th>数</th><th>済み</th></tr>
      {{#each group(supplies, 'store') as g}}
      <tr class="font-bold h-24 bg-[--total]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr>
      {{#each g.items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td class="text-center" rule="done" condition="done"></td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
```

「済」を選ぶと、1行まるごと灰色になり、線が付きます。

## この章はここまで {#done}

| 困ったこと | 解決した書き方 |
|---|---|
| 同じ店の物が、ばらばらに並ぶ | `group(supplies, 'store')` |
| 自分のセルしか色が変わらない | 条件の式で `RC3` を見る |

これで、シートが5枚そろいました。最後の章では、[2号店を開きます](/guide/14-cafe-component)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（13章まで）
```xml
<!-- カフェ.xml -->
<book>
  {{const days = dates(start, end)}}
  <head>
    <var name="--main" value="{{ theme.main }}" />
    <var name="--light" value="{{ theme.light }}" />
    <var name="--line" value="{{ theme.line }}" />
    <var name="--total" value="{{ theme.total }}" />
    <var name="--accent" value="{{ theme.accent }}" />
    <class name="t-title" value="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]" />
    <class name="t-total" value="font-bold h-28 bg-[--total]" />
    <rule name="hours" type="list">
      <option>4</option>
      <option>6</option>
      <option>8</option>
    </rule>
    <condition name="closed">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
    </condition>
    <condition name="working">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight min="1" class="bg-[--accent]" />
    </condition>
    <condition name="nobody">
      <highlight formula-r1c1="=WEEKDAY(R3C)={{ closed }}" class="text-[#595959] bg-[#D9D9D9]" />
      <highlight match="0" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
    <condition name="profit">
      <highlight formula-r1c1="=RC>=0" class="text-[#006100] bg-[#C6EFCE]" />
      <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" />
    </condition>
    <rule name="done" type="list">
      <option>済</option>
    </rule>
    <condition name="done">
      <highlight formula-r1c1='=RC3="済"' class="line-through text-[#8C8C8C]" />
    </condition>
  </head>
  <sheet name="メニュー" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="t-title">{{ shop }}　メニュー</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th></tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[--accent]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="売上" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="t-title">今週の売上</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[--light]' : '' }}">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="t-total">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  <sheet name="シフト" class="tab-[--main]">
    <head>
      <column address="A" width="14"/>
      <column address="B:H" width="10"/>
      <column address="I" width="11"/>
      <column address="J" width="10"/>
      <column address="K" width="12"/>
      <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>名前</th>
        {{#each days as day}}
        <th type="date" format="m/d([$-411]aaa)" condition="closed">{{ day }}</th>
        {{/each}}
        <th>時給</th><th>時間</th><th>給料</th>
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        {{#each days as day}}
        <td class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
        {{/each}}
        <td format='#,##0"円"'>{{ person.wage }}</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC2:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="t-total">
        <td>人数</td>
        {{#each days as day}}
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R4C:R[-1]C)</td>
        {{/each}}
        <td class="text-right">合計</td>
        <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  <sheet name="利益" class="tab-[--main]">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">今週の利益</cell>
    <table address="A3" class="t-table">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[--total]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
  <sheet name="買い出し" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">買い出しリスト</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>買う物</th><th>数</th><th>済み</th></tr>
      {{#each group(supplies, 'store') as g}}
      <tr class="font-bold h-24 bg-[--total]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr>
      {{#each g.items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td class="text-center" rule="done" condition="done"></td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```
:::

::: details ねこのひるねカフェ.yaml の全体（13章まで）
```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ
theme:
  main: "#6F4E37"
  light: "#FBF3E4"
  line: "#D7BFA6"
  total: "#EAD7BF"
  accent: "#FAD4D8"
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
    cost: 120
    sold: 80
  - name: ホットココア
    note: ふわふわのクリームをたっぷりのせて
    photo: images/cocoa.jpg
    price: 480
    cost: 140
    sold: 45
  - name: いちごのパンケーキ
    note: 焼きたてに、いちごとシロップをかけて
    photo: images/pancake.jpg
    price: 620
    cost: 220
    sold: 50
    recommend: true
  - name: たまごマフィン
    note: 卵とハムをはさんだ、朝の人気もの
    photo: images/muffin.jpg
    price: 550
    cost: 200
    sold: 40
closed: 4
start: 2027-02-01
end: 2027-02-07
staff:
  - name: ひなた
    wage: 1100
    shifts:
      - date: 2027-02-01
        hours: 4
      - date: 2027-02-05
        hours: 4
  - name: みなと
    wage: 1150
    shifts:
      - date: 2027-02-02
        hours: 6
      - date: 2027-02-06
        hours: 8
  - name: あおい
    wage: 1200
    shifts:
      - date: 2027-02-07
        hours: 8
supplies:
  - name: コーヒー豆
    store: 豆の店
    amount: 2袋
  - name: 牛乳
    store: スーパー
    amount: 6本
  - name: いちご
    store: 八百屋
    amount: 4パック
  - name: 卵
    store: スーパー
    amount: 3パック
  - name: レタス
    store: 八百屋
    amount: 3個
```
:::
