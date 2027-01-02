---
outline: 2
---

# コンポーネントを作る

2枚のシートに書いているタイトルを、1つのファイルに移します。タイトルの見た目を変えるときに、そのファイルの1か所を直すだけで済むようにします。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`コンポーネントの練習` という名前のフォルダーを作ります。

2. メモ帳に次のコードを貼り付けて、`コンポーネントの練習` フォルダーに `献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

   ```xml
   <!-- 献立.xml -->
   <book>
     <sheet name="朝ごはん">
       <cell address="A1" class="text-16 text-[#316745]">朝ごはん</cell>
       <table address="A3" class="border">
         <tr><td>おにぎり</td></tr>
         <tr><td>味噌汁</td></tr>
       </table>
     </sheet>
     <sheet name="夕ごはん">
       <cell address="A1" class="text-16 text-[#316745]">夕ごはん</cell>
       <table address="A3" class="border">
         <tr><td>カレー</td></tr>
         <tr><td>サラダ</td></tr>
       </table>
     </sheet>
   </book>
   ```

3. `excellent.xlsm` の「ブックを作る」を押し、`献立.xml` を選びます。

「朝ごはん」と「夕ごはん」の、2枚のシートができます。

```sheet 1
朝ごはん
-
| おにぎり |
| 味噌汁 |
```

## 2つのタイトルを見比べる {#compare}

2枚のシートのタイトルは、次のように書いています。

```xml
<cell address="A1" class="text-16 text-[#316745]">朝ごはん</cell>
<cell address="A1" class="text-16 text-[#316745]">夕ごはん</cell>
```

違うのは文字だけで、ほかは全部同じです。このままでは、タイトルの色を変えるときに、2か所とも直すことになってしまいます。シートを足せば、直す所はさらに増えます。

そこで、タイトルの `<cell>` を別のファイルに書いて、2枚のシートで使います。

## タイトルのファイルを作る {#step1}

メモ帳で新しいファイルを作り、次のコードを貼り付けて、`献立.xml` と同じフォルダーに `page-title.xml` という名前で保存します。

```xml
<!-- page-title.xml -->
<component>
  <cell address="A1" class="text-16 text-[#316745]">朝ごはん</cell>
</component>
```

中の `<cell>` は、「朝ごはん」のシートに書いてあるものと同じです。ブックの XML は、全体を `<book>` で囲みました。何度も使う形を書く XML は、全体を `<component>` で囲みます。

このように、何度も使う XML を、別の `.xml` ファイルに移したものを、**コンポーネント**といいます。

フォルダーの中は、こうなりました。

```text
コンポーネントの練習
├─ 献立.xml
└─ page-title.xml
```

## タイトルのファイルを使う {#step2}

まず、`献立.xml` で `page-title.xml` を読み込みます。`<book>` のすぐ下に、次の1行を足します。

```xml
<book>
  {{import 'page-title.xml'}} // [!code ++]

  <sheet name="朝ごはん">
```

ファイルを読み込むと、ファイルの名前が、そのままタグの名前になります。`page-title.xml` を読み込んだので、`<page-title/>` というタグが使えるようになりました。

タグの名前に `-` が入っているのは、`<table>` や `<cell>` のような、もとからあるタグと見分けるためです。コンポーネントのファイルの名前には、必ず `-` を入れます。

次に、「朝ごはん」のシートのタイトルを、`<page-title/>` に書き換えます。

```xml
<sheet name="朝ごはん">
  <cell address="A1" class="text-16 text-[#316745]">朝ごはん</cell> // [!code --]
  <page-title/> // [!code ++]
```

ブックを作ってみると、シートは前と同じです。`<page-title/>` を書いた所に、`page-title.xml` の中の `<cell>` が入りました。

## タイトルの文字を渡す {#step3}

このまま「夕ごはん」のシートで使うと、タイトルは「朝ごはん」になってしまいます。そこで、タイトルの文字を、シートごとに決められるようにします。

`page-title.xml` の「朝ごはん」を、`{{ text }}` に書き換えます。`text` は、タイトルの文字に付けた名前です。名前は自分で決めます。

```xml
<component>
  <cell address="A1" class="text-16 text-[#316745]">朝ごはん</cell> // [!code --]
  <cell address="A1" class="text-16 text-[#316745]">{{ text }}</cell> // [!code ++]
</component>
```

`献立.xml` では、`<page-title/>` に、同じ名前の属性 `text` を書きます。

```xml
<sheet name="朝ごはん">
  <page-title/> // [!code --]
  <page-title text="朝ごはん"/> // [!code ++]
```

| 書いた所 | 書いたもの |
|---|---|
| 使う側（`献立.xml`） | `text="朝ごはん"` |
| 使われる側（`page-title.xml`） | `{{ text }}` |

`text` に書いた「朝ごはん」が、`{{ text }}` の所に入ります。このように、使う側に書いた値をコンポーネントの中で使えるようにすることを、「コンポーネントに値を渡す」といいます。

「夕ごはん」のシートでも、`<page-title/>` を使いましょう。

```xml
<sheet name="夕ごはん">
  <cell address="A1" class="text-16 text-[#316745]">夕ごはん</cell> // [!code --]
  <page-title text="夕ごはん"/> // [!code ++]
```

ブックを作ってみると、2枚のシートに、それぞれのタイトルが入ります。これで、タイトルの見た目を変えるときは、`page-title.xml` を直すだけになりました。

## 遊んでみる {#play}

`page-title.xml` の `text-[#316745]` を、`text-[#9E3D3F]` に変えてみましょう。ブックを作り直すと、2枚のシートのタイトルの色が、一度に変わります。

詳しい書き方は、[`<component>`](/tags/component)と[import宣言](/template/import)を参照してください。表のような長いものを渡す方法は、[コンポーネントに中身を渡す](/courses/guide/slot)で紹介します。

## 完成したコード {#full}

```xml
<!-- 献立.xml -->
<book>
  {{import 'page-title.xml'}}

  <sheet name="朝ごはん">
    <page-title text="朝ごはん"/>
    <table address="A3" class="border">
      <tr><td>おにぎり</td></tr>
      <tr><td>味噌汁</td></tr>
    </table>
  </sheet>
  <sheet name="夕ごはん">
    <page-title text="夕ごはん"/>
    <table address="A3" class="border">
      <tr><td>カレー</td></tr>
      <tr><td>サラダ</td></tr>
    </table>
  </sheet>
</book>
```

```xml
<!-- page-title.xml -->
<component>
  <cell address="A1" class="text-16 text-[#316745]">{{ text }}</cell>
</component>
```
