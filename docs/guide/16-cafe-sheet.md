---
outline: 2
---

# 16. シートの形をそろえる

5枚のシートは、どれも次の形をしています。

```xml
<sheet name="シートの名前" class="tab-[--main]">
  <!-- 列の幅など -->
  <cafe-title text="題名" columns="列の数" />
  <!-- 表 -->
</sheet>
```

タブの色と題名はどのシートにもあって、列の幅と表は、シートごとに違います。同じ所を部品にして、違う所だけをシートごとに書けるようにしましょう。

## シートの部品を作る {#step1}

`components` フォルダーに、`cafe-sheet.xml` を作ります。

```xml
<!-- components/cafe-sheet.xml -->
<component>
  <head>
    <import name="cafe-title" src="cafe-title.xml" />
  </head>
  <sheet name="{{ name }}" class="tab-[--main]">
    <cafe-title text="{{ title }}" columns="{{ columns }}" />
    <slot />
  </sheet>
</component>
```

コンポーネントの中でも、別のコンポーネントを使えます。前の章で作った `<cafe-title>` を、ここで使っています。`src` には、この `cafe-sheet.xml` のあるフォルダーから見た場所を書きます。同じフォルダーにあるので、ファイルの名前だけです。

`name`、`title`、`columns` は、前の章と同じように、属性で渡してもらいます。`columns` は、受け取ったものを、そのまま `<cafe-title>` に渡しています。

新しいのは、`<slot />` です。`<slot />` の所には、この部品を使うタグの**中に書いたもの**が入ります。使ってみると分かりやすいので、いちばん短い「利益」シートで試します。

## 「利益」シートで使う {#step2}

`カフェ.xml` に `<import>` を足して、「利益」シートの `<sheet>` を `<cafe-sheet>` に変えます。

```xml
<head>
  <import name="cafe-title" src="components/cafe-title.xml" />
  <import name="cafe-sheet" src="components/cafe-sheet.xml" /> // [!code ++]
  <var name="--main" value="{{ theme.main }}" />
  <!-- … -->
  </table>
</sheet>
<sheet name="利益" class="tab-[--main]"> // [!code --]
<cafe-sheet name="利益" title="今週の利益" columns="2"> // [!code ++]
  <head>
    <column address="A" width="20"/>
    <column address="B" width="18"/>
  </head>
  <cafe-title text="今週の利益" columns="2" /> // [!code --]
  <table address="A3" class="t-table">
    <!-- … -->
    </tr>
  </table>
</sheet> // [!code --]
</cafe-sheet> // [!code ++]
<sheet name="買い出し" class="tab-[--main]">
```

題名の行は消します。題名は、`cafe-sheet.xml` のほうに書いてあるからです。閉じるタグも `</cafe-sheet>` に変えるのを、忘れないでください。

これまでの `<cafe-title />` は、1つのタグで終わっていました。`<cafe-sheet>` は、`<table>` のように、始まりと終わりのタグで中身を囲みます。囲んだ `<head>` と `<table>` が、`<slot />` の所に入ります。

| 書いたもの | 入る所 |
|---|---|
| `name="利益"` | `<sheet name="{{ name }}">` |
| `title="今週の利益"` | `<cafe-title text="{{ title }}">` |
| `columns="2"` | `<cafe-title columns="{{ columns }}">` |
| 囲んだ `<head>` と `<table>` | `<slot />` |

作ってみると、「利益」シートは前と同じです。

## 残りのシートでも使う {#step3}

残りの4枚も、同じように変えます。`<sheet>` を `<cafe-sheet>` に変えて、`<cafe-title>` の `text` と `columns` を、`<cafe-sheet>` の `title` と `columns` に移します。

`カフェ.xml` では `<cafe-title>` を使わなくなるので、`<import>` も1つ消します。

```xml
  <head>
    <import name="cafe-title" src="components/cafe-title.xml" /> // [!code --]
    <import name="cafe-sheet" src="components/cafe-sheet.xml" />
  <!-- … -->
  </head>
  <sheet name="メニュー" class="tab-[--main]"> // [!code --]
  <cafe-sheet name="メニュー" title="{{ shop }}　メニュー" columns="4"> // [!code ++]
    <head>
    <!-- … -->
    </head>
    <cafe-title text="{{ shop }}　メニュー" columns="4" /> // [!code --]
    <table address="A3" class="t-table">
    <!-- … -->
    </table>
  </sheet> // [!code --]
  </cafe-sheet> // [!code ++]
  <sheet name="売上" class="tab-[--main]"> // [!code --]
  <cafe-sheet name="売上" title="今週の売上" columns="7"> // [!code ++]
    <head>
    <!-- … -->
    </head>
    <cafe-title text="今週の売上" columns="7" /> // [!code --]
    <table address="A3" class="t-table">
    <!-- … -->
    </table>
  </sheet> // [!code --]
  </cafe-sheet> // [!code ++]
  <sheet name="シフト" class="tab-[--main]"> // [!code --]
  <cafe-sheet name="シフト" title="{{ shop }}　シフト表" columns="8"> // [!code ++]
    <head>
    <!-- … -->
    </head>
    <cafe-title text="{{ shop }}　シフト表" columns="8" /> // [!code --]
    <table address="A3" class="t-table">
    <!-- … -->
    </table>
  </sheet> // [!code --]
  </cafe-sheet> // [!code ++]
  <cafe-sheet name="利益" title="今週の利益" columns="2">
  <!-- … -->
  </cafe-sheet>
  <sheet name="買い出し" class="tab-[--main]"> // [!code --]
  <cafe-sheet name="買い出し" title="買い出しリスト" columns="3"> // [!code ++]
    <head>
    <!-- … -->
    </head>
    <cafe-title text="買い出しリスト" columns="3" /> // [!code --]
    <table address="A3" class="t-table">
    <!-- … -->
    </table>
  </sheet> // [!code --]
  </cafe-sheet> // [!code ++]
</book>
```

これで、`カフェ.xml` には、シートごとに違うものだけが残りました。題名やタブの色は、`cafe-sheet.xml` を見れば分かります。

## 5枚の形をまとめて変える {#step4}

`cafe-sheet.xml` を直すと、5枚のシートが全部変わります。タブの色を変えてみましょう。

```xml
<!-- components/cafe-sheet.xml -->
<component>
  <head>
    <import name="cafe-title" src="cafe-title.xml" />
  </head>
  <sheet name="{{ name }}" class="tab-[--main]"> // [!code --]
  <sheet name="{{ name }}" class="tab-[--accent]"> // [!code ++]
    <cafe-title text="{{ title }}" columns="{{ columns }}" />
    <slot />
  </sheet>
</component>
```

5枚のタブが、全部うすい桃色になります。確かめたら、`--main` に戻しておきます。

次は、この部品を使って、バイトの[1人ずつに渡すシフト表](/guide/17-cafe-staff)を作ります。

## ここまでのコード {#full}

`cafe-sheet.xml` は、[この章の最初](#step1)にあります。`cafe-title.xml` と `ねこのひるねカフェ.yaml` は、前の章と同じです。

::: details カフェ.xml の全体（16章まで）
```xml
<!-- カフェ.xml -->
<book>
  {{const days = dates(start, end)}}
  <head>
    <import name="cafe-sheet" src="components/cafe-sheet.xml" />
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
</book>
```
:::
