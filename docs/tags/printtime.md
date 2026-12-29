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
  …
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

`2027/1/31 9:30` のように、日付と並べます。間のスペースは、`&#160;` と書きます。

```xml
<sheet name="sheet1">
  <head>
    <print>
      <footer>
        <right><printdate/>&#160;<printtime/></right>
      </footer>
    </print>
  </head>
  …
</sheet>
```
