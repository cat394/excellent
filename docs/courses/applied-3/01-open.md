---
outline: 2
---

# 1. できあがりを見る

応用②で作ったブックの、シートの書き方を変えます。最後に、「メモ」のシートを1枚足します。

今の XML では、4つの `<sheet>` が、どれも次の形をしています。

```xml
<sheet name="一週間の予定">
  <!-- 列の幅と、印刷の設定 -->
  <page-title text="一週間の予定" columns="2"/>
  <!-- 表 -->
</sheet>
```

シートの名前とタイトルは同じ文字なのに、2か所に書いています。応用③が終わると、次のように書けるようになります。

```xml
<page-sheet title="一週間の予定" columns="2">
  <!-- 列の幅と、印刷の設定 -->
  <!-- 表 -->
</page-sheet>
```

`<page-sheet>` は、シートの形を書いたコンポーネントです。タイトルの文字を1回書くだけで、シートの名前とタイトルの両方に入ります。

できるシートは、次の9枚です。

| シート | 中身 |
|---|---|
| 今日の献立、買う物、一週間の予定、ごはん、豆腐の味噌汁、焼き鮭、菜の花のおひたし、だし巻き卵 | 応用②のまま |
| メモ | 次に作るときのために、気づいたことを書いた表 |

## 始める前に {#before}

応用③は、[応用②](/courses/applied-2/01-open)の続きです。次の章に、応用②で完成したコードと、使っている書き方の表をのせてあります。

## 完成したブックを作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`applied-3` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`applied-3` フォルダーの **`春の献立.yaml`** を選びます。

同じフォルダーに `春の献立.xlsx` ができて、開きます。シートは9枚あります。

## 遊んでみる {#play}

`components` フォルダーの `page-sheet.xml` が、シートの形を書いたファイルです。メモ帳で開き、`<sheet>` に、シートの見出しの色を足します。

```xml
</head>
<sheet name="{{ title }}"> // [!code --]
<sheet name="{{ title }}" class="tab-[#316745]"> // [!code ++]
  <page-title text="{{ title }}" columns="{{ columns }}"/>
```

保存して `春の献立.yaml` から作り直すと、9枚のシートの見出しが、全部、緑になります。

## この先の章 {#chapters}

- [2. 応用②のブックを用意する](/courses/applied-3/02-base)
- [3. シートの形を別の XML ファイルに移す](/courses/applied-3/03-file)
- [4. 「一週間の予定」で使う](/courses/applied-3/04-week)
- [5. 「今日の献立」と「買う物」で使う](/courses/applied-3/05-two)
- [6. 作り方のシートで使う](/courses/applied-3/06-recipe)
- [7. 作り方のシートを別の XML ファイルに移す](/courses/applied-3/07-recipe-file)
- [8. 作り方の配列を渡す](/courses/applied-3/08-array)
- [9. メモのシートを足す](/courses/applied-3/09-memo)

次は、[応用②のブックを用意します](/courses/applied-3/02-base)。
