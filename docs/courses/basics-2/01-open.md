---
outline: 2
---

# 1. できあがりを見る

基礎①で作った献立を、これから育てていきます。次の表が、完成イメージです。基礎①の献立に、次の3つが増えています。

- タイトルの下の、日にちと人数
- 「菜の花のおひたし」と「だし巻き卵」の2品
- 献立の表の下の、料理を作る順番の表

```sheet 1
今日の献立
4月5日 3人分
| 絵 | 料理 | 時間 |
| <img src="@examples/basics-2/images/gohan.png" width="130" alt="ごはんの絵"> | ごはん | 60&#8288;分 |
| <img src="@examples/basics-2/images/misoshiru.png" width="130" alt="豆腐の味噌汁の絵"> | 豆腐の味噌汁 | 15&#8288;分 |
| <img src="@examples/basics-2/images/yakizake.png" width="130" alt="焼き鮭の絵"> | 焼き鮭 | 20&#8288;分 |
| <img src="@examples/basics-2/images/nanohana.png" width="130" alt="菜の花のおひたしの絵"> | 菜の花のおひたし | 10&#8288;分 |
| <img src="@examples/basics-2/images/dashimaki.png" width="130" alt="だし巻き卵の絵"> | だし巻き卵 | 15&#8288;分 |
| | 合計 | 120&#8288;分 |
-
| 料理を作る順番 |
| ごはんを炊く |
| 味噌汁を作る |
| 鮭を焼く |
| 菜の花をゆでる |
| 卵を焼く |
```

できるのは、基礎①と同じ、1枚の献立です。大きく変わるのは、XML の書き方です。基礎①では、料理を1品足すたびに、行を書き写して、合計の式も直しました。基礎②を終えると、**料理を1行書くだけ**で、表の行も合計も増えます。

## 始める前に {#before}

基礎②は、[基礎①](/courses/basics-1/01-open)の続きです。次の章に、基礎①で完成したコードと、使っているタグの表をのせてあります。

## 完成したブックを作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`basics-2` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`basics-2` フォルダーの `今日の献立.xml` を選びます。

同じフォルダーに `今日の献立.xlsx` ができて、開きます。

## 遊んでみる {#play}

`今日の献立.xml` をメモ帳で開くと、上のほうに料理が並んでいます。だし巻き卵の次に、1行足してみましょう。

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

保存してブックを作り直すと、表に卵焼きの行が増えて、合計が 130分になります。`<tr>` も式も、直していません。どうしてこうなるのかを、次の章から1つずつ見ていきます。

## この先の章 {#chapters}

- [2. 基礎①の献立を用意する](/courses/basics-2/02-base)
- [3. 同じ文字に名前を付けて使う](/courses/basics-2/03-const)
- [4. 料理を作る順番を並べる](/courses/basics-2/04-array)
- [5. 料理を作る順番をくり返しで書く](/courses/basics-2/05-each)
- [6. 日にちと人数を書く](/courses/basics-2/06-object)
- [7. 料理を並べる](/courses/basics-2/07-dishes)
- [8. 料理の表をくり返しで書く](/courses/basics-2/08-rows)
- [9. 合計の式を、料理が増えても使える形にする](/courses/basics-2/09-total)
- [10. 料理を増やす](/courses/basics-2/10-add)

次は、[基礎①の献立を用意します](/courses/basics-2/02-base)。
