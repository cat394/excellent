---
outline: 2
---

# 1. カフェを開く

**初心者編 ●○○○** ・ 中級者編 ○○○ ・ 上級者編 ○○○

**あなたは、カフェのオーナーとして、店を経営していくことになりました！**

まずは、お客さんに見せるメニューから始めましょう。

| 写真 | 商品 | ひとこと | 値段 |
|---|---|---|---|
| <img src="../../examples/cafe/images/latte.jpg" width="180" alt="カフェラテの写真"> | カフェラテ | ミルクの泡に、葉っぱの模様を描いて | 450円 |
| <img src="../../examples/cafe/images/cocoa.jpg" width="180" alt="ホットココアの写真"> | ホットココア | ふわふわのクリームをたっぷりのせて | 480円 |
| <img src="../../examples/cafe/images/pancake.jpg" width="180" alt="いちごのパンケーキの写真"> | **★ いちごのパンケーキ** | **焼きたてに、いちごとシロップをかけて** | **620円** |
| <img src="../../examples/cafe/images/muffin.jpg" width="180" alt="たまごマフィンの写真"> | たまごマフィン | 卵とハムをはさんだ、朝の人気もの | 550円 |

このメニューも、売上表も、バイトのシフト表も、excellent で作ります。最初は完成品で遊び、そのあと、同じ物を自分の手で作れるようになります。

## 3つの編で、少しずつ進む {#levels}

| | 章 | できるようになること |
|---|---|---|
| **初心者編** | 1. カフェを開く（このページ）<br>[2. メニューを書く](/guide/02-cafe-menu)<br>[3. 写真と色を付ける](/guide/03-cafe-menu-photo)<br>[4. メニューを楽に直す](/guide/04-cafe-menu-yaml) | 写真と色の付いた表を作り、値だけを差し替える |
| **中級者編** | [5. 売上を計算する](/guide/05-cafe-sales)<br>[6. シフトを組む](/guide/06-cafe-shift)<br>[7. 利益を見る](/guide/07-cafe-profit) | 計算し、色で知らせ、印刷できるブックを作る |
| **上級者編** | [8. 買い出しに行く](/guide/08-cafe-shopping)<br>[9. 店を着せ替える](/guide/09-cafe-theme)<br>[10. 2号店を開く](/guide/10-cafe-component) | 自分の仕事に合わせて組み立て、長く楽に直せるブックを作る |

2章からは、まず知っているやり方で作ってみて、困った所を新しい書き方で解決していきます。初心者編は、1つずつゆっくり進みます。編が終わるたびに、そのまま使えるブックができあがるので、好きな所で止めても大丈夫です。

先に[使い方](/guide/getting-started)の手順1〜4をすませて、`excellent.xlsm` を使えるようにしておきます。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`cafe` フォルダーをデスクトップなどにコピーします。

   | ファイル | 中身 |
   |---|---|
   | `ねこのひるねカフェ.yaml` | 店名、商品、バイトなど、変えたい値 |
   | `カフェ.xml` と `components` フォルダー | 表の形、色、計算など、ブックの作り方 |
   | `images` フォルダー | メニューの写真 |

2. `excellent.xlsm` の「ブックを作る」を押し、`ねこのひるねカフェ.yaml` を選びます。

同じフォルダーに `ねこのひるねカフェ.xlsx` ができて、開きます。「メニュー」「売上」「シフト」「利益」「買い出し」の5枚のシートがあります。

うまくいかないときは、[困ったとき](/guide/troubleshooting)を見てください。

## オーナーになってみる {#play}

「シフト」シートを開くと、もう何日かは予定が入っています。灰色の水曜は、定休日です。

いちばん下の「人数」に、赤い所が1つあります。**2/4(木) に、店に誰もいません。** シフトを足しましょう。

1. 「ひなた」の 2/4 のセルを選びます。
2. 右に出る ▼ から `4` を選びます。4時間働く、という意味です。
3. 赤が消えて、ひなたの給料が 8,800円から 13,200円に増えます。
4. 「利益」シートを見ると、利益が 41,200円から 36,800円に減っています。

**色の付いたセルも、空のセルも、自由に変えてかまいません。** 休みに戻すときは、Delete キーで消します。

## 店の色を変える {#theme}

`ねこのひるねカフェ.yaml` を右クリックして、「プログラムから開く」でメモ帳を選びます。中身は、`名前: 値` を並べた YAML という形です。`#` から後ろは、メモです。

`theme:` から始まる6行を、次のどれかに貼り替えて、上書き保存します。

**抹茶カフェ**

```yaml
theme:
  main: "#4B7F52"
  light: "#F1F7EC"
  line: "#B9D1B4"
  total: "#D8E8CF"
  accent: "#FFF0B8"
```

**いちごのカフェ**

```yaml
theme:
  main: "#B5495B"
  light: "#FDF1F3"
  line: "#E8BFC6"
  total: "#F7DADF"
  accent: "#FFF3B0"
```

**海辺のカフェ**

```yaml
theme:
  main: "#2F6690"
  light: "#EEF5FA"
  line: "#B0CCDF"
  total: "#D3E5F0"
  accent: "#FFE3C2"
```

Excel に戻って、**Ctrl+Shift+R** を押します。さっき選んだ YAML で、ブックを新しくする操作です。ブックは開いたままでかまいません。**5枚のシートの色が、全部まとめて変わります。**

さっき足したシフトは、元に戻ります。ブックは、YAML に書いたとおりに作り直されるからです。

色は、`"#4B7F52"` のように `#` と6文字で書きます。`"` は消さずに残してください。

## 自分の店に変える {#edit}

写真も、商品も、好きなように変えられます。写真を差し替えるだけで、もう自分の店です。

| 変えたいこと | すること |
|---|---|
| 店名 | `shop` の `:` の後ろを書き換える |
| 写真 | 自分の写真を `images` フォルダーに入れ、`photo` にその名前を書く（例: `images/mylatte.jpg`）。横長の写真がきれいに収まります |
| 商品 | `menu` の下を書き換える。`price`、`cost`、`sold` は、数字だけを書きます |
| おすすめ | `recommend: true` の行を、おすすめにしたい商品の下に移す |
| 定休日 | `closed` を書き換える。日曜が 1、月曜が 2、…、土曜が 7 です |
| バイト | `staff` の下に、`name` と `wage` の2行を足すと、1人増えます |
| 最初に入れておくシフト | `shifts` の下に、`date`（日）と `hours`（時間）の2行を足す |

行の始めのスペースの数は、上の行とそろえます。`:` の後ろには、半角スペースが1つ要ります。タブは使えません。

::: details ねこのひるねカフェ.yaml の全体
```yaml
# ねこのひるねカフェ.yaml
template: カフェ.xml
shop: ねこのひるねカフェ

# 店の色
theme:
  main: "#6F4E37"     # 題名と見出し
  light: "#FBF3E4"    # 1行おきの背景
  line: "#D7BFA6"     # 表の線
  total: "#EAD7BF"    # 合計の行
  accent: "#FAD4D8"   # 目立たせる所

# 商品。note はひとこと、price は値段、cost は1つ分の材料費、sold は1週間に売れた数
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
    cost: 120
    sold: 80
  - name: ホットココア
    note: ふわふわのクリームをたっぷりのせて
    photo: images/cocoa.jpg
    price: 480
    cost: 140
    sold: 45
  - name: いちごのパンケーキ
    note: 焼きたてに、いちごとシロップをかけて
    photo: images/pancake.jpg
    price: 620
    cost: 220
    sold: 50
    recommend: true
  - name: たまごマフィン
    note: 卵とハムをはさんだ、朝の人気もの
    photo: images/muffin.jpg
    price: 550
    cost: 200
    sold: 40

# シフトを組む期間と、定休日の曜日（日曜が1、月曜が2、…、水曜が4、土曜が7）
start: 2027-02-01
end: 2027-02-07
closed: 4

# バイト。wage は時給、shifts は働く日と時間
staff:
  - name: ひなた
    wage: 1100
    shifts:
      - date: 2027-02-01
        hours: 4
      - date: 2027-02-05
        hours: 4
  - name: みなと
    wage: 1150
    shifts:
      - date: 2027-02-02
        hours: 6
      - date: 2027-02-06
        hours: 8
  - name: あおい
    wage: 1200
    shifts:
      - date: 2027-02-07
        hours: 8

# 買い出しに行く物と、買う店
supplies:
  - name: コーヒー豆
    store: 豆の店
    amount: 2袋
  - name: 牛乳
    store: スーパー
    amount: 6本
  - name: いちご
    store: 八百屋
    amount: 4パック
  - name: 卵
    store: スーパー
    amount: 3パック
  - name: レタス
    store: 八百屋
    amount: 3個
```
:::

遊び終わったら、このブックを自分で作ってみましょう。最初は、[セルに店名を入れる所](/guide/02-cafe-menu)から始めます。

写真は、[StockSnap](https://stocksnap.io) の CC0（自由に使える）のものです。撮影: phatonlaphat thongsriphong、Travel Photographer、Herson Rodriguez、Kristin Hardwick
