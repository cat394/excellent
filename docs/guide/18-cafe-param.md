---
outline: 2
---

# 18. 渡す値を決めておく

ブックは、これで全部できあがりました。最後に、自分のほかの人が使うときのことを考えておきます。

部品を使う人は、どの属性を書けばよいかを知りたくなります。YAML を直すスタッフは、書き間違えることもあります。どんな値が要るかを `<param>` で書いておくと、どちらにも役立ちます。

## 部品に渡す値を書く {#step1}

`cafe-title.xml` に渡すのは、`text` と `columns` でした。それを、`<head>` の中に書きます。

```xml
<!-- components/cafe-title.xml -->
<component>
  <head> // [!code ++]
    <param name="text" /> // [!code ++]
    <param name="columns" type="number" /> // [!code ++]
  </head> // [!code ++]
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```

- `name` は、渡す値の名前です。
- `type` は、値の種類です。`number` は数です。文字のときは、書きません。

`<param>` を書いても、できるブックは変わりません。変わるのは、次の2つです。

- ファイルの上のほうを見るだけで、`text` と `columns` を渡せばよいと分かります。
- `<cafe-title text="今週の売上" />` のように `columns` を書き忘れると、「ログ」シートに `<cafe-title>の「columns」が渡されていません。` と残ります。

ほかの2つの部品にも書きます。

```xml
<!-- components/cafe-sheet.xml -->
<component>
  <head>
    <import name="cafe-title" src="cafe-title.xml" />
    <param name="name" /> // [!code ++]
    <param name="title" /> // [!code ++]
    <param name="columns" type="number" /> // [!code ++]
  </head>
  <sheet name="{{ name }}" class="tab-[--main]">
    <cafe-title text="{{ title }}" columns="{{ columns }}" />
    <slot />
  </sheet>
</component>
```

```xml
<component>
  <head>
    <import name="cafe-sheet" src="cafe-sheet.xml" />
    <param name="person" type="object"> // [!code ++]
      <param name="name" /> // [!code ++]
      <param name="wage" type="number" /> // [!code ++]
      <param name="shifts" type="list" value=""> // [!code ++]
        <param name="date" type="date" /> // [!code ++]
        <param name="hours" type="number" /> // [!code ++]
      </param> // [!code ++]
    </param> // [!code ++]
    <param name="shop" /> // [!code ++]
  </head>
```

`person` のように、中に名前の付いた値がまとまっているものは、`type="object"` です。`shifts` のような配列は、`type="list"` です。どちらも、中の値を、内側の `<param>` に書けます。

`shifts` の `value=""` は、「書かなければ、空にする」という意味です。`value` を付けた値は、省略できます。

## YAML に書く値を書く {#step2}

`<param>` は、`カフェ.xml` にも書けます。`カフェ.xml` に値を渡すのは YAML なので、**YAML に何を書けばよいか**を決めることになります。

```xml
<head>
  <import name="cafe-sheet" src="components/cafe-sheet.xml" />
  <import name="staff-sheet" src="components/staff-sheet.xml" />
  <param name="shop" /> // [!code ++]
  <param name="theme" type="object" /> // [!code ++]
  <param name="menu" type="list" /> // [!code ++]
  <param name="start" type="date" /> // [!code ++]
  <param name="end" type="date" /> // [!code ++]
  <param name="closed" type="number" /> // [!code ++]
  <param name="staff" type="list" /> // [!code ++]
  <param name="supplies" type="list" /> // [!code ++]
  <var name="--main" value="{{ theme.main }}" />
```

`type="date"` は日付です。`template` は、書かなくてもかまいません。

`<param>` を1つでも書くと、YAML の値と照らし合わせるようになります。`shop` を `shopp` と打ち間違えたときは、ログに次の2行が残ります。

- `「shop」がYAMLにありません。`
- `「shopp」は、テンプレートの<param>にありません。`

## 商品の書き間違いを見つける {#step3}

`menu` の中の値も書いておきましょう。`<param name="menu" … />` の `/>` を `>` に変えて、内側に足します。

```xml
<head>
  <!-- … -->
  <param name="shop" />
  <param name="theme" type="object" />
  <param name="menu" type="list" /> // [!code --]
  <param name="menu" type="list"> // [!code ++]
    <param name="name" /> // [!code ++]
    <param name="note" /> // [!code ++]
    <param name="photo" /> // [!code ++]
    <param name="price" type="number" /> // [!code ++]
    <param name="cost" type="number" /> // [!code ++]
    <param name="sold" type="number" /> // [!code ++]
    <param name="recommend" type="boolean" value="" /> // [!code ++]
  </param> // [!code ++]
  <param name="start" type="date" />
```

`recommend` は、おすすめの商品にだけ書くので、`value=""` を付けて省略できるようにします。`type="boolean"` は、`true` か `false` です。

スタッフが、値段を数ではなく文字で書いたとします。

```yaml
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450 # [!code --]
    price: 四百五十円 # [!code ++]
    cost: 120
```

ブックを作ると、カフェラテの売上が `#VALUE!` になります。Excel には、文字の「四百五十円」を計算できないからです。`#VALUE!` だけを見ても、どこを直せばよいかは分かりませんが、「ログ」シートには、直す所が書いてあります。

- `「menu」の1番目の「price」は数値で書いてください: 四百五十円`

確かめたら、`450` に戻しておきます。

## 残りの値も書く {#step4}

バイトの中も書きます。`shifts` の書き方は、`staff-sheet.xml` と同じです。

```xml
<head>
  <!-- … -->
  <param name="end" type="date" />
  <param name="closed" type="number" />
  <param name="staff" type="list" /> // [!code --]
  <param name="staff" type="list"> // [!code ++]
    <param name="name" /> // [!code ++]
    <param name="wage" type="number" /> // [!code ++]
    <param name="shifts" type="list" value=""> // [!code ++]
      <param name="date" type="date" /> // [!code ++]
      <param name="hours" type="number" /> // [!code ++]
    </param> // [!code ++]
  </param> // [!code ++]
  <param name="supplies" type="list" />
```

買う物の中も書きます。

```xml
<head>
  <!-- … -->
    </param>
  </param>
  <param name="supplies" type="list" /> // [!code --]
  <param name="supplies" type="list"> // [!code ++]
    <param name="name" /> // [!code ++]
    <param name="store" /> // [!code ++]
    <param name="amount" /> // [!code ++]
  </param> // [!code ++]
  <var name="--main" value="{{ theme.main }}" />
```

店の色には、`value` に1号店の色を書いておきます。

```xml
<head>
  <import name="cafe-sheet" src="components/cafe-sheet.xml" />
  <import name="staff-sheet" src="components/staff-sheet.xml" />
  <param name="shop" />
  <param name="theme" type="object" /> // [!code --]
  <param name="theme" type="object"> // [!code ++]
    <param name="main" value="#6F4E37" /> // [!code ++]
    <param name="light" value="#FBF3E4" /> // [!code ++]
    <param name="line" value="#D7BFA6" /> // [!code ++]
    <param name="total" value="#EAD7BF" /> // [!code ++]
    <param name="accent" value="#FAD4D8" /> // [!code ++]
  </param> // [!code ++]
  <param name="menu" type="list">
```

こうすると、YAML に `theme` を書かなかった店は、1号店と同じ色になります。`theme` に `main` だけを書けば、`main` だけが変わって、残りは1号店の色のままです。

## 2号店の YAML を合わせる {#second}

12章で作った `うみねこカフェ.yaml` は、13章より前の書き方のままです。「ブックを作る」で選ぶと、ログに、次のような記録が残ります。

- `「start」がYAMLにありません。`
- `「end」がYAMLにありません。`
- `「staff」の1番目の「hours」は、テンプレートの<param>にありません。`
- `「supplies」がYAMLにありません。`
- `「days」は、テンプレートの<param>にありません。`

これが、そのまま直す所の一覧になっています。`days` を `start` と `end` に、`hours` を `shifts` に変えて、`supplies` を足します。

```yaml
    sold: 40
closed: 3
days: # [!code --]
  - 2027-02-01 # [!code --]
  - 2027-02-02 # [!code --]
  - 2027-02-03 # [!code --]
  - 2027-02-04 # [!code --]
  - 2027-02-05 # [!code --]
  - 2027-02-06 # [!code --]
  - 2027-02-07 # [!code --]
staff: # [!code --]
  - name: なぎさ # [!code --]
    wage: 1100 # [!code --]
    hours: # [!code --]
      - 8 # [!code --]
      - "" # [!code --]
      - 6 # [!code --]
      - "" # [!code --]
      - 6 # [!code --]
      - "" # [!code --]
      - 4 # [!code --]
  - name: かもめ # [!code --]
    wage: 1150 # [!code --]
    hours: # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 6 # [!code --]
      - "" # [!code --]
      - 8 # [!code --]
      - 4 # [!code --]
start: 2027-02-01 # [!code ++]
end: 2027-02-07 # [!code ++]
staff: # [!code ++]
  - name: なぎさ # [!code ++]
    wage: 1100 # [!code ++]
    shifts: # [!code ++]
      - date: 2027-02-01 # [!code ++]
        hours: 8 # [!code ++]
      - date: 2027-02-03 # [!code ++]
        hours: 6 # [!code ++]
      - date: 2027-02-05 # [!code ++]
        hours: 6 # [!code ++]
      - date: 2027-02-07 # [!code ++]
        hours: 4 # [!code ++]
  - name: かもめ # [!code ++]
    wage: 1150 # [!code ++]
    shifts: # [!code ++]
      - date: 2027-02-04 # [!code ++]
        hours: 6 # [!code ++]
      - date: 2027-02-06 # [!code ++]
        hours: 8 # [!code ++]
      - date: 2027-02-07 # [!code ++]
        hours: 4 # [!code ++]
supplies: # [!code ++]
  - name: コーヒー豆 # [!code ++]
    store: 豆の店 # [!code ++]
    amount: 2袋 # [!code ++]
  - name: いちご # [!code ++]
    store: 八百屋 # [!code ++]
    amount: 3パック # [!code ++]
```

もう一度作ると、問題は0件になり、2号店のブックにも、買い出しのリストと、1人ずつのシフト表ができます。

## できあがりです {#done}

**1章で遊んだ完成品を、全部自分の手で作りました。開店おめでとうございます！**

ファイルごとの役目をまとめておきます。

| ファイル | 書いてあるもの |
|---|---|
| `ねこのひるねカフェ.yaml`、`うみねこカフェ.yaml` | 店ごとの値。スタッフが直すのは、ここだけ |
| `カフェ.xml` | YAML に書く値の決まりと、シートごとの表 |
| `components` の3つのファイル | いくつものシートで使う形 |

「何度も同じことを書いている」「直し忘れそう」と感じたら、それを楽にする書き方がないか、探してみてください。

| 次に試すこと | ヒント |
|---|---|
| 題名の横に、店のロゴを入れる | [画像を置く](/xml/cells#img) |
| 買う物の名前から、店のページを開けるようにする | [リンク（link）](/xml/cells) |
| 題名の一部だけ、色を変える | [文字の一部の書式](/xml/class#span) |
| 見出しに ▼ を付けて、絞り込めるようにする | [フィルター](/xml/cells#filter) |

仕事で使う帳票も、作り方は同じです。見積書やガントチャートの完成品が、[すぐに試せる例](/guide/getting-started#examples)にあります。

## 完成したコード {#full}

::: details カフェ.xml の全体（完成）
```xml
<!-- カフェ.xml -->
<book>
  {{const days = dates(start, end)}}
  <head>
    <import name="cafe-sheet" src="components/cafe-sheet.xml" />
    <import name="staff-sheet" src="components/staff-sheet.xml" />
    <param name="shop" />
    <param name="theme" type="object">
      <param name="main" value="#6F4E37" />
      <param name="light" value="#FBF3E4" />
      <param name="line" value="#D7BFA6" />
      <param name="total" value="#EAD7BF" />
      <param name="accent" value="#FAD4D8" />
    </param>
    <param name="menu" type="list">
      <param name="name" />
      <param name="note" />
      <param name="photo" />
      <param name="price" type="number" />
      <param name="cost" type="number" />
      <param name="sold" type="number" />
      <param name="recommend" type="boolean" value="" />
    </param>
    <param name="start" type="date" />
    <param name="end" type="date" />
    <param name="closed" type="number" />
    <param name="staff" type="list">
      <param name="name" />
      <param name="wage" type="number" />
      <param name="shifts" type="list" value="">
        <param name="date" type="date" />
        <param name="hours" type="number" />
      </param>
    </param>
    <param name="supplies" type="list">
      <param name="name" />
      <param name="store" />
      <param name="amount" />
    </param>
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

::: details components/cafe-title.xml（完成）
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
:::

::: details components/cafe-sheet.xml（完成）
```xml
<!-- components/cafe-sheet.xml -->
<component>
  <head>
    <import name="cafe-title" src="cafe-title.xml" />
    <param name="name" />
    <param name="title" />
    <param name="columns" type="number" />
  </head>
  <sheet name="{{ name }}" class="tab-[--main]">
    <cafe-title text="{{ title }}" columns="{{ columns }}" />
    <slot />
  </sheet>
</component>
```
:::

::: details components/staff-sheet.xml（完成）
```xml
<!-- components/staff-sheet.xml -->
<component>
  <head>
    <import name="cafe-sheet" src="cafe-sheet.xml" />
    <param name="person" type="object">
      <param name="name" />
      <param name="wage" type="number" />
      <param name="shifts" type="list" value="">
        <param name="date" type="date" />
        <param name="hours" type="number" />
      </param>
    </param>
    <param name="shop" />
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

::: details うみねこカフェ.yaml の全体（完成）
```yaml
# うみねこカフェ.yaml
template: カフェ.xml
shop: うみねこカフェ
theme:
  main: "#2F6690"
  light: "#EEF5FA"
  line: "#B0CCDF"
  total: "#D3E5F0"
  accent: "#FFE3C2"
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 480
    cost: 120
    sold: 60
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
closed: 3
start: 2027-02-01
end: 2027-02-07
staff:
  - name: なぎさ
    wage: 1100
    shifts:
      - date: 2027-02-01
        hours: 8
      - date: 2027-02-03
        hours: 6
      - date: 2027-02-05
        hours: 6
      - date: 2027-02-07
        hours: 4
  - name: かもめ
    wage: 1150
    shifts:
      - date: 2027-02-04
        hours: 6
      - date: 2027-02-06
        hours: 8
      - date: 2027-02-07
        hours: 4
supplies:
  - name: コーヒー豆
    store: 豆の店
    amount: 2袋
  - name: いちご
    store: 八百屋
    amount: 3パック
```
:::
