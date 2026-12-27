---
outline: 2
---

# 3. メニューを楽に直す

**初心者編 ●●●** ・ 中級者編 ○○○ ・ 上級者編 ○○○

メニューは、商品が増えたり、値段が変わったり、おすすめが入れ替わったりします。何度直しても困らない形にして、1章で見たメニューを完成させます。

| 写真 | 商品 | ひとこと | 値段 |
|---|---|---|---|
| <img src="../../examples/cafe/images/latte.jpg" width="180" alt="カフェラテの写真"> | カフェラテ | ミルクの泡に、葉っぱの模様を描いて | 450円 |
| <img src="../../examples/cafe/images/cocoa.jpg" width="180" alt="ホットココアの写真"> | ホットココア | ふわふわのクリームをたっぷりのせて | 480円 |
| <img src="../../examples/cafe/images/pancake.jpg" width="180" alt="いちごのパンケーキの写真"> | **★ いちごのパンケーキ** | **焼きたてに、いちごとシロップをかけて** | **620円** |
| <img src="../../examples/cafe/images/muffin.jpg" width="180" alt="たまごマフィンの写真"> | たまごマフィン | 卵とハムをはさんだ、朝の人気もの | 550円 |

## 段階1: 商品を4つに増やす {#step1}

### まず、知っているやり方で

2章の `カフェ.xml` で、ホットココアの `<tr>` をコピーして、2行足します。

```xml
      <tr><td><img src="images/pancake.jpg" height="3.3"/></td><td>いちごのパンケーキ</td><td type="number" format='#,##0"円"'>620</td></tr>
      <tr><td><img src="images/muffin.jpg" height="3.3"/></td><td>たまごマフィン</td><td type="number" format='#,##0"円"'>550</td></tr>
```

### 困ったこと

- 写真を少し小さくしたいだけなのに、`height="3.3"` を4か所直します。
- 値段を変えるだけなのに、長いタグの中から `450` を探します。タグを1文字消してしまうと、ブックが作れません。

**「変わる値」と「変わらない形」が、混ざっているからです。**

### 解決: 値は YAML に、形は XML に分ける

1章で使った `ねこのひるねカフェ.yaml` を、`練習` フォルダーにコピーします（自分の店に書き換えたものでかまいません）。商品は、このように書いてあります。

```yaml
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450
```

`カフェ.xml` は、次のように変えます。「ひとこと」の列も足しました。

```xml {7-8,10,12-22}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr>
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

ここからは、`カフェ.xml` ではなく、**YAML のほう**を選んで作ります。4つの商品が、写真も一緒に並びます。

- `{{ item.name }}` のような `{{ }}` の所に、YAML の値が入ります。
- `{{#each menu as item}}` から `{{/each}}` までを、`menu` に書いた商品の数だけくり返します。1つ分の商品を、`item` と呼んでいます。
- 使う XML は、YAML の `template: カフェ.xml` で決まります。

`height` を直すのは1か所だけになり、値段は YAML で変えられます。

## 段階2: おすすめを目立たせる {#step2}

### まず、知っているやり方で

YAML で、パンケーキの名前に ★ を付けてみます。

```yaml
  - name: ★ いちごのパンケーキ
```

### 困ったこと

★ は出ましたが、行の色は変えられません。しかも、★ は商品の名前の一部になりました。後で作る売上表にも、★ 付きで出てしまいます。

### 解決: おすすめかどうかを YAML に書き、見せ方は XML で決める

YAML の名前は、★ のない元の形に戻します。パンケーキには、もともと `recommend: true` と書いてあります。これを使って、`カフェ.xml` の2行を変えます。

```xml {16,18}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[#6F4E37]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[#D7BFA6]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[#6F4E37]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- `{{#if item.recommend}}★ {{/if}}` は、`recommend: true` の商品だけに ★ を付けます。
- `{{ item.recommend ? '…' : '' }}` は、おすすめなら `?` の後ろのクラスを付け、そうでなければ何も付けません。

おすすめを替えたいときは、`recommend: true` の行を、別の商品の下に移すだけです。

## 段階3: 店の色を変えられるようにする {#step3}

### まず、知っているやり方で

抹茶色の店にしたくなったら、`カフェ.xml` の `#6F4E37` を探して、`#4B7F52` に書き換えます。

### 困ったこと

題名と見出しの2か所にあります。これから売上やシフトのシートを足すと、もっと増えます。1か所でも忘れると、そこだけコーヒー色のままです。

### 解決: 色も YAML から入れる

YAML の `theme` に、色が書いてあります。`{{ theme.main }}` は、`theme` の中の `main` の値です。クラスの中でも使えます。

```xml {10-12}
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td type="number" format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

YAML の `theme` を、1章の[抹茶やいちごの色](/guide/first-book#theme)に貼り替えて、作り直してみてください。

## 初心者編はここまで {#done}

**1章で見たメニューが、自分の手で作れました。** できるようになったことを、振り返ってみます。

| 困ったこと | 解決した書き方 |
|---|---|
| 行を足すと、番地を全部書き直す | `<table>` |
| 作り直すと、写真が消える | `<img>` |
| 同じ見た目を何度も書く | `<tr>` や `<table>` に付ける `class` |
| 値を直すのに、長いタグを触る | YAML と `{{ }}`、`{{#each}}` |
| 一部の商品だけ見た目を変えたい | `{{#if}}`、`? :` |

表を作るだけなら、もうこれで十分です。中級者編では、計算したり、色で知らせたりする「動くブック」を作ります。まずは、[売上の計算](/guide/cafe-sales)からです。
