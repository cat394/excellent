---
outline: 2
---

# 17. 1人ずつのシフト表

「シフト」シートには、全員の予定が並んでいます。バイトの1人ずつに、自分の予定だけが載ったシートを作って、渡せるようにします。

## 1人分のシートを部品にする {#step1}

`components` フォルダーに、`staff-sheet.xml` を作ります。働く日と時間を並べた、1人分のシートです。

```xml
<!-- components/staff-sheet.xml -->
<component>
  <head>
    <import name="cafe-sheet" src="cafe-sheet.xml" />
  </head>
  <cafe-sheet name="{{ person.name }}" title="{{ person.name }}さんのシフト" columns="2">
    <head>
      <column address="A:B" width="16"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>時間</th></tr>
      {{#each person.shifts as shift}}
      <tr class="h-24">
        <td type="date" format="m/d([$-411]aaa)" class="text-center">{{ shift.date }}</td>
        <td class="text-center">{{ shift.hours }}</td>
      </tr>
      {{/each}}
    </table>
  </cafe-sheet>
</component>
```

前の章で作った `<cafe-sheet>` を使っているので、題名やタブの色は、ほかのシートとそろいます。

`person` は、バイト1人分の値です。`{{#each staff as person}}` で使ってきたものと同じで、`person.name` が名前、`person.shifts` がシフトの配列です。

## 人数分のシートを作る {#step2}

`カフェ.xml` に `<import>` を足して、`</book>` のすぐ上で使います。

```xml
  <head>
    <import name="cafe-sheet" src="components/cafe-sheet.xml" />
    <import name="staff-sheet" src="components/staff-sheet.xml" /> // [!code ++]
    <var name="--main" value="{{ theme.main }}" />
    <!-- … -->
    </table>
  </cafe-sheet>
  {{#each staff as person}} // [!code ++]
  {{#if person.shifts}} // [!code ++]
  <staff-sheet person="{{ person }}" /> // [!code ++]
  {{/if}} // [!code ++]
  {{/each}} // [!code ++]
</book>
```

- `{{#each staff as person}}` で、バイトを1人ずつくり返します。くり返す中身がシートなので、人数分のシートができます。
- `person="{{ person }}"` で、その人の値をまるごと渡します。名前や時給を、1つずつ渡さなくてすみます。
- `{{#if person.shifts}}` は、シフトを書いてある人だけのシートを作るためです。シフトのない人に渡す予定表は、いらないからです。

作ってみると、「買い出し」の後ろに、「ひなた」「みなと」「あおい」の3枚のシートが増えています。「ひなた」のシートは、こうなります。

| 日付 | 時間 |
|---|---|
| 2/1(月) | 4 |
| 2/5(金) | 4 |

## 給料も載せる {#step3}

1日ごとの給料と、合計も載せましょう。`staff-sheet.xml` を直します。

```xml
<component>
  <head>
    <import name="cafe-sheet" src="cafe-sheet.xml" />
  </head>
  <cafe-sheet name="{{ person.name }}" title="{{ person.name }}さんのシフト" columns="2"> // [!code --]
  <cafe-sheet name="{{ person.name }}" title="{{ person.name }}さんのシフト" columns="3"> // [!code ++]
    <head>
      <column address="A:B" width="16"/> // [!code --]
      <column address="A:C" width="16"/> // [!code ++]
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>時間</th></tr> // [!code --]
      <tr class="t-head"><th>日付</th><th>時間</th><th>給料</th></tr> // [!code ++]
      {{#each person.shifts as shift}}
      <tr class="h-24">
        <td type="date" format="m/d([$-411]aaa)" class="text-center">{{ shift.date }}</td>
        <td class="text-center">{{ shift.hours }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-1]*{{ person.wage }}</td> // [!code ++]
      </tr>
      {{/each}}
      <tr class="t-total"> // [!code ++]
        <td>合計</td> // [!code ++]
        <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td> // [!code ++]
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td> // [!code ++]
      </tr> // [!code ++]
    </table>
```

`=RC[-1]*{{ person.wage }}` は、「左のセル × その人の時給」です。ひなたのシートでは `=RC[-1]*1100` に、みなとのシートでは `=RC[-1]*1150` になります。excellent の式が先に値になり、できた式を Excel が計算します。

直したのは1つのファイルですが、3人のシートの全部に、給料と合計が付きました。

| | 時間の合計 | 給料の合計 |
|---|---|---|
| ひなた | 8 | 8,800円 |
| みなと | 14 | 16,100円 |
| あおい | 8 | 9,600円 |

## 店名を入れる {#step4}

渡す紙なので、下に店名も入れます。

部品の中で使えるのは、属性で渡した値だけでした。`staff-sheet.xml` には、まだ `person` しか渡していません。`カフェ.xml` で、`shop` も渡します。

```xml
{{#each staff as person}}
{{#if person.shifts}}
<staff-sheet person="{{ person }}" /> // [!code --]
<staff-sheet person="{{ person }}" shop="{{ shop }}" /> // [!code ++]
{{/if}}
```

`staff-sheet.xml` では、`</table>` のすぐ下に、店名のセルを足します。

```xml
<component>
  <!-- … -->
  <cafe-sheet name="{{ person.name }}" title="{{ person.name }}さんのシフト" columns="3">
    <!-- … -->
      </tr>
    </table>
    <cell address="A+2" colspan="3" class="text-center">{{ shop }}</cell> // [!code ++]
  </cafe-sheet>
```

`address="A+2"` は、「表のいちばん下から数えて、2行下の A 列」という意味です。シフトの数は人によって違うので、表が何行目で終わるかも違います。`+` を使うと、どのシートでも、表から1行空けた所に入ります。

## バイトを1人足す {#step5}

新しいバイトの「そら」が入りました。`ねこのひるねカフェ.yaml` の `staff` に足します。

```yaml
staff:
  # …
    shifts:
      - date: 2027-02-07
        hours: 8
  - name: そら # [!code ++]
    wage: 1100 # [!code ++]
    shifts: # [!code ++]
      - date: 2027-02-04 # [!code ++]
        hours: 4 # [!code ++]
      - date: 2027-02-06 # [!code ++]
        hours: 4 # [!code ++]
supplies:
```

もう一度作ると、「シフト」シートに「そら」の行が増えて、「そら」のシートもできています。全員のシフト表も、1人ずつのシフト表も、同じ YAML の値から作っているので、直すのは1か所ですみます。

シフトを変えるときも、できたブックではなく YAML を直して、作り直してください。できたブックの「シフト」シートで時間を変えても、1人ずつのシートは変わりません。

確かめたら、「そら」は消しておきます。残しておいてもかまいません。

次は最後の章です。スタッフが YAML を書き間違えても、[すぐに気づけるようにします](/guide/18-cafe-param)。

## ここまでのコード {#full}

`cafe-title.xml`、`cafe-sheet.xml`、`ねこのひるねカフェ.yaml` は、前の章と同じです。

::: details カフェ.xml の全体（17章まで）
```xml
<!-- カフェ.xml -->
<book>
  {{const days = dates(start, end)}}
  <head>
    <import name="cafe-sheet" src="components/cafe-sheet.xml" />
    <import name="staff-sheet" src="components/staff-sheet.xml" />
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
  <cafe-sheet name="メニュー" title="{{ shop }}　メニュー" columns="4">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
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
  </cafe-sheet>
  <cafe-sheet name="売上" title="今週の売上" columns="7">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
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
  </cafe-sheet>
  <cafe-sheet name="シフト" title="{{ shop }}　シフト表" columns="8">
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
  </cafe-sheet>
  <cafe-sheet name="利益" title="今週の利益" columns="2">
    <head>
      <column address="A" width="20"/>
      <column address="B" width="18"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="h-24"><td>売上</td><td type="formula" format='#,##0"円"'>='売上'!total_sales</td></tr>
      <tr class="h-24"><td>材料費</td><td type="formula" format='#,##0"円"'>='売上'!total_materials</td></tr>
      <tr class="h-24"><td>バイト代</td><td type="formula" format='#,##0"円"'>='シフト'!total_wages</td></tr>
      <tr class="font-bold text-16 h-36">
        <td class="bg-[--total]">利益</td>
        <td type="formula-r1c1" format='#,##0"円"' condition="profit">=R[-3]C-R[-2]C-R[-1]C</td>
      </tr>
    </table>
  </cafe-sheet>
  <cafe-sheet name="買い出し" title="買い出しリスト" columns="3">
    <head>
      <column address="A" width="24"/>
      <column address="B:C" width="12"/>
    </head>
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
  </cafe-sheet>
  {{#each staff as person}}
  {{#if person.shifts}}
  <staff-sheet person="{{ person }}" shop="{{ shop }}" />
  {{/if}}
  {{/each}}
</book>
```
:::

::: details components/staff-sheet.xml
```xml
<!-- components/staff-sheet.xml -->
<component>
  <head>
    <import name="cafe-sheet" src="cafe-sheet.xml" />
  </head>
  <cafe-sheet name="{{ person.name }}" title="{{ person.name }}さんのシフト" columns="3">
    <head>
      <column address="A:C" width="16"/>
    </head>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>時間</th><th>給料</th></tr>
      {{#each person.shifts as shift}}
      <tr class="h-24">
        <td type="date" format="m/d([$-411]aaa)" class="text-center">{{ shift.date }}</td>
        <td class="text-center">{{ shift.hours }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-1]*{{ person.wage }}</td>
      </tr>
      {{/each}}
      <tr class="t-total">
        <td>合計</td>
        <td type="formula-r1c1" class="text-center">=SUM(R4C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R4C:R[-1]C)</td>
      </tr>
    </table>
    <cell address="A+2" colspan="3" class="text-center">{{ shop }}</cell>
  </cafe-sheet>
</component>
```
:::
