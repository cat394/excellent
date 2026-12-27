---
outline: 2
---

# 12. 2号店を開く

店の人気が出て、海の近くに2号店「うみねこカフェ」を開くことになりました。2号店にも、メニュー、売上、シフト、利益のブックが要ります。

形は1号店と同じなので、`カフェ.xml` をそのまま使います。新しく作るのは、2号店の値を書いた YAML だけです。

## 2号店の YAML を作る {#step1}

`練習` フォルダーの `ねこのひるねカフェ.yaml` をコピーして、`うみねこカフェ.yaml` という名前にします。

```text
練習
├─ ねこのひるねカフェ.yaml   ← 1号店の値
├─ うみねこカフェ.yaml       ← 2号店の値
├─ カフェ.xml                ← 2つの店で使う
└─ images
```

`うみねこカフェ.yaml` をメモ帳で開いて、店名を変えます。

```yaml
# ねこのひるねカフェ.yaml # [!code --]
# うみねこカフェ.yaml # [!code ++]
template: カフェ.xml
shop: ねこのひるねカフェ # [!code --]
shop: うみねこカフェ # [!code ++]
theme:
```

`template` は `カフェ.xml` のままです。どちらの YAML も、同じ XML に値を入れます。

「ブックを作る」で `うみねこカフェ.yaml` を選んでください。`うみねこカフェ.xlsx` ができて、題名が「うみねこカフェ　メニュー」になります。ブックの名前は、選んだ YAML の名前と同じになるので、1号店のブックはそのまま残ります。

## 店の色を変える {#theme}

2号店は、海に合わせて青い店にします。`theme` の色を変えます。

```yaml
shop: うみねこカフェ
theme:
  main: "#6F4E37" # [!code --]
  light: "#FBF3E4" # [!code --]
  line: "#D7BFA6" # [!code --]
  total: "#EAD7BF" # [!code --]
  accent: "#FAD4D8" # [!code --]
  main: "#2F6690" # [!code ++]
  light: "#EEF5FA" # [!code ++]
  line: "#B0CCDF" # [!code ++]
  total: "#D3E5F0" # [!code ++]
  accent: "#FFE3C2" # [!code ++]
menu:
```

もう一度作ると、題名も、見出しも、シートのタブも青くなります。

ほかの色も用意しました。`theme:` から始まる6行を貼り替えると、試せます。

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

## 商品とバイトを変える {#step3}

2号店では、カフェラテの値段と、売れた数が違います。

```yaml
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 450 # [!code --]
    price: 480 # [!code ++]
    cost: 120
    sold: 80 # [!code --]
    sold: 60 # [!code ++]
  - name: ホットココア
```

ホットココアは出さないので、消します。

```yaml
menu:
  - name: カフェラテ
    # …
    sold: 60
  - name: ホットココア # [!code --]
    note: ふわふわのクリームをたっぷりのせて # [!code --]
    photo: images/cocoa.jpg # [!code --]
    price: 480 # [!code --]
    cost: 140 # [!code --]
    sold: 45 # [!code --]
  - name: いちごのパンケーキ
```

定休日は、水曜ではなく火曜です。日曜が `1`、月曜が `2` なので、火曜は `3` です。

```yaml
    sold: 40
closed: 4 # [!code --]
closed: 3 # [!code ++]
days:
```

バイトは2人います。`staff:` の下を、全部入れ替えます。

```yaml
  - 2027-02-07
staff:
  - name: ひなた # [!code --]
    wage: 1100 # [!code --]
    hours: # [!code --]
      - 4 # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 4 # [!code --]
      - "" # [!code --]
      - "" # [!code --]
  - name: みなと # [!code --]
    wage: 1150 # [!code --]
    hours: # [!code --]
      - "" # [!code --]
      - 6 # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 8 # [!code --]
      - "" # [!code --]
  - name: あおい # [!code --]
    wage: 1200 # [!code --]
    hours: # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - "" # [!code --]
      - 8 # [!code --]
  - name: なぎさ # [!code ++]
    wage: 1100 # [!code ++]
    hours: # [!code ++]
      - 8 # [!code ++]
      - "" # [!code ++]
      - 6 # [!code ++]
      - "" # [!code ++]
      - 6 # [!code ++]
      - "" # [!code ++]
      - 4 # [!code ++]
  - name: かもめ # [!code ++]
    wage: 1150 # [!code ++]
    hours: # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - "" # [!code ++]
      - 6 # [!code ++]
      - "" # [!code ++]
      - 8 # [!code ++]
      - 4 # [!code ++]
```

作ってみると、1号店のブックとは、行の数も変わっています。

| | 1号店 | 2号店 |
|---|---|---|
| 商品の行 | 4行 | 3行 |
| バイトの行 | 3行 | 2行 |
| 灰色になる日 | 2/3(水) | 2/2(火) |

商品とバイトの行は、`{{#each}}` で、YAML に書いた数だけくり返しているからです。XML は、1文字も変えていません。

## 2つの店を一度に直す {#step4}

形を直したいときは、`カフェ.xml` を直します。題名の文字を大きくしてみましょう。

```xml
<head>
  <!-- … -->
  <var name="--total" value="{{ theme.total }}" />
  <var name="--accent" value="{{ theme.accent }}" />
  <class name="t-title" value="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" /> // [!code --]
  <class name="t-title" value="font-bold text-20 text-center align-middle h-45 text-[#FFFFFF] bg-[--main]" /> // [!code ++]
  <class name="t-table" value="align-middle border border-[--line]" />
```

「ブックを作る」では、ファイルをいくつも選べます。Ctrl キーを押しながら `ねこのひるねカフェ.yaml` と `うみねこカフェ.yaml` をクリックして、「開く」を押してください。

2つのブックがまとめてできて、どちらも題名が大きくなっています。XML を1か所直しただけで、両方の店に反映されました。確かめたら、`text-16` に戻しておきます。

3号店を開くときも、YAML を1つ足すだけです。

この後の章では、また1号店のブックに書き足していきます。YAML の書き方も少し変えるので、2号店の YAML は、[最後の章](/guide/18-cafe-param#second)でまとめて合わせます。

次は、[シフト表の日付を自動で並べます](/guide/13-cafe-dates)。

## ここまでのコード {#full}

`カフェ.xml` と `ねこのひるねカフェ.yaml` は、[11章](/guide/11-cafe-yaml#full)と同じです。

::: details うみねこカフェ.yaml の全体（12章まで）
```yaml
# うみねこカフェ.yaml
template: カフェ.xml
shop: うみねこカフェ
theme:
  main: "#2F6690"
  light: "#EEF5FA"
  line: "#B0CCDF"
  total: "#D3E5F0"
  accent: "#FFE3C2"
menu:
  - name: カフェラテ
    note: ミルクの泡に、葉っぱの模様を描いて
    photo: images/latte.jpg
    price: 480
    cost: 120
    sold: 60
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
closed: 3
days:
  - 2027-02-01
  - 2027-02-02
  - 2027-02-03
  - 2027-02-04
  - 2027-02-05
  - 2027-02-06
  - 2027-02-07
staff:
  - name: なぎさ
    wage: 1100
    hours:
      - 8
      - ""
      - 6
      - ""
      - 6
      - ""
      - 4
  - name: かもめ
    wage: 1150
    hours:
      - ""
      - ""
      - ""
      - 6
      - ""
      - 8
      - 4
```
:::
