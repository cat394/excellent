---
outline: 2
---

# 13. 買い出しに行く

初心者編 ●●●●●●● ・ 中級者編 ●●●● ・ **上級者編 ●●○**

来週の材料を買いに行くリストを作ります。店ごとにまとまっていて、買った物に線を引けるようにします。

## 買う物を書く {#step1}

YAML のいちばん下に、買う物を足します。順番は、思い付いたままでかまいません。

```yaml
    shifts:
      - date: 2027-02-07
        hours: 8
supplies: # [!code ++]
  - name: コーヒー豆 # [!code ++]
    store: 豆の店 # [!code ++]
    amount: 2袋 # [!code ++]
  - name: 牛乳 # [!code ++]
    store: スーパー # [!code ++]
    amount: 6本 # [!code ++]
  - name: いちご # [!code ++]
    store: 八百屋 # [!code ++]
    amount: 4パック # [!code ++]
  - name: 卵 # [!code ++]
    store: スーパー # [!code ++]
    amount: 3パック # [!code ++]
  - name: レタス # [!code ++]
    store: 八百屋 # [!code ++]
    amount: 3個 # [!code ++]
```

## 店ごとに並べる {#step2}

`group` は、同じ値のものどうしをまとめる関数です。`group(supplies, 'store')` と書くと、`supplies` を `store` の値ごとにまとめて、グループを並べた配列を返します。

`カフェ.xml` の `</book>` のすぐ上に、「買い出し」シートを足してください。

```xml
    </table>
  </sheet>
  <sheet name="買い出し" class="tab-[--main]"> // [!code ++]
    <head> // [!code ++]
      <column address="A" width="24"/> // [!code ++]
      <column address="B:C" width="12"/> // [!code ++]
    </head> // [!code ++]
    <cell address="A1" colspan="3" class="t-title">買い出しリスト</cell> // [!code ++]
    <table address="A3" class="t-table"> // [!code ++]
      <tr class="t-head"><th>買う物</th><th>数</th><th>済み</th></tr> // [!code ++]
      {{#each group(supplies, 'store') as g}} // [!code ++]
      <tr class="font-bold h-24 bg-[--total]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr> // [!code ++]
      {{#each g.items as item}} // [!code ++]
      <tr class="h-24"> // [!code ++]
        <td>{{ item.name }}</td> // [!code ++]
        <td class="text-center">{{ item.amount }}</td> // [!code ++]
        <td class="text-center"></td> // [!code ++]
      </tr> // [!code ++]
      {{/each}} // [!code ++]
      {{/each}} // [!code ++]
    </table> // [!code ++]
  </sheet> // [!code ++]
</book>
```

くり返しが、二重になっています。

- 外側の `{{#each}}` は、店を1つずつくり返します。`g.key` が、店の名前です。
- 内側の `{{#each}}` は、その店で買う物を1つずつくり返します。`g.items` が、その店で買う物の配列です。

「豆の店」「スーパー」「八百屋」の見出しの下に、買う物がまとまりました。

YAML のいちばん下に、パン屋で買う物も足してみてください。XML を直さなくても、パン屋の見出しが増えます。

```yaml
supplies:
  # …
  - name: レタス
    store: 八百屋
    amount: 3個
  - name: マフィン # [!code ++]
    store: パン屋 # [!code ++]
    amount: 20個 # [!code ++]
```

## 買った物に線を引く {#step3}

右端の「済み」の列で「済」を選んだら、その行が灰色になって、線が付くようにします。5章で使った `<rule>` と `<condition>` を、ブックの `<head>` に足します。

```xml
<head>
  <!-- … -->
    <highlight formula-r1c1="=0>RC" class="text-[#9C0006] bg-[#FFC7CE]" />
  </condition>
  <rule name="done" type="list"> // [!code ++]
    <option>済</option> // [!code ++]
  </rule> // [!code ++]
  <condition name="done"> // [!code ++]
    <highlight formula-r1c1='=RC3="済"' class="line-through text-[#8C8C8C]" /> // [!code ++]
  </condition> // [!code ++]
</head>
```

`RC3` は「同じ行の、3列目」、つまり「済み」の列です。買う物の行の3つのセル全部にこの条件を付けると、どのセルも「済み」の列を見て、一緒に色が変わります。

右端のセルには、選べるように `rule="done"` も付けます。

```xml
<sheet name="買い出し" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <!-- … -->
    {{#each g.items as item}}
    <tr class="h-24">
      <td>{{ item.name }}</td> // [!code --]
      <td class="text-center">{{ item.amount }}</td> // [!code --]
      <td class="text-center"></td> // [!code --]
      <td condition="done">{{ item.name }}</td> // [!code ++]
      <td class="text-center" condition="done">{{ item.amount }}</td> // [!code ++]
      <td class="text-center" rule="done" condition="done"></td> // [!code ++]
    </tr>
```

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
