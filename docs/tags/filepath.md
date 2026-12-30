# \<filepath>

ヘッダーとフッターに、ブックのあるフォルダーの場所を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><filepath/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```

`C:\folder1\` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&Z` と同じです。
- ファイル名は付きません。後ろに [`<filename/>`](/tags/filename) を書きます。
- フォルダーの場所には、パソコンのユーザー名が入ることがあります。人に渡すブックでは気を付けます。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <!-- C:\folder1\book1.xlsx のように出す -->
        <left><filepath/><filename/></left>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
