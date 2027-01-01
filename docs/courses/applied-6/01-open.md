---
outline: 2
---

# 1. できあがりを見る

[応用⑤](/courses/applied-5/01-open)で作ったブックの、作り方のシートだけを、茶色に変えます。それから、作り方の1行ごとに、担当する人を選べるようにします。

「担当」のセルは、はじめは空です。父、母、子から選びます。たとえば、「ごはん」のシートで担当を選ぶと、次のようになります。

| 順番 | 作り方 | 担当 |
|---|---|---|
| 1 | 米を洗い、30分ほど水につける | 母 |
| 2 | 沸くまで強火、沸いたら弱火で10分炊く | 父 |
| 3 | 火を止めて、10分蒸らす | 子 |

| シート | 題名と、表の見出しの色 |
|---|---|
| 今日の献立、買う物、一週間の予定、メモ | 緑（応用⑤のまま） |
| 作り方の6枚 | 茶色 |

## 始める前に {#before}

このコースは、応用⑤の続きです。次の章に、応用⑤で完成したコードと、使っている書き方の表をのせてあります。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`applied-6` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`applied-6` フォルダーの中の、`献立` フォルダーにある **`春の献立.yaml`** を選びます。

`献立` フォルダーに `春の献立.xlsx` ができて、開きます。シートは10枚あります。

## 触ってみる {#play}

`components` フォルダーの `recipe-sheet.xml` をメモ帳で開き、`--main` の色を変えます。

```xml
<var name="--ink" value="#8A4B12"/>
<var name="--main" value="#FBEBD3"/> // [!code --]
<var name="--main" value="#DDE7F3"/> // [!code ++]
<var name="--title-color" value="#8A4B12"/>
<class name="t-number" value="text-center font-bold text-[--step]"/>
```

保存して作り直すと、作り方の6枚の、表の見出しだけが水色になります。ほかの4枚は、緑のままです。

## この先の章 {#chapters}

- [2. 応用⑤のブックを用意する](/courses/applied-6/02-base)
- [3. コンポーネントの中で使える名前を調べる](/courses/applied-6/03-reach)
- [4. 中だけで使う見た目を作る](/courses/applied-6/04-class)
- [5. 中だけで使う色に名前を付ける](/courses/applied-6/05-var)
- [6. 表の見出しの色を変える](/courses/applied-6/06-same)
- [7. 題名の色を、使う側で変えられるようにする](/courses/applied-6/07-title)
- [8. 作り方の題名の色を変える](/courses/applied-6/08-nest)
- [9. 担当を選べるようにする](/courses/applied-6/09-rule)
- [10. 囲んだ中身の色を調べる](/courses/applied-6/10-slot)
- [11. 自分の色に変える](/courses/applied-6/11-yours)

次は、[応用⑤のブックを用意します](/courses/applied-6/02-base)。
