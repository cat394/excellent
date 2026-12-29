# \<option>

セルの ▼ から選べる値です。`type="list"` の [`<rule>`](/tags/rule) の中に、1つずつ書きます。

```xml
<rule name="status" type="list">
  <option>未着手</option>
  <option>完了</option>
</rule>
```

属性はありません。`{{#each}}` でくり返せます。

```xml
<rule name="owner" type="list">
  {{#each owners as owner}}<option>{{ owner }}</option>{{/each}}
</rule>
```

> [!NOTE] メモ
> カンマは使えません。全部つないで255文字までです。Excel には、選択肢をカンマでつないだ1つの文字で渡すためです。
