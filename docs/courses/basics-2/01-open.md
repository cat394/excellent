---
outline: 2
---

# 1. できあがりを見る

基礎①で作った献立を、これから育てていきます。料理が2品増えて、日にちと、作る順番も入ります。

| 絵 | 料理 | 時間 |
|---|---|---|
| <img src="@examples/basics-2/images/gohan.png" width="130" alt="ごはんの絵"> | ごはん | 60&#8288;分 |
| <img src="@examples/basics-2/images/misoshiru.png" width="130" alt="豆腐の味噌汁の絵"> | 豆腐の味噌汁 | 15&#8288;分 |
| <img src="@examples/basics-2/images/yakizake.png" width="130" alt="焼き鮭の絵"> | 焼き鮭 | 20&#8288;分 |
| <img src="@examples/basics-2/images/nanohana.png" width="130" alt="菜の花のおひたしの絵"> | 菜の花のおひたし | 10&#8288;分 |
| <img src="@examples/basics-2/images/dashimaki.png" width="130" alt="だし巻き卵の絵"> | だし巻き卵 | 15&#8288;分 |
| | 合計 | 120&#8288;分 |

| 作る順番 |
|---|
| ごはんを炊く |
| 味噌汁を作る |
| 鮭を焼く |
| 菜の花をゆでる |
| 卵を焼く |

できるのは、基礎①と同じ、1枚の献立です。大きく変わるのは、XML の書き方です。基礎①では、料理を1品足すたびに、行を書き写して、合計の式も直しました。基礎②を終えると、**料理を1行書くだけ**で、表の行も合計も増えます。

## 始める前に {#before}

基礎②は、[基礎①](/courses/basics-1/01-open)の続きです。前に読んでから時間が経っていても、次の章で、使うタグを思い出せます。

始めのコードも、次の章に全部のせてあります。基礎①で作ったファイルが残っていなくても、大丈夫です。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`basics-2` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`basics-2` フォルダーの `今日の献立.xml` を選びます。

同じフォルダーに `今日の献立.xlsx` ができて、開きます。

## 触ってみる {#play}

`今日の献立.xml` をメモ帳で開くと、上のほうに料理が並んでいます。だし巻き卵の次に、1行足してみてください。

```xml
{{const dishes = [
  {picture: 'images/gohan.png', name: 'ごはん', minutes: 60},
  {picture: 'images/misoshiru.png', name: '豆腐の味噌汁', minutes: 15},
  {picture: 'images/yakizake.png', name: '焼き鮭', minutes: 20},
  {picture: 'images/nanohana.png', name: '菜の花のおひたし', minutes: 10},
  {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15} // [!code --]
  {picture: 'images/dashimaki.png', name: 'だし巻き卵', minutes: 15}, // [!code ++]
  {picture: 'images/dashimaki.png', name: '卵焼き', minutes: 10} // [!code ++]
]}}
```

だし巻き卵の行の終わりには、`,` を付けます。絵は、だし巻き卵のものを借りました。

保存して作り直すと、表に卵焼きの行が増えて、合計が 130分になります。`<tr>` も式も、直していません。どうしてこうなるのかを、次の章から1つずつ見ていきます。

## この先の章 {#chapters}

| 章 | 使えるようになるもの |
|---|---|
| [2. 基礎①の献立を用意する](/courses/basics-2/02-base) | （準備と、タグの復習） |
| [3. 共有する文字に名前を付ける](/courses/basics-2/03-const) | 変数 |
| [4. 作る順番を並べる](/courses/basics-2/04-array) | 配列 |
| [5. 作る順番をくり返しで書く](/courses/basics-2/05-each) | くり返し |
| [6. 日にちと人数をまとめる](/courses/basics-2/06-object) | オブジェクト |
| [7. 料理を並べる](/courses/basics-2/07-dishes) | オブジェクトの配列 |
| [8. 料理の表をくり返しで書く](/courses/basics-2/08-rows) | （くり返しの復習） |
| [9. 料理が増えても直さない合計にする](/courses/basics-2/09-total) | 自分から見た場所で書く式 |
| [10. 料理を増やす](/courses/basics-2/10-add) | （まとめ） |

次は、[基礎①の献立を用意します](/courses/basics-2/02-base)。
