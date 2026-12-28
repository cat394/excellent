# 条件付き書式（condition）

セルの値によって、見た目を変えます。Excel の「条件付き書式」と同じもので、できたブックで値を書き換えると、見た目も変わります。

条件は、`<head>` の中に `<condition>` で書きます。書けるのは、次の2か所です。

- `<book>` のすぐ下の `<head>`：ブック全体で使えます。
- `<component>` のすぐ下の `<head>`：その[コンポーネント](/components)の中だけで使えます（[書き方](#component)）。

使うセルには、`condition="条件の名前"` と書きます。次は、`<book>` に書いた例です。

```xml
<!-- テスト結果.xml -->
<book>
  <head>
    <class name="safe" value="text-[#006100] bg-[#C6EFCE]" />
    <class name="error" value="text-[#9C0006] bg-[#FFC7CE]" />
    <condition name="result">
      <highlight match="OK" class="safe" />
      <highlight match="NG*" class="error" />
    </condition>
    <condition name="rate">
      <highlight min="0.9" class="safe" />
      <highlight max="0.5" class="error" />
    </condition>
  </head>
  <sheet name="テスト結果">
    <table address="A1" class="border">
      <tr class="font-bold"><th>項目</th><th>結果</th><th>達成率</th></tr>
      <tr>
        <td>印刷</td>
        <td condition="result">OK</td>
        <td type="number" format="0%" condition="rate">0.95</td>
      </tr>
      <tr>
        <td>検索</td>
        <td condition="result">NG（再試験）</td>
        <td type="number" format="0%" condition="rate">0.4</td>
      </tr>
    </table>
  </sheet>
</book>
```

`<condition>` の中に、`<highlight>` を並べます。`<highlight>` には、いつ変えるかと、どんな見た目にするか（`class`）を書きます。

「OK」と95%は緑、「NG（再試験）」と40%は赤になります。B3 を `OK` に書き換えると、赤から緑に変わります。

`condition` を書けるのは、`<cell>`、`<th>`、`<td>` です。`rule` と一緒に書けます。

## いつ変えるか {#when}

`<highlight>` には、次の3つのうち、1つを書きます。

| 書くもの | 調べること |
|---|---|
| `match` | 文字や数が合うか |
| `min` と `max` | 数がその間にあるか |
| `formula-r1c1` | 式が成り立つか |

### 文字で決める（match） {#match}

| 書き方 | 変わるとき | Excel の設定 |
|---|---|---|
| `match="OK"` | OK と等しい | 次の値に等しい |
| `match="*OK*"` | OK を含む | 次の値を含む |
| `match="OK*"` | OK で始まる | 次の値で始まる |
| `match="*OK"` | OK で終わる | 次の値で終わる |

- `*` は、前と後ろだけに書けます。`A*B` は書けません。
- 大文字と小文字は区別しません。`match="OK"` は `ok` にも合います。Excel の決まりです。
- 数だけを書くと、数として比べます。`match="100"` は、数値の 100 に合います。`1,000` のように、数でない文字が入っていれば、文字として比べます。

### 数で決める（min と max） {#range}

| 書き方 | 変わるとき | Excel の設定 |
|---|---|---|
| `min="80"` | 80 以上 | 次の値以上 |
| `max="20"` | 20 以下 | 次の値以下 |
| `min="0" max="100"` | 0 から 100 の間（0 と 100 も入る） | 次の値の間 |

### 式で決める（formula-r1c1） {#formula}

ほかのセルを見て決めるときは、Excel の式を書きます。結果が TRUE のとき、見た目が変わります。Excel の「数式を使用して、書式設定するセルを決定」と同じです。

番地は、[R1C1 形式](/xml/formula#r1c1)で書きます。

| 番地 | 指すセル |
|---|---|
| `RC` | 自分のセル |
| `RC4` | 同じ行の、4列目（D列） |
| `R4C` | 4行目の、同じ列 |

次は、期限（D列）を過ぎていて、状態（E列）が「完了」でない行を赤くする条件です。行の全部のセルに `condition="overdue"` を付けると、行ごと赤くなります。

```xml
<condition name="overdue">
  <highlight formula-r1c1='=AND(TODAY()>RC4,NOT(RC5="完了"))' class="error" />
</condition>
```

式は、XML の属性の中に書くので、次のように直して書きます。

| 書けないもの | 代わりの書き方 |
|---|---|
| `<` | 左右を入れ替えて `>` で書く。`RC4<TODAY()` は `TODAY()>RC4` |
| `<>` | `NOT(… = …)` で書く。`RC5<>"完了"` は `NOT(RC5="完了")` |
| `"` | 属性を `'` で囲む。または `&quot;` と書く |

`=$D5<TODAY()` のような A1 形式の番地は書けません。A1 形式は、条件を付けた範囲の左上から見た番地になります。その左上がどこになるかは、テンプレートからは分からないためです。

日付に合わせて色を塗る例は、[ガントチャート](/template/functions#gantt)にあります。

## どんな見た目にするか（class） {#class}

使えるのは、Excel の条件付き書式で変えられるものだけです。

| 変えるもの | クラス |
|---|---|
| 背景の色 | `bg-[…]` |
| 文字の色 | `text-[#…]` |
| 太字・斜体 | `font-bold`、`italic`、`font-normal`、`not-italic` |
| 線 | `underline`、`line-through`、`no-underline` |

[`<class>` と `<var>`](/xml/class#alias) で付けた名前も使えます。

## 2つ以上に当てはまるとき {#order}

先に書いた `<highlight>` を優先します。

背景の色のように、同じものを変えようとしているときは、先に書いたほうを使います。背景の色と太字のように、違うものなら両方が付きます。

Excel の「ルールの管理」でも、書いた順に上から並びます。「条件を満たす場合は停止」は付きません。同じシートで同じ `condition` を付けたセルは、1つのルールにまとまります。

## `{{#if}}` との違い {#if}

| | いつ決まるか |
|---|---|
| [`{{#if}}`](/template/#if) | ブックを作るとき |
| `<condition>` | できたブックで、値を変えるたび |

ブックを配った後に人が書き換える値には、`<condition>` を使います。

## 条件を YAML に書く {#yaml}

`<highlight>` にも、YAML の値を入れられます。

```xml
<condition name="result">
  {{#each marks as m}}<highlight match="{{ m }}" class="safe" />{{/each}}
</condition>
```

## コンポーネントで使う {#component}

`<component>` のすぐ下の `<head>` に、同じように書きます。

```xml
<!-- components/result-row.xml -->
<component>
  <head>
    <condition name="result">
      <highlight match="OK" class="bg-[#C6EFCE]" />
    </condition>
  </head>
  <tr>
    <td>{{ name }}</td>
    <td condition="result">{{ result }}</td>
  </tr>
</component>
```

- 条件を使えるのは、このコンポーネントの中だけです。
- `<book>` に同じ名前の条件があれば、コンポーネントのほうを使います。
- `<highlight>` の `class` には、そのコンポーネントの `<class>` と `<var>` を使えます。

「XMLを作る」で保存した XML では、コンポーネントの条件は `<book>` の `<head>` に移り、`result@1` のような番号の付いた名前になります。

## うまくいかないとき {#log}

次のときは、その `<highlight>` や `condition` を使わずにブックを作り、「ログ」シートに残します。

- `<highlight>` の書き方に誤りがある
- 使えないクラスを書いた（ほかのクラスは付きます）
- `=SUM(` のように、Excel が受け付けない式を書いた
- `<head>` にない名前を、`condition` に書いた
