# \<printtime>

ヘッダーとフッターに、印刷した時刻を出します。[`<left>`](/tags/left)、[`<center>`](/tags/center)、[`<right>`](/tags/right) の中に書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <center><printtime/></center>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```

`9:30` のように出ます。

## 属性

ありません。

## メモ

- Excel のヘッダーの記号 `&T` と同じです。
- ブックを作った時刻ではなく、印刷するときの時刻です。
- 表示の形は変えられません。

## 例

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <!-- 2027/1/31 9:30 のように出す -->
        <right><printdate/>&#160;<printtime/></right>
      </footer>
    </print>
  </head>
  <cell address="A1">cell1</cell>
</sheet>
```
