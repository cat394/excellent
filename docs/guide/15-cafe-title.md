---
outline: 2
---

# 15. 題名を部品にする

`カフェ.xml` には、題名のセルが5つあります。

```xml
<cell address="A1" colspan="4" class="t-title">{{ shop }}　メニュー</cell>
<cell address="A1" colspan="7" class="t-title">今週の売上</cell>
<cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell>
<cell address="A1" colspan="2" class="t-title">今週の利益</cell>
<cell address="A1" colspan="3" class="t-title">買い出しリスト</cell>
```

違うのは、文字と、広げる列の数だけです。同じ形の所を1つのファイルにまとめて、5枚のシートで使い回せるようにします。

## 部品のファイルを作る {#step1}

まずは、「メニュー」シートの題名だけを、そのまま別のファイルに移してみます。

`練習` フォルダーの中に、`components` という名前のフォルダーを作ります。メモ帳で次のコードを書いて、その中に `cafe-title.xml` という名前で保存します。

```xml
<!-- components/cafe-title.xml -->
<component>
  <cell address="A1" colspan="4" class="t-title">ねこのひるねカフェ　メニュー</cell>
</component>
```

```text
練習
├─ ねこのひるねカフェ.yaml   ← 「ブックを作る」で選ぶ
├─ カフェ.xml
├─ components
│  └─ cafe-title.xml         ← 新しく作った部品
└─ images
```

このように、別のファイルに分けた部品を、**コンポーネント**といいます。`カフェ.xml` は全体を `<book>` で囲みましたが、コンポーネントは `<component>` で囲みます。中には、これまでと同じタグを書けます。

## 部品を使う {#step2}

`カフェ.xml` で、どのファイルを使うかを決めます。最初の `<head>` のすぐ下に、`<import>` を足してください。

```xml
{{const days = dates(start, end)}}
<head>
  <import name="cafe-title" src="components/cafe-title.xml" /> // [!code ++]
  <var name="--main" value="{{ theme.main }}" />
```

- `src` は、部品のファイルの場所です。`カフェ.xml` のあるフォルダーから見た場所を書きます。
- `name` は、部品を使うときのタグの名前です。`<table>` のような元からあるタグと区別するために、`cafe-title` のように `-` を入れます。

これで、`<cafe-title />` というタグを使えるようになりました。「メニュー」シートの題名を、このタグに変えます。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
    <column address="D" width="12"/>
  </head>
  <cell address="A1" colspan="4" class="t-title">{{ shop }}　メニュー</cell> // [!code --]
  <cafe-title /> // [!code ++]
  <table address="A3" class="t-table">
```

「ブックを作る」で `ねこのひるねカフェ.yaml` を選ぶと、「メニュー」シートに、前と同じ題名が出ます。`<cafe-title />` と書いた所に、`cafe-title.xml` の中身が入りました。

## 題名を渡す {#step3}

このままほかのシートで使うと、全部「メニュー」という題名になってしまいます。シートごとに変わる所を、`{{ }}` に変えましょう。

```xml
<!-- components/cafe-title.xml -->
<component>
  <cell address="A1" colspan="4" class="t-title">ねこのひるねカフェ　メニュー</cell> // [!code --]
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell> // [!code ++]
</component>
```

`text` と `columns` は、自分で決めた名前です。ここに入れる値は、部品を使うタグに、属性として書きます。

```xml
<sheet name="メニュー" class="tab-[--main]">
  <!-- … -->
    <column address="D" width="12"/>
  </head>
  <cafe-title /> // [!code --]
  <cafe-title text="{{ shop }}　メニュー" columns="4" /> // [!code ++]
  <table address="A3" class="t-table">
```

作ってみると、題名は前と同じです。次のように値が入っています。

| タグに書いた属性 | 部品の中の `{{ }}` | 入る値 |
|---|---|---|
| `text="{{ shop }}　メニュー"` | `{{ text }}` | ねこのひるねカフェ　メニュー |
| `columns="4"` | `{{ columns }}` | 4 |

YAML に `shop: ねこのひるねカフェ` と書くと、`{{ shop }}` に値が入りました。部品も同じです。違うのは、値を書く場所が、YAML ではなくタグの属性になることだけです。

**部品の中で使えるのは、属性で渡した値だけです。** `cafe-title.xml` の中に `{{ shop }}` と書いても、店名は入りません。店名を出したいときは、上のように `カフェ.xml` のほうで `{{ shop }}` を使って渡します。こうしておくと、部品のファイルとタグだけを見れば、何が出るかが分かります。

## ほかのシートでも使う {#step4}

残りの4枚のシートの題名も、`<cafe-title>` に変えます。

```xml
<sheet name="売上" class="tab-[--main]">
  <!-- … -->
  </head>
  <cell address="A1" colspan="7" class="t-title">今週の売上</cell> // [!code --]
  <cafe-title text="今週の売上" columns="7" /> // [!code ++]
  <table address="A3" class="t-table">
<!-- … -->
<sheet name="シフト" class="tab-[--main]">
  <!-- … -->
  </head>
  <cell address="A1" colspan="8" class="t-title">{{ shop }}　シフト表</cell> // [!code --]
  <cafe-title text="{{ shop }}　シフト表" columns="8" /> // [!code ++]
  <table address="A3" class="t-table">
<!-- … -->
<sheet name="利益" class="tab-[--main]">
  <!-- … -->
  </head>
  <cell address="A1" colspan="2" class="t-title">今週の利益</cell> // [!code --]
  <cafe-title text="今週の利益" columns="2" /> // [!code ++]
  <table address="A3" class="t-table">
<!-- … -->
<sheet name="買い出し" class="tab-[--main]">
  <!-- … -->
  </head>
  <cell address="A1" colspan="3" class="t-title">買い出しリスト</cell> // [!code --]
  <cafe-title text="買い出しリスト" columns="3" /> // [!code ++]
  <table address="A3" class="t-table">
```

5枚とも、前と同じ題名が出ます。

## 題名の形をまとめて変える {#step5}

形は1つのファイルにまとまったので、直すのも1か所です。題名のすぐ下に、色の帯を付けてみましょう。`cafe-title.xml` に1行を足します。

```xml
<!-- components/cafe-title.xml -->
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
  <cell address="A2" colspan="{{ columns }}" class="bg-[--accent]"></cell> // [!code ++]
</component>
```

作ってみると、5枚の題名の全部に帯が付きます。`{{ columns }}` を帯にも使ったので、帯の長さも、シートごとの題名に合っています。

帯は、付けたままでも、消してもかまいません。

題名のほかにも、5枚のシートで同じ所があります。次は、[シートの形をそろえます](/guide/16-cafe-sheet)。

## ここまでのコード {#full}

`ねこのひるねカフェ.yaml` は、[14章](/guide/14-cafe-shopping#full)と同じです。

::: details カフェ.xml の全体（15章まで）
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

::: details components/cafe-title.xml
```xml
<!-- components/cafe-title.xml -->
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title">{{ text }}</cell>
</component>
```
:::
