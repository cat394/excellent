---
outline: 2
---

# 9. リンクを付ける

押すと、ほかのシートや、地図のページが開くようにします。

## ほかのシートへ移る {#step1}

「予定」シートの題名の下に、「持ち物」シートへのリンクを置きます。リンクは、セルの `link` に行き先を書いて付けます。

```xml
<!-- 旅のしおり.xml -->
<cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
<cell address="A2" link="#'持ち物'!A1">持ち物へ</cell> // [!code ++]
```

`#` は「このブックの中」という意味です。その後ろに、シートの名前を `' '` で囲んで書き、`!` と番地を続けます。`#'持ち物'!A1` は、「持ち物」シートの A1 です。

「宿」と「持ち物」のシートには、「予定」へ戻るリンクを置きます。2枚とも、題名の下に同じ1行を足します。

```xml
<!-- 旅のしおり.xml -->
<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">宿</cell>
<cell address="A2" link="#'予定'!A1">予定へ</cell> // [!code ++]
<!-- … -->
<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">持ち物</cell>
<cell address="A2" link="#'予定'!A1">予定へ</cell> // [!code ++]
```

## 地図のページを開く {#step2}

「予定」の表では、宿を「宿」シートに、ほかの場所を地図のページにつなげます。

```xml
<!-- 旅のしおり.xml -->
{{#if plan.kind == '移動'}}
<td>{{ plan.from }} → {{ plan.to }}</td>
{{:else if plan.kind == '宿'}}
<td>{{ plan.place }}に泊まる</td> // [!code --]
<td link="#'宿'!A1">{{ plan.place }}に泊まる</td> // [!code ++]
{{:else}}
<td>{{ plan.place }}</td> // [!code --]
<td link="https://www.google.com/maps/search/{{ plan.place }}">{{ plan.place }}</td> // [!code ++]
{{/if}}
<td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td>
```

Web のページにつなげるときは、`https://` から始まる住所を書きます。Google マップでは、`https://www.google.com/maps/search/` の後ろに場所の名前を付けると、その場所を探したページになります。

`{{ plan.place }}` には、行ごとに違う場所が入ります。清水寺の行の行き先は、`https://www.google.com/maps/search/清水寺` です。場所を足しても、住所を1つずつ調べなくてすみます。

作り直して、リンクを押してみてください。リンクの付いたセルは、青い文字に下線が付きます。

次は、[しおりを印刷します](/courses/layout/10-print)。

::: details ここまでのコード
```xml
<!-- 旅のしおり.xml -->
<book>
  <sheet name="予定" class="tab-[#316745]">
    <head>
      <column address="A" width="18"/>
      <column address="B" width="10"/>
      <column address="C" width="30"/>
      <column address="D" width="20"/>
      <column address="E" width="40"/>
    </head>
    <cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">{{ title }}</cell>
    <cell address="A2" link="#'持ち物'!A1">持ち物へ</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
        <th>日にち</th><th>時間</th><th>行き先</th><th>写真</th><th>メモ</th>
      </tr>
      {{#each days as day}}
      {{#each day.plans as plan, i}}
      <tr class="{{ plan.kind == '移動' or plan.kind == '宿' ? 'bg-[#F7F6F1]' : '' }}">
        {{#if i == 0}}
        <td rowspan="{{ day.plans.length }}" class="text-center bg-[#FFFFFF]">
          {{ day.name }}<br/><span class="text-9 text-[#8C8C8C]">{{ day.area }}</span>
        </td>
        {{/if}}
        <td class="text-center">{{ plan.time }}</td>
        {{#if plan.kind == '移動'}}
        <td>{{ plan.from }} → {{ plan.to }}</td>
        {{:else if plan.kind == '宿'}}
        <td link="#'宿'!A1">{{ plan.place }}に泊まる</td>
        {{:else}}
        <td link="https://www.google.com/maps/search/{{ plan.place }}">{{ plan.place }}</td>
        {{/if}}
        <td>{{#if plan.photo}}<img src="{{ plan.photo }}" height="2.6"/>{{/if}}</td>
        <td class="wrap">
          {{#if plan.reserve}}<span class="font-bold text-[#B4532A]">要予約</span>{{/if}}
          {{#if plan.memo}}{{ plan.memo }}{{/if}}
        </td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
  <sheet name="宿" class="tab-[#B8860B]">
    <head>
      <column address="A" width="14"/>
      <column address="B" width="40"/>
    </head>
    <cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">宿</cell>
    <cell address="A2" link="#'予定'!A1">予定へ</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="h-30"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">名前</th><td>{{ inn.name }}</td></tr>
      <tr class="h-30"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">電話</th><td class="text-14 font-bold">{{ inn.phone }}</td></tr>
      <tr class="h-48"><th class="text-center text-[#7A5A00] bg-[#F8EFD4]">時間</th><td>{{ inn.check_in }} から入れる<br/>{{ inn.check_out }} までに出る</td></tr>
    </table>
  </sheet>
  <sheet name="持ち物" class="tab-[#2F6690]">
    <head>
      <column address="A" width="14"/>
      <column address="B" width="40"/>
      <column address="C" width="10"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">持ち物</cell>
    <cell address="A2" link="#'予定'!A1">予定へ</cell>
    <table address="A3" class="align-middle border border-[#CFCCC2]">
      <tr class="text-center h-24 text-[#2F6690] bg-[#DEEAF3]">
        <th>種類</th><th>持ち物</th><th>確認</th>
      </tr>
      {{#each bags as bag}}
      {{#each bag.items as item, i}}
      <tr class="h-24">
        {{#if i == 0}}
        <th rowspan="{{ bag.items.length }}" class="text-center text-[#2F6690] bg-[#F3F7FA]">{{ bag.name }}</th>
        {{/if}}
        <td>{{ item }}</td>
        <td class="text-14 text-center">□</td>
      </tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```

`春の京都.yaml` は、[8章](/courses/layout/08-sheets)から変わっていません。
:::
