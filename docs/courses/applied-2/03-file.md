---
outline: 2
---

# 3. 題名を別のファイルに書く

題名の `<cell>` を書いた、新しいファイルを1つ作ります。この章では、ファイルを作るだけです。まだどのシートでも使わないので、できるブックは変わりません。

## 同じ所と、違う所を見る {#compare}

4つの題名を、もう一度見比べます。

| シート | 題名のセル |
|---|---|
| 今日の献立 | `<cell address="A1" colspan="3" class="t-title">{{ title }}</cell>` |
| 買う物 | `<cell address="A1" colspan="5" class="t-title">買う物</cell>` |
| 一週間の予定 | `<cell address="A1" colspan="2" class="t-title">一週間の予定</cell>` |
| 料理の作り方 | `<cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell>` |

| 同じ所 | 違う所 |
|---|---|
| `<cell>` で書く | `colspan` の、広げる列の数 |
| 場所は `A1` | 題名の文字 |
| 見た目は `t-title` | |

違う所があるので、いきなり4つとも1つのファイルにはできません。まずは、「買う物」の題名の `<cell>` だけを、そのままファイルに書きます。違う所をどう書くかは、5章と6章で決めます。

## フォルダーを作る {#folder}

`応用②の練習` フォルダーの中に、`components` という名前のフォルダーを作ります。題名のファイルは、この中に入れます。

## 題名のファイルを作る {#step1}

メモ帳で新しいファイルを作り、次のコードを貼り付けて、`components` フォルダーに `page-title.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

```xml
<!-- components/page-title.xml -->
<component>
  <cell address="A1" colspan="5" class="t-title">買う物</cell>
</component>
```

中の `<cell>` は、「買う物」のシートに書いてあるものと同じです。

外側のタグが、`<component>` になっています。ブックの XML は、全体を `<book>` で囲みました。コンポーネントの XML は、全体を `<component>` で囲みます。

| ファイル | 外側のタグ | 中に書くもの |
|---|---|---|
| `今日の献立.xml` | `<book>` | ブックの全部 |
| `page-title.xml` | `<component>` | 何度も使う形。ここでは題名の `<cell>` |

フォルダーの中は、こうなりました。

```text
応用②の練習
├─ 春の献立.yaml
├─ 今日の献立.xml
├─ images
└─ components
   └─ page-title.xml
```

次は、「買う物」のシートで、[題名のファイルを使います](/courses/applied-2/04-use)。
