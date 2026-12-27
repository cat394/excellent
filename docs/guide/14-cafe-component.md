---
outline: 2
---

# 14. 2号店を開く

初心者編 ●●●●●●● ・ 中級者編 ●●●● ・ **上級者編 ●●●**

店の人気が出て、2号店を開くことになりました。その前に、最後の「同じことを何度も書いている所」を片付けます。

## 段階1: 題名を部品にする {#step1}

### まず、知っているやり方で

題名の下に、ピンク色の細い帯を付けてみます。「メニュー」シートの題名のすぐ下に、1行足します。

```xml
<cell address="A2" colspan="4" class="bg-[--accent]"></cell>
```

### 困ったこと

きれいになりました。**でも、あと4枚のシートにも、同じ行を足すことになります。** 帯の色や高さを変えるときも、5か所を直します。

7章の `<class>` でまとめられるのは、見た目だけです。`<cell>` を1つ増やすことはできません。

### 解決: タグごと、部品にする

`練習` フォルダーの中に `components` という名前のフォルダーを作り、次のコードを `cafe-title.xml` という名前で保存します。これを、**コンポーネント**といいます。

```xml
<!-- components/cafe-title.xml -->
<component>
  <head>
    <param name="text" />
    <param name="columns" type="number" />
  </head>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

```text
練習
├─ ねこのひるねカフェ.yaml   ← 「ブックを作る」で選ぶ
├─ カフェ.xml
├─ images
└─ components
   └─ cafe-title.xml
```

題名の `<cell>` を、そのまま部品に入れました。シートごとに違うのは、題名の文字と、何列分に広げるかだけです。それを `<param>` で受け取ります。

| `<param>` | 受け取るもの | 使う所 |
|---|---|---|
| `text` | 題名の文字 | `{{ text }}` |
| `columns` | 何列分に広げるか | `{{ columns }}` |

`カフェ.xml` の、最初の `<head>` のすぐ下に、部品を読み込む1行を足します。

```xml
<import name="cafe-title" src="components/cafe-title.xml" />
```

これで、`<cafe-title>` というタグを使えるようになりました。「メニュー」シートの題名と、さっき足した帯の2行を、次の1行に置き換えます。

```xml
<cafe-title text="{{ shop }}　メニュー" columns="4" />
```

帯のない、前と同じ題名に戻ります。残りの4枚の題名も、それぞれ次の行に置き換えます。上から、売上、シフト、利益、買い出しです。

```xml
<cafe-title text="今週の売上" columns="7" />
<cafe-title text="{{ shop }}　シフト表" columns="8" />
<cafe-title text="今週の利益" columns="2" />
<cafe-title text="買い出しリスト" columns="3" />
```

ピンク色の帯は、`cafe-title.xml` の `<cell>` のすぐ下に、1行だけ足します。

```xml
<cell address="A2" colspan="{{ columns }}" class="bg-[--accent]"></cell>
```

**1か所に足しただけで、5枚の題名に、全部帯が付きました。** 帯は、付けたままでも、消してもかまいません。

## 段階2: 2号店のブックを作る {#step2}

1. `ねこのひるねカフェ.yaml` をコピーして、`うみねこカフェ.yaml` という名前にします。
2. メモ帳で開き、`shop` を `うみねこカフェ` に、`theme` を11章の[海辺のカフェの色](/guide/11-cafe-yaml#theme)に変えます。商品やバイトも、好きなように変えます。
3. 「ブックを作る」で、`うみねこカフェ.yaml` を選びます。

**2号店のブックができました。** `カフェ.xml` には、1文字も触っていません。3号店も、10号店も、YAML を1つ足すだけです。

## 上級者編はここまで {#done}

**1章で遊んだ完成品を、全部自分の手で作りました。開店おめでとうございます！**

| 困ったこと | 解決した書き方 |
|---|---|
| 日付を全部書き直す | `dates` |
| 同じ店の物が、ばらばらに並ぶ | `group` |
| 自分のセルしか色が変わらない | 条件の式で `RC3` を見る |
| 同じタグを、シートの数だけ直す | コンポーネント |

「何度も同じことを書いている」「直し忘れそう」と感じたら、それを楽にする書き方がないか、探してみてください。

| 次に試すこと | ヒント |
|---|---|
| 題名の横に、店のロゴを入れる | [画像を置く](/xml/cells#img) |
| 買う物の名前から、店のページを開けるようにする | [リンク（link）](/xml/cells) |
| 題名の一部だけ、色を変える | [文字の一部の書式](/xml/class#span) |
| YAML の書き間違いを、ログで見つける | [値の宣言](/template/param) |
| 見出しに ▼ を付けて、絞り込めるようにする | [フィルター](/xml/cells#filter) |

仕事で使う帳票も、作り方は同じです。見積書やガントチャートの完成品が、[すぐに試せる例](/guide/getting-started#examples)にあります。

## 完成したコード {#full}

`components/cafe-title.xml` は、[段階1](#step1)にあります。

::: details カフェ.xml の全体（完成）
```xml
<!-- カフェ.xml -->
<book>
  {{const days = dates(start, end)}}
  <head>
    <import name="cafe-title" src="components/cafe-title.xml" />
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
    <cafe-title text="{{ shop }}　メニュー" columns="4" />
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
    <cafe-title text="今週の売上" columns="7" />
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
    <cafe-title text="{{ shop }}　シフト表" columns="8" />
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
    <cafe-title text="今週の利益" columns="2" />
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
    <cafe-title text="買い出しリスト" columns="3" />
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

::: details ねこのひるねカフェ.yaml の全体（完成）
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
