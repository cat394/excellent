# \<sheetname>

ヘッダーとフッターに、シート名を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><sheetname/></center>
      </footer>
    </print>
  </head>
  …
</sheet>
```

`sheet1` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&A` と同じです。
- できたブックでシート名を変えると、印刷に出る名前も変わります。

## 例

左にシート名、右にページ番号を出します。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <left><sheetname/></left>
        <right><pagenumber/></right>
      </footer>
    </print>
  </head>
  …
</sheet>
```
