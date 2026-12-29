# \<filepath>

ヘッダーとフッターに、ブックのあるフォルダーの場所を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<footer>
  <left><filepath/><filename/></left>
</footer>
```

`C:\書類\見積書.xlsx` のように出ます。`<filepath/>` だけだと、ファイル名の付かない `C:\書類\` になります。属性はありません。
