# はじめてのブック

コードをコピーして貼り付けながら、小さな見積書を作ります。先に[使い方](/guide/getting-started)の手順1〜4をすませて、`excellent.xlsm` を使えるようにしておきます。

| すること | 分かること |
|---|---|
| [1. XMLからブックを作る](#step1) | 表とセルの書き方、ボタンの使い方 |
| [2. 書き換えて、作り直す](#step2) | 色や文字の変え方 |
| [3. 値をYAMLに分ける](#step3) | 同じ形のブックを、中身だけ変えて作る方法 |

## 1. XMLからブックを作る {#step1}

XML は、`<cell>` のようなタグで内容を書くテキストファイルです。Excel のどこに、何を、どんな見た目で置くかを書きます。

1. デスクトップなどに、`練習` という名前のフォルダーを作ります。
2. メモ帳を開き、次のコードを全部コピーして貼り付けます。

   ```xml
   <!-- はじめて.xml -->
   <book>
     <sheet name="見積書">
       <cell address="A1" class="font-bold text-16">御見積書</cell>
       <table address="A3" class="border">
         <tr class="font-bold bg-[#DDEBF7]"><th>品名</th><th>金額</th></tr>
         <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
         <tr><td>部品B</td><td type="number" format="#,##0">800</td></tr>
       </table>
     </sheet>
   </book>
   ```

3. 「名前を付けて保存」で、次のように選び、`練習` フォルダーに保存します。

   | 欄 | 選ぶもの |
   |---|---|
   | ファイル名 | `はじめて.xml` |
   | ファイルの種類 | すべてのファイル |
   | 文字コード（エンコード） | UTF-8 |

4. `excellent.xlsm` の「ブックを作る」ボタンを押し、`はじめて.xml` を選びます。

「ブックを作成しました。」と出て、`練習` フォルダーに `はじめて.xlsx` ができます。「見積書」シートが次のようになっていれば成功です。

| | A | B |
|---|---|---|
| **1** | **御見積書** | |
| **2** | | |
| **3** | **品名** | **金額** |
| **4** | 部品A | 1,200 |
| **5** | 部品B | 800 |

うまくいかないときは、[困ったとき](/guide/troubleshooting)を見てください。

コードの意味は、次のとおりです。

| 書いたもの | 意味 |
|---|---|
| `<sheet name="見積書">` | 「見積書」という名前のシート |
| `<cell address="A1">` | A1 のセル |
| `<table address="A3">` | A3 を左上にして置く表。`<tr>` が1行、`<th>`（見出し）と `<td>` が1つのセル |
| `type="number"` | 数値として入れる（数字でない値は、ログで知らせる） |
| `format="#,##0"` | 3桁ごとにカンマを付けて表示する |
| `class="…"` | 見た目。`font-bold` は太字、`text-16` は16ポイント、`border` は格子の罫線、`bg-[#DDEBF7]` は背景色 |

`<!-- … -->` は、メモを書くためのコメントです。ブックには出ません。

## 2. 書き換えて、作り直す {#step2}

`はじめて.xml` の部品Bの行の下に、次の1行を足して保存します。

```xml
<tr class="text-[#C00000]"><td>部品C</td><td type="number" format="#,##0">500</td></tr>
```

`はじめて.xlsx` を開いていれば閉じます。もう一度「ブックを作る」を押して `はじめて.xml` を選び、「上書きしますか？」に「はい」と答えます。表の一番下に、赤い文字の「部品C」が増えます。

ブックを変えたいときは、このように XML を直して作り直します。

## 3. 値をYAMLに分ける {#step3}

会社ごとに見積書を作るとき、XML を会社の数だけ書くのは大変です。変わる値（会社名や品物）だけを、YAML という別のファイルに書きます。YAML は、`キー: 値` を1行ずつ並べるテキストファイルです。

`練習` フォルダーに、次の2つのファイルを作ります。保存のしかたは、`はじめて.xml` と同じです。

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <cell address="A1" class="font-bold text-16">{{ customer }} 御中</cell>
    <table address="A3" class="border">
      <tr class="font-bold bg-[#DDEBF7]"><th>品名</th><th>金額</th></tr>
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td type="number" format="#,##0">{{ item.price }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```yaml
# 見積書_A社.yaml
template: 見積書.xml
customer: 株式会社A
items:
  - name: 部品A
    price: 1200
  - name: 部品B
    price: 800
```

「ブックを作る」を押し、**YAML のほう**（`見積書_A社.yaml`）を選びます。`見積書_A社.xlsx` ができ、A1 が「株式会社A 御中」になります。

- `template` に書いた XML に、YAML の値が入ります。このように値を入れて使う XML を、テンプレートと呼びます。
- `{{ customer }}` の所に、`customer` の値が入ります。
- `{{#each items as item}}` から `{{/each}}` までが、`items` に書いた品物の数だけ繰り返されます。

次に、B社の見積書を作ります。XML は変えずに、YAML をもう1つ作って選ぶだけです。

```yaml
# 見積書_B社.yaml
template: 見積書.xml
customer: 株式会社B
items:
  - name: 部品A
    price: 1200
  - name: 部品D
    price: 3000
  - name: 部品E
    price: 450
```

`見積書_B社.xlsx` ができ、表は品物の数に合わせて3行になります。

## 次に読むページ

| したいこと | ページ |
|---|---|
| セルの結合、列の幅、画像 | [セルと表](/xml/cells) |
| 色、罫線、文字の大きさ | [クラス](/xml/class) |
| 繰り返し、条件、計算、日付のリスト | [テンプレートとYAML](/template/) |
| 仕上がった帳票を見る | [すぐに試せる例](/guide/getting-started#examples) |
