---
outline: 2
---

# 1. できあがりを見る

応用①で作ったブックの、色とタイトルの書き方を変えます。

ただし、できるブックは、応用①と同じ8枚です。見た目は、最後の章で、タイトルが緑の太字に変わります。大きく変わるのは、XML の書き方です。

今の XML には、同じことを何か所にも書いています。まず、見出しの色は、5つの表に書いています。

```xml
<tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]">
```

タイトルの `<cell>` も、4か所にあります。

| シート | タイトルのセル |
|---|---|
| 今日の献立 | `<cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell>` |
| 買う物 | `<cell address="A1" colspan="5" class="text-16 text-center align-middle h-45">買う物</cell>` |
| 一週間の予定 | `<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">一週間の予定</cell>` |
| 料理の作り方 | `<cell address="A1" colspan="2" class="text-16 text-center align-middle h-45">{{ dish.name }}</cell>` |

応用②では、色に名前を付けて、1か所で決められるようにします。次に、タイトルの `<cell>` を1つの XML ファイルに書いて、4つのシートで使います。見た目を変えるときに直すのは、1か所だけになります。

## 始める前に {#before}

応用②は、[応用①](/courses/applied-1/01-open)の続きです。次の章に、応用①で完成したコードと、使っている書き方の表をのせてあります。

## 完成したブックを作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`applied-2` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`applied-2` フォルダーの **`春の献立.yaml`** を選びます。

同じフォルダーに `春の献立.xlsx` ができて、開きます。シートは8枚あります。

## 遊んでみる {#play}

`applied-2` フォルダーの中に、`components` というフォルダーがあります。その中の `page-title.xml` が、タイトルの形を書いたファイルです。

`page-title.xml` をメモ帳で開き、`<cell>` に、背景の色のクラスを足します。

```xml
<component>
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink]">{{ text }}</cell> // [!code --]
  <cell address="A1" colspan="{{ columns }}" class="t-title font-bold text-[--ink] bg-[--main]">{{ text }}</cell> // [!code ++]
</component>
```

保存して `春の献立.yaml` からブックを作り直すと、8枚のシートのタイトルに、全部、背景の色が付きます。

## この先の章 {#chapters}

- [2. 応用①のブックを用意する](/courses/applied-2/02-base)
- [3. 色に名前を付ける](/courses/applied-2/03-var)
- [4. 見た目に名前を付ける](/courses/applied-2/04-class)
- [5. タイトルを別の XML ファイルに移す](/courses/applied-2/05-file)
- [6. タイトルのファイルを使う](/courses/applied-2/06-use)
- [7. タイトルの文字を渡す](/courses/applied-2/07-text)
- [8. タイトルを広げる列の数も渡す](/courses/applied-2/08-columns)
- [9. タイトルのファイルを全部のシートで使う](/courses/applied-2/09-all)
- [10. タイトルの見た目を変える](/courses/applied-2/10-look)

次は、[応用①のブックを用意します](/courses/applied-2/02-base)。
