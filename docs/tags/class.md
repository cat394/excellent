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

| 属性 | 内容 | 値 | 必須 |
|---|---|---|---|
| `name` | 名前。スペースは入れられない | [文字](/attributes/values#text) | はい |
| `value` | スペースで区切って並べる | [クラス](/attributes/class) | はい |

## メモ

- ほかのクラスと並べられます。後ろに書いたほうを優先します（`class="t-head text-left"` は左揃え）。
- 使う側では、`class="type-{{ item.type }}"` のように、値から名前を作れます。
- コンポーネントの `value` には、[渡した値](/tags/component#head-value)を書けます。
- `value` に、ほかの `<class>` の名前は書けません。[`<var>`](/tags/var) は使えます。
- 名前のスコープについては、[スコープ](/scope)を参照してください。
- `border` のような、もとからあるクラスと同じ名前を付けると、`<class>` のほうを使います。
- セルで、`<head>` にない名前を使うと、無視してログに残します。
- 同じ名前を2回書くと、後に書いたほうを使い、ログに残します。

## 例

```xml
<book>
  <head>
    <class name="type-a" value="bg-[#E2EEDA] font-bold" />
    <class name="type-b" value="bg-[#DDEBF7]" />
  </head>
  <sheet name="sheet1">
    <table address="A1">
      <tr class="type-a"><td>cell1</td></tr>
      <tr class="type-b"><td>cell2</td></tr>
    </table>
  </sheet>
</book>
```
