# 7. 部品にする

4枚のシートの題名は、どれも同じ形です。コンポーネントという部品にして、使い回します。

## 部品を作る {#step1}

`練習` フォルダーの中に `components` という名前のフォルダーを作り、次のコードを `cafe-title.xml` という名前で保存します。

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
└─ components
   └─ cafe-title.xml
```

- `<param>` は、使う側から受け取る値です。題名の文字（`text`）と、何列分に広げるか（`columns`）を受け取ります。
- `default` で書いた `<var>` は、使う側に同じ名前の `<var>` があれば、その色になります。なので、テーマの色がそのまま使われます。

## 部品を使う {#step2}

`カフェ.xml` の、最初の `<head>` のすぐ下に、部品を読み込む1行を足します。

```xml
<import name="cafe-title" src="components/cafe-title.xml" />
```

4枚のシートにある `<cell address="A1" …>` の行を、それぞれ次の行に置き換えます。上から、売上、シフト、利益、買い出しです。

```xml
<cafe-title text="{{ shop }}　今週の売上" columns="7" />
<cafe-title text="{{ shop }}　シフト表" columns="{{ days.length + 1 }}" />
<cafe-title text="今週の利益" columns="2" />
<cafe-title text="買い出しリスト" columns="3" />
```

見た目は変わりません。でも、題名の文字を大きくしたいときは、`cafe-title.xml` を1か所直すだけで、4枚が全部変わります。

**これで、1章の完成品と同じブックのできあがりです。** 開店おめでとうございます！

## 次のお題 {#next}

| お題 | ヒント |
|---|---|
| 2号店を開く | YAML をコピーして、別の名前で保存して書き換える。`カフェ.xml` は同じものを使える |
| 売れた数が50以上の商品を、緑の文字にする | [条件でクラスを付ける](/template/#class) |
| 商品の写真や、店のロゴを入れる | [画像を置く](/xml/cells#img) |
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
  <sheet name="売上" class="tab-[--main]">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cafe-title text="{{ shop }}　今週の売上" columns="7" />
    <table address="A3" class="t-table">
      <tr class="t-head">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[--light]' : '' }} {{ item.recommend ? 'font-bold bg-[--accent]' : '' }}">
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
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
