---
outline: 2
---

# テーマ色を設定できるようにする

ブック全体で使う色を、YAML で決められるようにします。XML を直さなくても、ブックごとに色を変えられるようになります。

色に名前を付けるのが初めてのときは、先に[色と見た目に名前を付ける](/courses/guide/names)を読んでください。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`テーマ色の練習` という名前のフォルダーを作ります。

2. メモ帳に次のコードを貼り付けて、`テーマ色の練習` フォルダーに `春の献立.yaml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

   ```yaml
   # 春の献立.yaml
   template: 献立.xml
   title: 春の献立
   ```

3. 同じように、次のコードを `献立.xml` という名前で保存します。

   ```xml
   <!-- 献立.xml -->
   <book>
     <head>
       <var name="--main" value="#E2EEDA"/>
     </head>
     <sheet name="{{ title }}">
       <cell address="A1" colspan="2" class="text-16 bg-[--main]">{{ title }}</cell>
       <table address="A3" class="border">
         <tr class="bg-[--main]"><th>料理</th><th>時間</th></tr>
         <tr><td>ごはん</td><td>60分</td></tr>
         <tr><td>味噌汁</td><td>15分</td></tr>
       </table>
     </sheet>
   </book>
   ```

4. `excellent.xlsm` の「ブックを作る」を押し、**`春の献立.yaml`** を選びます。

「春の献立」のシートができます。タイトルと表の見出しの背景は、どちらも緑です。

```sheet 1
春の献立
-
| 料理 | 時間 |
| ごはん | 60分 |
| 味噌汁 | 15分 |
```

## 色を書いている所を見る {#same}

緑の番号は、`献立.xml` の `<var>` に書いています。

```xml
<var name="--main" value="#E2EEDA"/>
```

このままでは、秋の献立を別の色で作りたいときに、`献立.xml` を直すことになってしまいます。直すと、次に春の献立を作るときの色も変わります。

そこで、色の番号を YAML に移します。

## 色を YAML に書く {#step1}

`春の献立.yaml` に、`color` というキーを足します。キーの名前は自分で決めます。

```yaml
template: 献立.xml
title: 春の献立
color: '#F1E2E0' # [!code ++]
```

色の番号は、必ず `' '` で囲みます。YAML では、`#` から後ろはコメントになるので、囲まないと、色の番号が読まれません。

次に、`献立.xml` の `<var>` の値を、`{{ color }}` に書き換えます。

```xml
<head>
  <var name="--main" value="#E2EEDA"/> // [!code --]
  <var name="--main" value="{{ color }}"/> // [!code ++]
</head>
```

| 書いた所 | 書いたもの |
|---|---|
| `春の献立.yaml` | `color: '#F1E2E0'` |
| `献立.xml` の `<var>` | `value="{{ color }}"` |
| セルと行の `class` | `bg-[--main]` |

YAML の色が `--main` の値になり、`bg-[--main]` と書いた所の背景に使われます。

ブックを作ってみると、タイトルと見出しの背景が、薄いピンクに変わります。このように、ブック全体の見た目を決める色を、**テーマ色**といいます。

## 別の色のブックを作る {#step2}

`テーマ色の練習` フォルダーに、`秋の献立.yaml` という名前で、次のコードを保存します。`template` には、春と同じ `献立.xml` を書きます。

```yaml
# 秋の献立.yaml
template: 献立.xml
title: 秋の献立
color: '#F6E7CF'
```

フォルダーの中は、こうなりました。

```text
テーマ色の練習
├─ 献立.xml
├─ 春の献立.yaml
└─ 秋の献立.yaml
```

「ブックを作る」で `秋の献立.yaml` を選ぶと、背景が薄いオレンジのブックができます。これで、`献立.xml` を直さなくても、YAML の1行でブックの色を決められるようになりました。

## 色を省略したときの値を決める {#default}

このままでは、いつもの緑でよいブックの YAML にも、`color` を必ず書くことになってしまいます。

そこで、`color` を省略したときに使う色を、`献立.xml` に書いておきます。`<book>` のすぐ下に、次の2行を足します。

```xml
<book>
  {{param title: string}} // [!code ++]
  {{param color: string = '#E2EEDA'}} // [!code ++]

  <head>
    <var name="--main" value="{{ color }}"/>
```

| 書いたもの | 意味 |
|---|---|
| `{{param title: string}}` | `title` という名前で、文字を受け取る |
| `{{param color: string = '#E2EEDA'}}` | `color` という名前で、文字を受け取る。省略したときは `#E2EEDA` を使う |

この書き方を使うときは、`title` のような、YAML に書くほかのキーも一緒に並べます。並べていないキーが YAML にあると、「ログ」シートに残ります。

`春の献立.yaml` から `color` の行を消して、ブックを作ってみましょう。

```yaml
title: 春の献立
color: '#F1E2E0' # [!code --]
```

背景が緑になります。`color` を書いた `秋の献立.yaml` では、前と同じ薄いオレンジのままです。これで、色を変えたいブックにだけ、`color` を書けばよくなりました。

## 遊んでみる {#play}

`秋の献立.yaml` の `color` を、薄い青に変えてみましょう。

```yaml
color: '#F6E7CF' # [!code --]
color: '#DDE7F3' # [!code ++]
```

ブックを作り直すと、タイトルと見出しの背景が、一度に変わります。

詳しい書き方は、[`<var>`](/tags/var)を参照してください。`{{param …}}` の書き方は、[受け取る値を決める](/courses/guide/param)で詳しく紹介します。

## 完成したコード {#full}

```yaml
# 春の献立.yaml
template: 献立.xml
title: 春の献立
```

```yaml
# 秋の献立.yaml
template: 献立.xml
title: 秋の献立
color: '#F6E7CF'
```

```xml
<!-- 献立.xml -->
<book>
  {{param title: string}}
  {{param color: string = '#E2EEDA'}}

  <head>
    <var name="--main" value="{{ color }}"/>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" colspan="2" class="text-16 bg-[--main]">{{ title }}</cell>
    <table address="A3" class="border">
      <tr class="bg-[--main]"><th>料理</th><th>時間</th></tr>
      <tr><td>ごはん</td><td>60分</td></tr>
      <tr><td>味噌汁</td><td>15分</td></tr>
    </table>
  </sheet>
</book>
```
