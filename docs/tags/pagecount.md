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
  …
</sheet>
```

`3` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&N` と同じです。
- ブックを作るときではなく、印刷するときに Excel が数えます。

## 例

`1 / 3` のように、ページ番号と並べます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><pagenumber/> / <pagecount/></center>
      </footer>
    </print>
  </head>
  …
</sheet>
```
