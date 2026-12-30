# \<printdate>

ヘッダーとフッターに、印刷した日付を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><printdate/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```

`2027/1/31` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&D` と同じです。
- ブックを作った日ではなく、印刷するときの日付です。
- 表示の形は変えられません。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <right>date: <printdate/></right>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
