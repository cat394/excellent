---
outline: 2
---

# 13. 日付を並べる

1号店のブックに戻って、毎週のシフト表を、もっと短い YAML で作れるようにします。スタッフが毎週書く値が少ないほど、楽になり、間違いも減ります。

## 1週間の日付を自動で並べる {#step1}

`ねこのひるねカフェ.yaml` には、7日分の日付を書いています。始まりの日と終わりの日だけを書けば、間の日付が並ぶようにしましょう。

YAML の `days:` から始まる8行を消して、代わりに `start` と `end` を書きます。

```yaml
    sold: 40
closed: 4
days: # [!code --]
  - 2027-02-01 # [!code --]
  - 2027-02-02 # [!code --]
  - 2027-02-03 # [!code --]
  - 2027-02-04 # [!code --]
  - 2027-02-05 # [!code --]
  - 2027-02-06 # [!code --]
  - 2027-02-07 # [!code --]
start: 2027-02-01 # [!code ++]
end: 2027-02-07 # [!code ++]
staff:
```

`カフェ.xml` では、`<book>` のすぐ下に1行を足します。

```xml
<!-- カフェ.xml -->
<book>
  {{const days = dates(start, end)}} // [!code ++]
  <head>
```

`dates(start, end)` のように、式の中で、名前の後ろに `( )` が付いているものを**関数**といいます。

- `( )` の中には、関数に使ってほしい値を書きます。これを、「値を渡す」といいます。2つ以上渡すときは、`,` で区切ります。
- 関数は、渡された値を使って、決まった仕事をします。
- 仕事が終わると、結果を返します。式の中の `dates(start, end)` が、その結果に置き換わると考えてください。

どんな仕事をするかは、関数の名前ごとに決まっています。`dates` に渡すのは、始まりの日と終わりの日です。返ってくるのは、その間の日付を1日ずつ並べた配列です。

| | |
|---|---|
| 渡した値 | `start`（2027-02-01）と `end`（2027-02-07） |
| 返ってきた結果 | `['2027-02-01', '2027-02-02', …, '2027-02-07']` |

つまり、`{{const days = dates(start, end)}}` は、9章で7つの日付を手で並べたときと、同じ配列になります。

名前も、これまでと同じ `days` にしたので、シートはそのままで動きます。

`start` を `2027-02-08` に、`end` を `2027-02-14` に変えると、来週のシフト表になります。確かめたら、元に戻しておきます。

## シフトを日付で書く {#step2}

バイトの `hours` は、7日分を順番に並べているので、何日の時間なのかが読み取りにくくなっています。働く日だけを、日付と一緒に書くようにしましょう。

YAML の `staff` で、それぞれの人の `hours` を消して、代わりに `shifts` を書きます。

```yaml
staff:
  - name: ひなた
    wage: 1100
    hours: # [!code --]
      - 4 # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 4 # [!code --]
      - "" # [!code --]
      - "" # [!code --]
    shifts: # [!code ++]
      - date: 2027-02-01 # [!code ++]
        hours: 4 # [!code ++]
      - date: 2027-02-05 # [!code ++]
        hours: 4 # [!code ++]
  - name: みなと
    wage: 1150
    hours: # [!code --]
      - "" # [!code --]
      - 6 # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 8 # [!code --]
      - "" # [!code --]
    shifts: # [!code ++]
      - date: 2027-02-02 # [!code ++]
        hours: 6 # [!code ++]
      - date: 2027-02-06 # [!code ++]
        hours: 8 # [!code ++]
  - name: あおい
    wage: 1200
    hours: # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 8 # [!code --]
    shifts: # [!code ++]
      - date: 2027-02-07 # [!code ++]
        hours: 8 # [!code ++]
```

`shifts` は、働く日（`date`）と時間（`hours`）を並べた配列です。休みの日は、書かなくてかまいません。

「シフト」シートでは、時間のセルのくり返しを変えます。

```xml
<sheet name="シフト" class="tab-[--main]">
  <!-- … -->
  <table address="A3" class="t-table">
    <!-- … -->
    <tr class="h-24">
      <td>{{ person.name }}</td>
      {{#each person.hours as hour}} // [!code --]
      <td class="text-center" rule="hours" condition="working">{{ hour }}</td> // [!code --]
      {{#each days as day}} // [!code ++]
      <td class="text-center" rule="hours" condition="working">{{#if person.shifts}}{{#each person.shifts as shift}}{{#if shift.date == day}}{{ shift.hours }}{{/if}}{{/each}}{{/if}}</td> // [!code ++]
      {{/each}}
```

長いですが、使っているのは `{{#each}}` と `{{#if}}` だけです。外側から順に読んでみます。

1. `{{#each days as day}}`：日付を1日ずつ順番に
2. `{{#if person.shifts}}`：シフトが書いてある人なら
3. `{{#each person.shifts as shift}}`：その人のシフトを1つずつ見て
4. `{{#if shift.date == day}}`：日付がこの列と同じなら
5. `{{ shift.hours }}`：時間を入れる

`==` は、「同じなら」という意味です。日付は `2027-02-01` のように、月と日を2けたで書いてください。`2027/2/1` と書くと、同じ日付とみなされません。

作ってみると、前と同じシフト表になります。ひなたに、2/4 のシフトを足してみてください。

```yaml
staff:
  - name: ひなた
    wage: 1100
    shifts:
      - date: 2027-02-01
        hours: 4
      - date: 2027-02-04 # [!code ++]
        hours: 4 # [!code ++]
      - date: 2027-02-05
```

2/4(木) の赤が消えます。確かめたら、足したシフトは消しておきます。

次は、もう1つの関数で、[買い出しのリスト](/guide/14-cafe-shopping)を作ります。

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
```
:::
