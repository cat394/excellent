---
outline: 2
---

# コンポーネントに中身を渡す

シートの形を1つのコンポーネントに書いて、シートごとに違う表を、使う側から渡します。コンポーネントを初めて作るときは、先に[コンポーネントを作る](/courses/guide/component)を読んでください。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`中身の練習` という名前のフォルダーを作ります。

2. メモ帳に次のコードを貼り付けて、`中身の練習` フォルダーに `献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

   ```xml
   <!-- 献立.xml -->
   <book>
     <sheet name="今日の献立">
       <head>
         <column address="A" width="20"/>
         <print paper="a4" center="horizontal"/>
       </head>
       <cell address="A1" class="text-16">今日の献立</cell>
       <table address="A3" class="border">
         <tr><td>ごはん</td></tr>
         <tr><td>味噌汁</td></tr>
       </table>
     </sheet>
     <sheet name="買う物">
       <head>
         <column address="A" width="20"/>
         <print paper="a4" center="horizontal"/>
       </head>
       <cell address="A1" class="text-16">買う物</cell>
       <table address="A3" class="border">
         <tr><th>買う物</th><th>数</th></tr>
         <tr><td>豆腐</td><td>2</td></tr>
         <tr><td>ねぎ</td><td>1</td></tr>
       </table>
     </sheet>
   </book>
   ```

3. `excellent.xlsm` の「ブックを作る」を押し、`献立.xml` を選びます。

「今日の献立」と「買う物」の、2枚のシートができます。

```sheet 1
今日の献立
-
| ごはん |
| 味噌汁 |
```

## 2枚のシートを見比べる {#compare}

2枚のシートには、同じ所と違う所があります。

| 同じ所 | 違う所 |
|---|---|
| 列の幅 | シートの名前とタイトルの文字 |
| 印刷の設定 | 表 |
| タイトルの場所と大きさ | |

同じ所を、シートごとに書いています。このままでは、シートを足すたびに、同じ設定を写すことになってしまいます。そこで、同じ所をコンポーネントに書いて、違う所だけを渡します。

## シートの形のファイルを作る {#step1}

メモ帳で新しいファイルを作り、次のコードを貼り付けて、`献立.xml` と同じフォルダーに `page-sheet.xml` という名前で保存します。

```xml
<!-- page-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="20"/>
      <print paper="a4" center="horizontal"/>
    </head>
    <cell address="A1" class="text-16">{{ title }}</cell>
    <slot/>
  </sheet>
</component>
```

シートの名前とタイトルの文字は、`title` という名前で受け取ります。使う側で `title="買う物"` と1回書くと、2か所の `{{ title }}` に入ります。

一方、表は何行もあるタグなので、`title="…"` のような属性には書けません。そこで、表を入れたい所に `<slot/>` を書きました。`<slot/>` は、「使う側に書いた中身を、ここに入れる」という印です。

## 今日の献立のシートを書き換える {#step2}

`献立.xml` で、`page-sheet.xml` を読み込みます。

```xml
<book>
  {{import 'page-sheet.xml'}} // [!code ++]

  <sheet name="今日の献立">
```

「今日の献立」のシートは、`<sheet>` の代わりに `<page-sheet>` で囲みます。中に残すのは、表だけです。

```xml
<sheet name="今日の献立"> // [!code --]
  <head> // [!code --]
    <column address="A" width="20"/> // [!code --]
    <print paper="a4" center="horizontal"/> // [!code --]
  </head> // [!code --]
  <cell address="A1" class="text-16">今日の献立</cell> // [!code --]
<page-sheet title="今日の献立"> // [!code ++]
  <table address="A3" class="border">
    <tr><td>ごはん</td></tr>
    <tr><td>味噌汁</td></tr>
  </table>
</sheet> // [!code --]
</page-sheet> // [!code ++]
```

`<page-sheet>` と `</page-sheet>` で囲んだ表が、`page-sheet.xml` の `<slot/>` の所に入ります。

| 使う側に書いたもの | 入る所 |
|---|---|
| `title="今日の献立"` | `{{ title }}` |
| 囲んだ `<table>` | `<slot/>` |

## 買う物のシートを書き換える {#step3}

「買う物」のシートも、同じように書き換えます。

```xml
<sheet name="買う物"> // [!code --]
  <head> // [!code --]
    <column address="A" width="20"/> // [!code --]
    <print paper="a4" center="horizontal"/> // [!code --]
  </head> // [!code --]
  <cell address="A1" class="text-16">買う物</cell> // [!code --]
<page-sheet title="買う物"> // [!code ++]
  <table address="A3" class="border">
    <tr><th>買う物</th><th>数</th></tr>
    <tr><td>豆腐</td><td>2</td></tr>
    <tr><td>ねぎ</td><td>1</td></tr>
  </table>
</sheet> // [!code --]
</page-sheet> // [!code ++]
```

ブックを作ってみると、2枚のシートは前と同じです。これで、シートを足すときは、タイトルと表だけを書けばよくなりました。列の幅や印刷の設定を、もう一度書く必要はありません。

## 遊んでみる {#play}

「買う物」の `</page-sheet>` の下に、3枚目のシートを足してみましょう。

```xml
</page-sheet>
<page-sheet title="メモ"> // [!code ++]
  <cell address="A3">豆腐は夕方に買う</cell> // [!code ++]
</page-sheet> // [!code ++]
```

囲むのは、表でなくてもかまいません。ブックを作り直すと、同じ形の「メモ」のシートが増えます。

詳しい書き方は、[`<slot/>`](/tags/slot)を参照してください。

## 完成したコード {#full}

```xml
<!-- 献立.xml -->
<book>
  {{import 'page-sheet.xml'}}

  <page-sheet title="今日の献立">
    <table address="A3" class="border">
      <tr><td>ごはん</td></tr>
      <tr><td>味噌汁</td></tr>
    </table>
  </page-sheet>
  <page-sheet title="買う物">
    <table address="A3" class="border">
      <tr><th>買う物</th><th>数</th></tr>
      <tr><td>豆腐</td><td>2</td></tr>
      <tr><td>ねぎ</td><td>1</td></tr>
    </table>
  </page-sheet>
</book>
```

```xml
<!-- page-sheet.xml -->
<component>
  <sheet name="{{ title }}">
    <head>
      <column address="A" width="20"/>
      <print paper="a4" center="horizontal"/>
    </head>
    <cell address="A1" class="text-16">{{ title }}</cell>
    <slot/>
  </sheet>
</component>
```
