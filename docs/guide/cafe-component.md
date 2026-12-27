---
outline: 2
---

# 10. 2号店を開く

初心者編 ●●●● ・ 中級者編 ●●● ・ **上級者編 ●●●**

店の人気が出て、2号店を開くことになりました。その前に、最後の「同じことを何度も書いている所」を片付けます。

## 段階1: 題名を部品にする {#step1}

### まず、知っているやり方で

5枚のシートの題名を、もう少し高い帯（`h-60`）にしてみましょう。9章の `<class>` を使えば、クラスは1つにまとめられます。

### 困ったこと

題名には、`address="A1"` や `colspan`、文字の書き方もあります。題名の下に線を引いたり、右にロゴを入れたりしたくなったら、**やっぱり5枚のシートを全部直します。** `<class>` でまとめられるのは、見た目だけだからです。

### 解決: タグごと、部品にする

`練習` フォルダーの中に `components` という名前のフォルダーを作り、次のコードを `cafe-title.xml` という名前で保存します。これを、コンポーネントといいます。

```xml
<!-- components/cafe-title.xml -->
<component>
  <head>
    <param name="text" />
    <param name="columns" type="number" />
    <var name="--main" default="#6F4E37" />
  </head>
  <cell address="A1" colspan="{{ columns }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]">{{ text }}</cell>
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

- `<param>` は、使う側から受け取る値です。題名の文字（`text`）と、何列分に広げるか（`columns`）を受け取ります。
- `default` で書いた `<var>` は、使う側に同じ名前の `<var>` があれば、その色になります。なので、テーマの色がそのまま使われます。

`カフェ.xml` の、最初の `<head>` のすぐ下に、部品を読み込む1行を足します。

```xml
<import name="cafe-title" src="components/cafe-title.xml" />
```

5枚のシートにある `<cell address="A1" …>` の行を、それぞれ次の行に置き換えます。上から、メニュー、売上、シフト、利益、買い出しです。

```xml
<cafe-title text="{{ shop }}　メニュー" columns="4" />
<cafe-title text="今週の売上" columns="7" />
<cafe-title text="{{ shop }}　シフト表" columns="{{ days.length + 1 }}" />
<cafe-title text="今週の利益" columns="2" />
<cafe-title text="買い出しリスト" columns="3" />
```

`cafe-title.xml` の `h-45` を `h-60` に変えて、作り直してみてください。1か所直しただけで、5枚の題名が全部変わります。

## 段階2: 2号店のブックを作る {#step2}

1. `ねこのひるねカフェ.yaml` をコピーして、`うみねこカフェ.yaml` という名前にします。
2. メモ帳で開き、`shop` を `うみねこカフェ` に、`theme` を1章の[海辺のカフェの色](/guide/first-book#theme)に変えます。商品やバイトも、好きなように変えます。
3. 「ブックを作る」で、`うみねこカフェ.yaml` を選びます。

**2号店のブックができました。** `カフェ.xml` には、1文字も触っていません。3号店も、10号店も、YAML を1つ足すだけです。

## 上級者編はここまで {#done}

**1章で遊んだ完成品を、全部自分の手で作りました。開店おめでとうございます！**

| 困ったこと | 解決した書き方 |
|---|---|
| 店が増えると、リストから抜ける | `group` |
| 自分のセルしか色が変わらない | `formula-r1c1` の条件 |
| テーマを変えても、残る色がある | `<var>` |
| 同じ見た目を、シートの数だけ直す | `<class>` |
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

::: details カフェ.xml の全体（完成）
```xml
<!-- カフェ.xml -->
<book>
  <head>
    <import name="cafe-title" src="components/cafe-title.xml" />
    <var name="--main" value="{{ theme.main }}" />
    <var name="--light" value="{{ theme.light }}" />
    <var name="--line" value="{{ theme.line }}" />
    <var name="--total" value="{{ theme.total }}" />
    <var name="--accent" value="{{ theme.accent }}" />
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
      <tr class="t-head">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[--accent]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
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
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
        <td type="number" format='#,##0"円"'>{{ item.cost }}</td>
        <td type="number" class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="t-total">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_sales">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"' name="total_materials">=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
  {{const days = dates(start, end)}}
  <sheet name="シフト" class="tab-[--main]">
    <head>
      <column address="A" width="14"/>
      <print area="A1:H{{ staff.length + 3 }}" orientation="landscape" paper="a4" fit-width="1" center="horizontal">
        <footer>
          <center>変更したいときは、オーナーに声をかけてください</center>
        </footer>
      </print>
    </head>
    <cafe-title text="{{ shop }}　シフト表" columns="{{ days.length + 1 }}" />
    <table address="A3" class="t-table">
      <tr class="t-head">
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
      <tr class="t-total">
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
        <td class="text-center" rule="done" condition="done"/>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```
:::
