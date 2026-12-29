# \<printtime>

ヘッダーとフッターに、印刷した時刻を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<footer>
  <right><printdate/>&#160;<printtime/></right>
</footer>
```

`2027/1/31 9:30` のように出ます。ブックを作った時刻ではなく、印刷するときの時刻です。属性はありません。
