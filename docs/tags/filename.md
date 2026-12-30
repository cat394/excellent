# \<filename>

ヘッダーとフッターに、ブックのファイル名を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><filename/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```

`book1.xlsx` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&F` と同じです。
- フォルダーの場所も出すときは、前に [`<filepath/>`](/tags/filepath) を書きます。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <left><filename/></left>
        <right><sheetname/></right>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
