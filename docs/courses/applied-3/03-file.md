---
outline: 2
---

# 3. シートの形を別のファイルに書く

シートの形を書いたファイル `page-sheet.xml` を作ります。この章では、ファイルを作るだけです。まだどのシートでも使わないので、できるブックは変わりません。

## 同じ所と、違う所を見る {#compare}

「買う物」と「一週間の予定」のシートを見比べます。

| | 買う物 | 一週間の予定 |
|---|---|---|
| シートの名前 | 買う物 | 一週間の予定 |
| 題名の文字 | 買う物 | 一週間の予定 |
| 題名を広げる列の数 | 5 | 2 |
| 列の幅、印刷の設定、表 | 買う物の表 | 日付とおかずの表 |

`<sheet>` の中に `<page-title>` がある形は、どちらも同じです。違うのは、上の表の4つです。

シートの名前と題名の文字は、いつも同じなので、1つの値にできます。すると、使う側から渡すものは、次の3つです。

1. シートの名前と題名に使う文字
2. 題名を広げる列の数
3. 列の幅、印刷の設定、表

## 文字と数を渡せる形にする {#step1}

`components` フォルダーに、`page-sheet.xml` という名前で、次のコードを保存します。

```xml
<!-- components/page-sheet.xml -->
<component>
  <head>
    <import src="page-title.xml"/>
  </head>
  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
  </sheet>
</component>
```

`title` と `columns` を渡す書き方は、[応用②の5章](/courses/applied-2/05-text)と同じです。`{{ title }}` は、シートの名前と題名の2か所に書きました。使う側で1回渡すと、2か所に入ります。

コンポーネントの中でも、ほかのコンポーネントを使えます。ここでは、`page-title.xml` を読み込んで、`<page-title>` を使っています。

`<import>` の `src` には、**そのファイルから見た場所**を書きます。`page-sheet.xml` と `page-title.xml` は同じフォルダーにあるので、ファイルの名前だけを書きます。

## 表を入れる場所を作る {#slot}

3つ目の、列の幅、印刷の設定、表は、何行もあるタグです。`title="…"` のような属性には書けません。

そこで、タグを入れる場所を、`<slot/>` で作ります。

```xml
  <sheet name="{{ title }}">
    <page-title text="{{ title }}" columns="{{ columns }}"/>
    <slot/> // [!code ++]
  </sheet>
</component>
```

`<slot/>` は、「使う側に書いたタグを、ここに入れる」という印です。使う側の書き方は、次の章で見ます。

`page-sheet.xml` は、これで完成です。フォルダーの中は、こうなりました。

```text
応用③の練習
├─ 春の献立.yaml
├─ 今日の献立.xml
├─ images
└─ components
   ├─ page-title.xml
   └─ page-sheet.xml
```

次は、このファイルを[「一週間の予定」で使います](/courses/applied-3/04-week)。
