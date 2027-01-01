---
outline: 2
---

# 1. できあがりを見る

応用④で作ったブックに、絵を足します。足すのは、次の3つです。

| 絵 | 入れる所 |
|---|---|
| 題名の印（おわんの絵） | どのシートの題名にも入れる |
| 料理の写真 | 作り方のシートの、表の下に入れる |
| 「写真なし」の絵 | 写真のない料理で、写真の代わりに入れる |

絵を入れるには、`<img>` の `src` に、絵のファイルの場所を書きます。

このコースでは、絵を1つずつ入れながら、場所の書き方を覚えます。

## 始める前に {#before}

このコースは、[応用④](/courses/applied-4/01-open)の続きです。次の章に、応用④で完成したコードと、使っている書き方の表をのせてあります。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`applied-5` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`applied-5` フォルダーの中の、`献立` フォルダーにある **`春の献立.yaml`** を選びます。

`献立` フォルダーに `春の献立.xlsx` ができて、開きます。シートは10枚あります。応用④の9枚に、写真のない料理「りんご」のシートを足しました。

`applied-5` フォルダーの中は、次のようになっています。

```text
applied-5
├─ 今日の献立.xml
├─ images
│  ├─ gohan.png などの料理の写真
│  └─ no-picture.png
├─ components
│  ├─ mark.png
│  ├─ page-title.xml
│  ├─ page-sheet.xml
│  └─ recipe-sheet.xml
└─ 献立
   └─ 春の献立.yaml
```

## 触ってみる {#play}

`春の献立.yaml` をメモ帳で開き、りんごに `picture` を足します。絵は、ごはんのものを借ります。

```yaml
- name: りんご
  picture: ../images/gohan.png # [!code ++]
  minutes: 5
```

保存して作り直すと、「りんご」のシートの「写真なし」が、ごはんの写真に変わります。

## この先の章 {#chapters}

- [2. 応用④のブックを用意する](/courses/applied-5/02-base)
- [3. 題名に印を付ける](/courses/applied-5/03-mark)
- [4. 作り方のシートに写真を入れる](/courses/applied-5/04-photo)
- [5. 料理ごとに写真を変える](/courses/applied-5/05-pass)
- [6. YAML を別のフォルダーに移す](/courses/applied-5/06-folder)
- [7. 写真のない料理を足す](/courses/applied-5/07-default)
- [8. 自分の写真に変える](/courses/applied-5/08-yours)

次は、[応用④のブックを用意します](/courses/applied-5/02-base)。
