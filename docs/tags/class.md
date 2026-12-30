# \<class>

クラスの組み合わせに、名前を付けます。同じ見た目を、何か所にも付けるときに使います。`<book>` か `<component>` の `<head>` に書きます。

```xml
<book>
  <head>
    <class name="t-head" value="font-bold text-center border" />
  </head>
  <sheet name="sheet1">
    <cell address="A1" class="t-head">cell1</cell>
  </sheet>
</book>
```

## 属性

| 属性 | 値 | 例 | 必須 | 内容 |
|---|---|---|---|---|
| `name` | [文字](/attributes/values#text) | `t-head` | はい | 名前。スペースは入れられない |
| `value` | [クラス](/attributes/class) | `font-bold border` | はい | スペースで区切って並べる |

## メモ

- ほかのクラスと並べられます。後ろに書いたほうを優先します（`class="t-head text-left"` は左揃え）。
- `value` に、ほかの `<class>` の名前は書けません。[`<var>`](/tags/var) は使えます。
- `border` のような、もとからあるクラスと同じ名前を付けると、`<class>` のほうを使います。
- セルで、`<head>` にない名前を使うと、無視してログに残します。
- 同じ名前を2回書くと、後に書いたほうを使い、ログに残します。
- 使える範囲は、[`<head>`](/tags/head#scope) にあります。

## 例

YAML の値で、クラスを選びます。

```xml
<book>
  <head>
    <class name="type-a" value="bg-[#E2EEDA] font-bold" />
    <class name="type-b" value="bg-[#DDEBF7]" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      {{#each items as item}}
      <!-- item.type が a なら type-a -->
      <tr class="type-{{ item.type }}"><td>{{ item.name }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
