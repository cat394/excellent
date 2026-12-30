---
outline: 2
---

# 1. できあがりを見る

上級では、一週間の献立帖を作ります。料理の一覧、一週間の予定、1品ずつの作り方が、1冊にまとまったブックです。

| 絵 | 料理 | 時間 |
|---|---|---|
| <img src="../../../examples/advanced/images/gohan.png" width="130" alt="ごはんの絵"> | ごはん | 60&#8288;分 |
| <img src="../../../examples/advanced/images/misoshiru.png" width="130" alt="豆腐の味噌汁の絵"> | 豆腐の味噌汁 | 15&#8288;分 |
| <img src="../../../examples/advanced/images/yakizake.png" width="130" alt="焼き鮭の絵"> | 焼き鮭 | 20&#8288;分 |
| <img src="../../../examples/advanced/images/nanohana.png" width="130" alt="菜の花のおひたしの絵"> | 菜の花のおひたし | 10&#8288;分 |
| <img src="../../../examples/advanced/images/dashimaki.png" width="130" alt="だし巻き卵の絵"> | だし巻き卵 | 15&#8288;分 |

シートは、全部で7枚あります。

| シート | 中身 |
|---|---|
| 料理 | 上の一覧 |
| 予定 | 一週間の日付と、その日のおかず |
| ごはん、豆腐の味噌汁、焼き鮭、菜の花のおひたし、だし巻き卵 | 1品ずつの作り方 |

料理の名前や作り方などの値は、**YAML** という別のファイルに書きます。題名や表の形は、どのシートも同じなので、**コンポーネント**という別のファイルに分けて、使い回します。上級では、この2つの分け方を覚えます。

## 始める前に {#before}

上級は、[初級](/courses/beginner/01-open)のタグと、[中級](/courses/intermediate/01-open)の `{{const}}`、`{{#each}}`、`{{#if}}` を、説明なしで使います。まだのときは、先に読んでください。

前のコースで作ったファイルは使いません。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`advanced` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`春の献立.yaml` を選びます。

同じフォルダーに `春の献立.xlsx` ができて、開きます。シートを順番に見てみてください。

## 触ってみる {#play}

「ブックを作る」で選んだ `春の献立.yaml` が、値を書いた YAML です。書き方は、3章で説明します。メモ帳で開くと、`plan:` の下に、日付とおかずが並んでいます。`2027-04-08` は書いていないので、「予定」シートの 4/8(木) は空いています。

4/7 と 4/9 の間に、次の2行を足して、作り直してみてください。

```yaml
  - date: 2027-04-07
    dish: だし巻き卵
  - date: 2027-04-08 # [!code ++]
    dish: 焼き鮭 # [!code ++]
  - date: 2027-04-09
    dish: 菜の花のおひたし
```

4/8(木) に、焼き鮭が入ります。

## この先の章 {#chapters}

| 章 | 使えるようになるもの |
|---|---|
| [2. もとになるブックを用意する](/courses/advanced/02-base) | （準備） |
| [3. 値を YAML に分ける](/courses/advanced/03-yaml) | YAML |
| [4. 色と見た目に名前を付ける](/courses/advanced/04-style) | `<var>` と `<class>` |
| [5. 一週間の日付を並べる](/courses/advanced/05-dates) | 関数 |
| [6. 日ごとのおかずを入れる](/courses/advanced/06-plan) | くり返しの中のくり返し |
| [7. 題名をコンポーネントにする](/courses/advanced/07-title) | `<component>` と `<import>` |
| [8. シートの形をコンポーネントにする](/courses/advanced/08-sheet) | `<slot />` |
| [9. 1品ずつの作り方を作る](/courses/advanced/09-recipe) | シートのくり返し |
| [10. 渡す値を決めておく](/courses/advanced/10-param) | `<param>` |

次は、[もとになるブックを用意します](/courses/advanced/02-base)。
