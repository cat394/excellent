# \<pagecount>

ヘッダーとフッターに、全部のページ数を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><pagecount/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```

`3` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&N` と同じです。
- ブックを作るときではなく、印刷するときに Excel が数えます。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <!-- 1 / 3 のように出す -->
        <center><pagenumber/> / <pagecount/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
