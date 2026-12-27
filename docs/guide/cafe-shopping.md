---
outline: 2
---

# 8. 買い出しに行く

初心者編 ●●●● ・ 中級者編 ●●● ・ **上級者編 ●○○**

ここから上級者編です。来週の材料を買いに行くリストを作ります。YAML の `supplies` には、買う物が、思い付いた順に書いてあります。

## 段階1: 店ごとにまとめる {#step1}

### まず、知っているやり方で

`{{#each}}` で並べてみます。`</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="買い出し">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">買い出しリスト</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]"><th>買う物</th><th>数</th><th>店</th></tr>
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

### 困ったこと

| 買う物 | 数 | 店 |
|---|---|---|
| コーヒー豆 | 2袋 | 豆の店 |
| 牛乳 | 6本 | **スーパー** |
| いちご | 4パック | 八百屋 |
| 卵 | 3パック | **スーパー** |
| レタス | 3個 | 八百屋 |

上から順に買うと、スーパーと八百屋に2回ずつ行くことになります。

### もう少し工夫してみる

4章の `{{#if}}` を使えば、店ごとに分けられそうです。`<sheet name="買い出し">` から `</sheet>` までを、次のコードに置き換えます。

```xml
  <sheet name="買い出し">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">買い出しリスト</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]"><th>買う物</th><th>数</th><th>済み</th></tr>
      <tr class="font-bold h-24 bg-[{{ theme.total }}]"><td colspan="3">豆の店</td></tr>
      {{#each supplies as item}}
      {{#if item.store == '豆の店'}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td></td>
      </tr>
      {{/if}}
      {{/each}}
      <tr class="font-bold h-24 bg-[{{ theme.total }}]"><td colspan="3">スーパー</td></tr>
      {{#each supplies as item}}
      {{#if item.store == 'スーパー'}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td></td>
      </tr>
      {{/if}}
      {{/each}}
      <tr class="font-bold h-24 bg-[{{ theme.total }}]"><td colspan="3">八百屋</td></tr>
      {{#each supplies as item}}
      {{#if item.store == '八百屋'}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td class="text-center">{{ item.amount }}</td>
        <td></td>
      </tr>
      {{/if}}
      {{/each}}
    </table>
  </sheet>
```

店ごとにまとまりました。でも、同じかたまりを店の数だけ書いています。それに、もっと困ることがあります。YAML の `supplies` に、パン屋で買う物を足してみてください。

```yaml
  - name: マフィン
    store: パン屋
    amount: 20個
```

**マフィンが、リストのどこにも出ません。** XML に「パン屋」のかたまりがないからです。このまま出かけたら、買い忘れます。

### 解決: `group` で、同じ店どうしをまとめる

`group(supplies, 'store')` は、`store` の値が同じものを、1つのグループにまとめます。もう一度、シートを置き換えます。

```xml {9-11,15}
  <sheet name="買い出し">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">買い出しリスト</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]"><th>買う物</th><th>数</th><th>済み</th></tr>
      {{#each group(supplies, 'store') as g}}
      <tr class="font-bold h-24 bg-[{{ theme.total }}]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr>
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

- `g.key` が店の名前、`g.items` がその店で買う物のリストです。
- 店の名前は、XML のどこにも書いていません。YAML にある店が、そのまま見出しになります。

パン屋の見出しと、マフィンが出ました。YAML を並べ替えなくても、店ごとにまとまります。確かめたら、足したマフィンは消してもかまいません。

## 段階2: 買った物に線を引く {#step2}

### まず、知っているやり方で

「済み」のセルで「済」を選んだら、灰色になるようにします。6章で覚えた `<rule>` と `<condition>` を、上の `<head>` の、`</head>` のすぐ上に足します。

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
<td class="text-center" rule="done" condition="done"/>
```

### 困ったこと

「済」を選ぶと、**そのセルだけが灰色になります。** 線を引きたいのは、左の「卵」や「3パック」のほうです。`match` は、自分のセルの値しか見ません。

### 解決: 同じ行の、別のセルを見る

`<condition>` の中の `<highlight>` を、次の行に変えます。

```xml
<highlight formula-r1c1='=RC3="済"' class="line-through text-[#8C8C8C]" />
```

`RC3` は、「同じ行の3列目」です。どの列から見ても、「済み」の列を調べます。この条件を、同じ行の3つのセル全部に付けます。

```xml {13-15}
  <sheet name="買い出し">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">買い出しリスト</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]"><th>買う物</th><th>数</th><th>済み</th></tr>
      {{#each group(supplies, 'store') as g}}
      <tr class="font-bold h-24 bg-[{{ theme.total }}]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr>
      {{#each g.items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td class="text-center" rule="done" condition="done"/>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
```

「済」を選ぶと、1行まるごと灰色になり、取り消し線が付きます。

これで、シートが5枚そろいました。次は、[店の色をまとめて変えられる](/guide/cafe-theme)ようにします。

## ここまでのコード {#full}

::: details カフェ.xml の全体（8章まで）
```xml
<!-- カフェ.xml -->
<book>
  <head>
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
      <highlight min="1" class="bg-[{{ theme.accent }}]" />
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
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }}">
        <td>{{ item.name }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
        <td type="number" format='#,##0"円"'>{{ item.cost }}</td>
        <td type="number" class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  {{const days = dates(start, end)}}
  <sheet name="シフト">
    <head>
      <column address="A" width="14"/>
      <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
    </head>
    <cell address="A1" colspan="{{ days.length + 1 }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　シフト表</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>名前</th>
        {{#each days as day}}
        <th type="date" format="m/d([$-411]aaa)" class="w-10" condition="closed">{{ day }}</th>
        {{/each}}
        <th class="w-11">時給</th><th class="w-10">時間</th><th class="w-12">給料</th>
      </tr>
      {{#each staff as person}}
      <tr class="h-24">
        <td>{{ person.name }}</td>
        {{#each days as day}}
        <td type="number" class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td>
        {{/each}}
        <td type="number" format='#,##0"円"'>{{ person.wage }}</td>
        <td type="formula-r1c1" class="text-center">=SUM(RC[-{{ days.length + 1 }}]:RC[-2])</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]*RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td>人数</td>
        {{#each days as day}}
        <td type="formula-r1c1" class="text-center" condition="nobody">=COUNT(R[-{{ staff.length }}]C:R[-1]C)</td>
        {{/each}}
        <td class="text-right">合計</td>
        <td type="formula-r1c1" class="text-center">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_wages">=SUM(R[-{{ staff.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  <sheet name="利益">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の利益</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[{{ theme.total }}]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </sheet>
  <sheet name="買い出し">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">買い出しリスト</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]"><th>買う物</th><th>数</th><th>済み</th></tr>
      {{#each group(supplies, 'store') as g}}
      <tr class="font-bold h-24 bg-[{{ theme.total }}]"><td colspan="3">{{ g.key }}（{{ g.items.length }}つ）</td></tr>
      {{#each g.items as item}}
      <tr class="h-24">
        <td condition="done">{{ item.name }}</td>
        <td class="text-center" condition="done">{{ item.amount }}</td>
        <td class="text-center" rule="done" condition="done"/>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
