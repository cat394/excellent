---
outline: 2
---

# 1. できあがりを見る

応用①で作ったブックの、題名の書き方を変えます。

できるブックは、応用①と同じ8枚です。見た目は、最後の章で、題名が緑の太字に変わります。大きく変わるのは、XML の書き方です。

今の XML には、題名の `<cell>` が4か所にあります。

| シート | 題名のセル |
|---|---|
| 今日の献立 | `<cell address="A1" colspan="3" class="t-title">{{ title }}</cell>` |
| 買う物 | `<cell address="A1" colspan="5" class="t-title">買う物</cell>` |
| 一週間の予定 | `<cell address="A1" colspan="2" class="t-title">一週間の予定</cell>` |
| 料理の作り方 | `<cell address="A1" colspan="2" class="t-title">{{ dish.name }}</cell>` |

同じ形の `<cell>` が並んでいます。応用②では、この `<cell>` を1つの XML ファイルに書いて、4つのシートで使います。題名の見た目を変えるときは、そのファイルの1か所を直すだけです。

このように、何度も使う XML を、別の `.xml` ファイルに移したものを、**コンポーネント**といいます。

YAML とは、書くものが違います。

| ファイル | 書くもの |
|---|---|
| `春の献立.yaml` | 料理の名前や値段などの値 |
| コンポーネントの `.xml` ファイル | `<cell>` や `<sheet>` などの、何度も使う XML |

コンポーネントを作っても、YAML はそのまま使います。

## 始める前に {#before}

応用②は、[応用①](/courses/applied-1/01-open)の続きです。次の章に、応用①で完成したコードと、使っている書き方の表をのせてあります。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`applied-2` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`applied-2` フォルダーの **`春の献立.yaml`** を選びます。

同じフォルダーに `春の献立.xlsx` ができて、開きます。シートは8枚あります。

## 触ってみる {#play}

`applied-2` フォルダーの中に、`components` というフォルダーがあります。その中の `page-title.xml` が、題名の形を書いたファイルです。

`page-title.xml` をメモ帳で開き、`<cell>` に、背景の色のクラスを足します。

```xml
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]">{{ text }}</cell> // [!code --]
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink] bg-[--main]">{{ text }}</cell> // [!code ++]
</component>
```

保存して `春の献立.yaml` から作り直すと、8枚のシートの題名に、全部、背景の色が付きます。

## この先の章 {#chapters}

| 章 | 使えるようになるもの |
|---|---|
| [2. 応用①のブックを用意する](/courses/applied-2/02-base) | （準備と、応用①の復習） |
| [3. 題名を別の XML ファイルに移す](/courses/applied-2/03-file) | `<component>` |
| [4. 題名のファイルを使う](/courses/applied-2/04-use) | `<import>` |
| [5. 題名の文字を渡す](/courses/applied-2/05-text) | コンポーネントに渡す値 |
| [6. 列の数も渡す](/courses/applied-2/06-columns) | （5章の書き方を使う） |
| [7. 全部のシートで使う](/courses/applied-2/07-all) | （ここまでの書き方を使う） |
| [8. 題名の見た目を変える](/courses/applied-2/08-yours) | （まとめ） |

次は、[応用①のブックを用意します](/courses/applied-2/02-base)。
