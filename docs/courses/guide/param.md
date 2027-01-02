---
outline: 2
---

# 受け取る値を決める

YAML から受け取る値の名前と種類を、XML の先頭に書きます。YAML を書き間違えたときに、直す所が「ログ」シートで分かるようにします。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`受け取る値の練習` という名前のフォルダーを作ります。

2. メモ帳に次のコードを貼り付けて、`受け取る値の練習` フォルダーに `献立.yaml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

   ```yaml
   # 献立.yaml
   template: 献立.xml
   title: 今日の献立
   people: 3
   dishes:
     - name: ごはん
       minutes: 60
     - name: 味噌汁
       minutes: 15
   ```

3. 同じように、次のコードを `献立.xml` という名前で保存します。

   ```xml
   <!-- 献立.xml -->
   <book>
     <sheet name="{{ title }}">
       <cell address="A1">{{ title }}</cell>
       <cell address="A2">{{ people }}人分</cell>
       <table address="A4" class="border">
         {{#each dishes as dish}}
         <tr><td>{{ dish.name }}</td><td format='0"分"'>{{ dish.minutes }}</td></tr>
         {{/each}}
       </table>
     </sheet>
   </book>
   ```

4. `excellent.xlsm` の「ブックを作る」を押し、**`献立.yaml`** を選びます。

「今日の献立」のシートに、「3人分」と、2つの料理が並びます。

## 書き間違えたときのブックを見る {#why}

`献立.yaml` のキー `people` を、わざと `poeple` に変えてみます。

```yaml
title: 今日の献立
people: 3 # [!code --]
poeple: 3 # [!code ++]
```

ブックを作ってみると、A2 のセルが「人分」だけになりました。メッセージは何も出ないので、ブックをよく見ないと、間違いに気づけません。

そこで、どんな値を受け取るかを、`献立.xml` に書いておきます。

## 受け取る値を書く {#step1}

`献立.xml` が受け取る値は、次の3つです。

| 受け取る値 | 種類 |
|---|---|
| `title` | 文字 |
| `people` | 数 |
| `dishes` | 配列 |

この表の内容を、`<book>` のすぐ下に書いていきます。

```xml
<book>
  {{param title: string}} // [!code ++]
  {{param people: number}} // [!code ++]
  {{param dishes: array}} // [!code ++]

  <sheet name="{{ title }}">
```

| 書いたもの | 意味 |
|---|---|
| `{{param title: string}}` | `title` という名前で、文字を受け取る |
| `{{param people: number}}` | `people` という名前で、数を受け取る |
| `{{param dishes: array}}` | `dishes` という名前で、配列を受け取る |

この書き方を、**param宣言**といいます。

ブックを作ってみると、「問題が 2 件ありました」というメッセージが出て、「ログ」シートに、次の2つの文が残ります。

- `「people」がYAMLにありません。`
- `「poeple」は、テンプレートの{{param}}にありません。`

`people` が足りなくて、`poeple` が余っているので、打ち間違いだと分かります。`献立.yaml` の `poeple` を `people` に直すと、メッセージは出なくなります。

## 料理の名前と時間の種類も書く {#step2}

`array` と書いただけでは、配列の中の `name` や `minutes` を書き間違えても、ログに残りません。そこで、1つの料理が持つキーと、その種類も書きます。

```xml
{{param dishes: array}} // [!code --]
{{param dishes: { // [!code ++]
  name: string, // [!code ++]
  minutes: number, // [!code ++]
}[]}} // [!code ++]
```

`{ }` の中に、1つの料理のキーを並べます。その料理を並べた配列なので、後ろに `[ ]` を付けます。

たとえば、味噌汁の時間を `15` ではなく `15分くらい` と書くと、次の文が残ります。

- `「dishes」の2番目の「minutes」は数値で書いてください: 15分くらい`

何番目の料理の、どのキーを直せばよいかが分かります。

## 省略したときの値を決める {#step3}

いつも2人分を作るなら、`people` を毎回書くのは手間です。`number` の後ろに、`= 2` を足します。

```xml
{{param people: number}} // [!code --]
{{param people: number = 2}} // [!code ++]
```

`=` の後ろには、YAML に `people` を書かなかったときに使う値を書きます。`献立.yaml` から `people` の行を消してブックを作ると、「2人分」になります。ログには何も残りません。

このように、書かなくてもよい値を、**オプションの値**といいます。

## 遊んでみる {#play}

`献立.yaml` の `dishes` に、時間を書かない料理を足してみましょう。

```yaml
  - name: 味噌汁
    minutes: 15
  - name: 焼き鮭 # [!code ++]
```

ブックを作り直すと、「ログ」シートに `「dishes」の3番目の「minutes」がYAMLにありません。` と残ります。

詳しい書き方は、[param宣言](/template/param)を参照してください。コンポーネントで受け取る値にも、同じ書き方を使えます。

## 完成したコード {#full}

```yaml
# 献立.yaml
template: 献立.xml
title: 今日の献立
people: 3
dishes:
  - name: ごはん
    minutes: 60
  - name: 味噌汁
    minutes: 15
```

```xml
<!-- 献立.xml -->
<book>
  {{param title: string}}
  {{param people: number = 2}}
  {{param dishes: {
    name: string,
    minutes: number,
  }[]}}

  <sheet name="{{ title }}">
    <cell address="A1">{{ title }}</cell>
    <cell address="A2">{{ people }}人分</cell>
    <table address="A4" class="border">
      {{#each dishes as dish}}
      <tr><td>{{ dish.name }}</td><td format='0"分"'>{{ dish.minutes }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```
