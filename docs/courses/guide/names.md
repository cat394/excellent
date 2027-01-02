---
outline: 2
---

# 色と見た目に名前を付ける

表の色やタイトルの大きさに名前を付けて、1か所を直すだけで、全部のシートの見た目が変わるようにします。

## 練習用のファイルを準備する {#ready}

1. デスクトップなどに、`色と見た目の練習` という名前のフォルダーを作ります。

2. メモ帳に次のコードを貼り付けて、`色と見た目の練習` フォルダーに `献立.xml` という名前で保存します。ファイルの種類は「すべてのファイル」、文字コードは「UTF-8」です。

   ```xml
   <!-- 献立.xml -->
   <book>
     <sheet name="朝ごはん">
       <cell address="A1" colspan="2" class="text-16 text-center">朝ごはん</cell>
       <table address="A3" class="border">
         <tr class="text-center text-[#316745] bg-[#E2EEDA]">
           <th>料理</th><th>時間</th>
         </tr>
         <tr><td>おにぎり</td><td>10分</td></tr>
         <tr><td>味噌汁</td><td>15分</td></tr>
       </table>
     </sheet>
     <sheet name="夕ごはん">
       <cell address="A1" colspan="2" class="text-16 text-center">夕ごはん</cell>
       <table address="A3" class="border">
         <tr class="text-center text-[#316745] bg-[#E2EEDA]">
           <th>料理</th><th>時間</th>
         </tr>
         <tr><td>カレー</td><td>40分</td></tr>
         <tr><td>サラダ</td><td>10分</td></tr>
       </table>
     </sheet>
   </book>
   ```

3. `excellent.xlsm` の「ブックを作る」を押し、`献立.xml` を選びます。

「朝ごはん」と「夕ごはん」の、2枚のシートができます。

```sheet 1
朝ごはん
-
| 料理 | 時間 |
| おにぎり | 10分 |
| 味噌汁 | 15分 |
```

## 同じ色を書いている所を見る {#same}

2枚のシートの表の見出しに、同じ色を書いています。

```xml
<tr class="text-center text-[#316745] bg-[#E2EEDA]">
```

このままでは、緑を別の色に変えるときに、2か所とも直すことになってしまいます。シートを足せば、直す所はさらに増えます。

## 色に名前を付ける {#step1}

そこで、色に名前を付けます。`class` に書く色には、`<var>` で名前を付けます。`<book>` のすぐ下に、`<head>` を足して、その中に書きます。

```xml
<book>
  <head> // [!code ++]
    <var name="--ink" value="#316745"/> // [!code ++]
    <var name="--main" value="#E2EEDA"/> // [!code ++]
  </head> // [!code ++]
  <sheet name="朝ごはん">
```

| 名前 | 使う所 |
|---|---|
| `--ink` | 見出しの文字 |
| `--main` | 見出しの背景 |

名前は自分で決めます。`<var>` の名前は、`--` で始めます。

次に、2つの表の見出しで、色の番号を名前に書き換えます。`[ ]` は残して、中だけを変えます。

```xml
<tr class="text-center text-[#316745] bg-[#E2EEDA]"> // [!code --]
<tr class="text-center text-[--ink] bg-[--main]"> // [!code ++]
  <th>料理</th><th>時間</th>
```

これで、見出しの色を変えるときは、`<var>` の値を直すだけになりました。シートがいくつに増えても、直す所は増えません。

## 見た目に名前を付ける {#step2}

見出しの `class` には、色のほかに `text-center` も書いています。このままでは、シートを足すたびに、この組み合わせを写すことになってしまいます。

そこで、クラスの組み合わせにも名前を付けます。組み合わせには、`<class>` を使います。タイトルの組み合わせにも、一緒に名前を付けましょう。

```xml
  <var name="--main" value="#E2EEDA"/>
  <class name="t-title" value="text-16 text-center"/> // [!code ++]
  <class name="t-head" value="text-center text-[--ink] bg-[--main]"/> // [!code ++]
</head>
```

| 名前 | 使う所 |
|---|---|
| `t-title` | シートのタイトル |
| `t-head` | 表の見出しの行 |

名前は自分で決めます。`text-center` のような、もとからあるクラスと見分けられるように、`t-` で始めました。`<class>` の中でも、`<var>` の名前を使えます。

次に、組み合わせを書いていた所を、名前に書き換えます。まず、「朝ごはん」のシートです。

```xml
<cell address="A1" colspan="2" class="text-16 text-center">朝ごはん</cell> // [!code --]
<cell address="A1" colspan="2" class="t-title">朝ごはん</cell> // [!code ++]
<table address="A3" class="border">
  <tr class="text-center text-[--ink] bg-[--main]"> // [!code --]
  <tr class="t-head"> // [!code ++]
    <th>料理</th><th>時間</th>
```

「夕ごはん」のシートも、同じように書き換えます。

```xml
<cell address="A1" colspan="2" class="text-16 text-center">夕ごはん</cell> // [!code --]
<cell address="A1" colspan="2" class="t-title">夕ごはん</cell> // [!code ++]
<table address="A3" class="border">
  <tr class="text-center text-[--ink] bg-[--main]"> // [!code --]
  <tr class="t-head"> // [!code ++]
    <th>料理</th><th>時間</th>
```

ブックを作ってみると、見た目は前と同じです。これで、シートを足すときは、短い名前を書くだけで、ほかのシートと同じ見た目になります。

## 遊んでみる {#play}

2つの色を、桜のような色に変えてみましょう。

```xml
<var name="--ink" value="#316745"/> // [!code --]
<var name="--main" value="#E2EEDA"/> // [!code --]
<var name="--ink" value="#9E3D3F"/> // [!code ++]
<var name="--main" value="#F1E2E0"/> // [!code ++]
```

ブックを作り直すと、2枚のシートの見出しの色が、一度に変わります。

詳しい書き方は、[`<var>`](/tags/var)と[`<class>`](/tags/class)を参照してください。

## 完成したコード {#full}

```xml
<!-- 献立.xml -->
<book>
  <head>
    <var name="--ink" value="#316745"/>
    <var name="--main" value="#E2EEDA"/>
    <class name="t-title" value="text-16 text-center"/>
    <class name="t-head" value="text-center text-[--ink] bg-[--main]"/>
  </head>
  <sheet name="朝ごはん">
    <cell address="A1" colspan="2" class="t-title">朝ごはん</cell>
    <table address="A3" class="border">
      <tr class="t-head">
        <th>料理</th><th>時間</th>
      </tr>
      <tr><td>おにぎり</td><td>10分</td></tr>
      <tr><td>味噌汁</td><td>15分</td></tr>
    </table>
  </sheet>
  <sheet name="夕ごはん">
    <cell address="A1" colspan="2" class="t-title">夕ごはん</cell>
    <table address="A3" class="border">
      <tr class="t-head">
        <th>料理</th><th>時間</th>
      </tr>
      <tr><td>カレー</td><td>40分</td></tr>
      <tr><td>サラダ</td><td>10分</td></tr>
    </table>
  </sheet>
</book>
```
