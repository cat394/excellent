---
outline: 2
---

# 9. 店を着せ替える

初心者編 ●●●● ・ 中級者編 ●●● ・ **上級者編 ●●○**

シートが5枚になりました。店の色を変えたり、見た目を直したりするのが、少し大変になっています。

## 段階1: 変わらない色をなくす {#var}

### まず、知っているやり方で

YAML の `theme` を、1章の[抹茶カフェの色](/guide/first-book#theme)に貼り替えて、作り直してみてください。

### 困ったこと

題名や見出しは緑になりました。でも、**おすすめとシフトの一部がピンクのまま、売上の1行おきの背景もクリーム色のままです。** `カフェ.xml` に、`#FAD4D8` や `#FBF3E4` と直接書いたからです。

### 解決: 色に名前を付けて、名前で使う

`<var>` は、色などの値に名前を付けます。いちばん上の `<head>` のすぐ下に書きます。

```xml
    <var name="--main" value="{{ theme.main }}" />
    <var name="--light" value="{{ theme.light }}" />
    <var name="--line" value="{{ theme.line }}" />
    <var name="--total" value="{{ theme.total }}" />
    <var name="--accent" value="{{ theme.accent }}" />
```

使う所では、`bg-[--main]` のように書きます。`? :` の中でも使えます。

```xml
<!-- 前 --> {{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}
<!-- 後 --> {{ item.recommend ? 'font-bold bg-[--accent]' : '' }}
```

XML の中には `--main` や `--accent` という名前だけが残り、本当の色は YAML の1か所で決まります。

## 段階2: 同じクラスを何度も書かない {#class}

### まず、知っているやり方で

見出しの文字を、少し大きく（`text-12`）してみましょう。`カフェ.xml` の中から、次の行を探します。

```xml
<tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
```

### 困ったこと

**メニュー、売上、シフト、買い出しの、4か所にあります。** 1か所でも直し忘れると、そのシートだけ見た目がずれます。

### 解決: クラスの組み合わせに名前を付ける

`<class>` は、よく使うクラスの組み合わせに名前を付けます。`<var>` のすぐ下に書きます。

```xml
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="font-bold text-center h-24 text-[#FFFFFF] bg-[--main]" />
    <class name="t-total" value="font-bold h-28 bg-[--total]" />
```

使う所は、とても短くなります。

```xml
<tr class="t-head">
```

文字を大きくしたいときは、`t-head` の1行に `text-12` を足すだけです。4枚のシートが、全部変わります。

## 全部を置き換える {#step3}

置き換える所が多いので、`カフェ.xml` の中身を、次のコードに丸ごと貼り替えてください。シート見出しの色（`tab-[--main]`）も足してあります。

```xml
<!-- カフェ.xml -->
<book>
  <head>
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
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]">{{ shop }}　メニュー</cell>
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
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]">今週の売上</cell>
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
    <cell address="A1" colspan="{{ days.length + 1 }}" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]">{{ shop }}　シフト表</cell>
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
    <cell address="A1" colspan="2" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]">今週の利益</cell>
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
    <cell address="A1" colspan="3" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]">買い出しリスト</cell>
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

作り直すと、おすすめも、シフトの色も、シート見出しも、全部テーマの色になります。

**自分だけのテーマも作れます。** `main` には、白い文字が読める濃い色を選びます。`light`、`line`、`total` には、同じ色を薄くしたものを使うと、まとまって見えます。

最後の章では、題名を1つの部品にして、[2号店を開きます](/guide/cafe-component)。
