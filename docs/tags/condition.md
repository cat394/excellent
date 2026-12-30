# \<condition>

セルの値によって、見た目を変えます。Excel の「条件付き書式」です。`<book>` か `<component>` の `<head>` に書き、セルの `condition` 属性で使います。

```xml
<book>
  <head>
    <condition name="condition1">
      <highlight match="OK" class="bg-[#C6EFCE]" />
      <highlight match="NG" class="bg-[#FFC7CE]" />
    </condition>
  </head>
  <sheet name="sheet1">
    <cell address="A1" condition="condition1">OK</cell>
  </sheet>
</book>
```

## 属性

| 属性 | 値 | 例 | 内容 |
|---|---|---|---|
| `name` | [文字](/attributes/values#text) | `condition1` | 名前。セルの `condition` に書く |

`name` は必須です。

## 許可する内容

- 0個以上の [`<highlight>`](/tags/highlight)

## メモ

- [`{{#if}}`](/template/if) は、ブックを作るときに決まります。`<condition>` は、できたブックで値を変えるたびに変わります。
- 2つ以上に当てはまるときは、先に書いた `<highlight>` を優先します。背景と太字のように、違うものなら両方が付きます。
- セルの `class` より優先します。
- 名前のスコープについては、[スコープ](/scope)を参照してください。
- `<head>` にない名前を使ったセルは、ログに残します。
- 同じ名前を2回書くと、後に書いたほうを使い、ログに残します。
- `<highlight>` が1つもないと、見た目は変わりません。ログにも残しません。

## 例

```xml
<book>
  <head>
    <condition name="condition1">
      <!-- 80以上は緑 -->
      <highlight min="80" class="bg-[#C6EFCE]" />
      <!-- 50以下は赤の太字 -->
      <highlight max="50" class="bg-[#FFC7CE] font-bold" />
    </condition>
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <tr><td condition="condition1">90</td></tr>
      <tr><td condition="condition1">60</td></tr>
      <tr><td condition="condition1">30</td></tr>
    </table>
  </sheet>
</book>
```
