# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。YAMLの値をテンプレートに埋め込んで、同じ形の帳票を何枚も作れます。

**目次**　[使い方](#使い方) ・ [XMLの書き方](#xmlの書き方) ・ [テンプレートとYAML](#テンプレートとyaml) ・ [コンポーネント](#コンポーネントimport) ・ [開発](#開発) ・ [注意点](#注意点) ・ [謝辞](#謝辞) ・ [変更履歴](CHANGELOG.md)

---

## 使い方

1. [最新のリリース](https://github.com/cat394/excellent/releases/latest)の `excellent-バージョン.zip`（例: `excellent-5.0.0.zip`）をダウンロードして展開し、`excellent.xlsm` を開いてマクロを有効にします。
2. VBE(Alt+F11)の「ファイル → ファイルのインポート」で、`src` の4つの `.bas`（`Common`、`XmlToBook`、`YamlTemplate`、`Main`）を取り込み、上書き保存します。
3. ボタンを押して、XMLかYAMLのファイルを選びます。すぐに試せる例は [`examples`](examples) にあります。

| ボタン（マクロ） | すること |
|---|---|
| ブックを作る（`CreateBook`） | 選んだファイルと同じフォルダーに、同じ名前の `.xlsx` を作ります |
| XMLを作る（`CreateXml`） | ブックは作らず、値を埋め込んだXMLを `名前.rendered.xml` に保存します |

> [!NOTE]
> エラーや警告は「ログ」シートに残ります。書き方の誤りは中止し、値や見た目の誤りはログに残して続けます。

> [!TIP]
> 新しいバージョンにするときや `.bas` を直したときは、VBEで古いモジュールを削除してから取り込み直します。変わったことは[変更履歴](CHANGELOG.md)にあります。

> [!WARNING]
> 当マクロをダウンロードして利用する際は[最新のリリース](https://github.com/cat394/excellent/releases/latest)から `excellent-バージョン.zip` をダウンロードするか、`git clone` を利用してください。<br>
> zipファイルはリンク先のページ下部にあります。<br>
> 「Source code」や、緑の「Code」ボタンの「Download ZIP」は使わないでください。VBEで取り込むと文字化けする `.bas` が含まれています。

> [!TIP]
> VS Code を使うなら、[`editors/vscode`](editors/vscode) の拡張機能で、テンプレートの `{{ }}` を色分けできます。入れ方は、そのフォルダーの README にあります。

---

## XMLの書き方

```xml
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="14"/>    <!-- 列の幅(文字数)。0で非表示 -->
      <row address="1" height="24"/>      <!-- 行の高さ(ポイント) -->
      <freeze address="A2"/>              <!-- ウィンドウ枠の固定（1行目） -->
    </head>
    <cell address="A1" colspan="3" class="font-bold">御見積書</cell>
    <table address="A3" class="border">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number" format="#,##0">1200</td></tr>
    </table>
    <img address="E1" src="logo.png" width="3"/>
  </sheet>
</book>
```

| タグ | 属性 | 説明 |
|---|---|---|
| `<sheet>` | `name`(必須), `class` | シート。`class` に書けるのは、シート見出しの色の `tab-[#C00000]` だけです |
| `<head><column>` / `<row>` | `address`, `width` / `height` | 列の幅（文字数）・行の高さ（ポイント）。Excel の「列の幅」「行の高さ」に出る数値です |
| `<head><freeze>` | `address` | そのセルより上と左を固定 |
| `<head><print>` | `area`, `orientation`, `paper`, `scale`, `fit-width`, `fit-height`, `title-rows`, `title-columns`, `center`, `margin-…` | 印刷の設定。中に `<header>` / `<footer>` を書けます（[印刷の設定](#印刷の設定print)） |
| `<cell>` | `address`, `colspan`, `rowspan`, `type`, `format`, `class`, `rule`, `condition`, `link`, `name` | 1つのセル。`<br/>` で改行、`<span>` で[文字の一部の書式](#文字の一部の書式span) |
| `<table>` / `<tr>` | `address` / `class` | 表。`address` は左上のセル。中に `<tr>` を直接書きます |
| `<th>` / `<td>` | `colspan`, `rowspan`, `type`, `format`, `class`, `rule`, `condition`, `link`, `name` | 表のセル |
| `<img>` | `address`, `src`(必須), `width`, `height` | 画像。幅と高さは cm（「図の書式設定」の「サイズ」に出る数値）。片方だけ書くと縦横比を保ちます |

**結合**は HTML と同じく `colspan` と `rowspan` で書きます。表の中では、広がった分だけ後ろのセルがずれます。結合せずに範囲へ罫線を付けるときは、空のセルの表（`<tr><td/><td/></tr>`）を使います。

**type**: なし（自動。`=` で始まっても文字列）、`text`、`number`、`date`、`formula`（英語版の書き方 `=SUM(A1:A3)`）、`formula-r1c1`（R1C1 形式の式 `=RC[-3]*RC[-1]`。英語版の書き方）

**format**: Excelの「ユーザー定義」の表示形式（`#,##0`、`0.0%`、`yyyy年m月d日`）。`"` を含むときは `format='#,##0"円"'` と書きます。

**link**: セル全体に付くリンク。URL（`https://example.com`）、メール（`mailto:info@example.com`）、ブックの中の場所（`#'シート名'!A1`）を書きます。空ならリンクを付けません。

### 表の下に置く（address="A+2"）

行数が変わる表の下にセルや表を置くときは、行の番号の代わりに `+` と数を書きます。

```xml
<table address="A3">…</table>          <!-- 何行になるか分からない -->
<cell address="A+1">合計</cell>         <!-- すぐ下 -->
<table address="A+2">…</table>         <!-- 1行空けて、その下 -->
```

- 先に書いた `<cell>` と `<table>` の、一番下の行から数えます。後に書いたものと画像は数えません。
- 見るのは、置くものが広がる列だけです（3列の表を `A+2` に置くなら A〜C列）。何も書いていない列では、`A+1` は A1 です。
- 横に並べたいものは、1つの表にまとめると行がそろいます。
- `<cell>` と `<table>` で使えます。`<row>`、`<freeze>`、`<img>` では使えません。

### class

| クラス | 効果 |
|---|---|
| `font-bold` / `italic` | 太字 / 斜体 |
| `underline` / `line-through` | 下線 / 取り消し線 |
| `font-normal` / `not-italic` / `no-underline` | 太字・斜体・下線にしない（表の行に付けたものを、セルで打ち消すときなど） |
| `font-[メイリオ]` | フォント名。スペースは `_` で書きます（`font-[Yu_Gothic_UI]`） |
| `text-left` / `text-center` / `text-right` | 横の位置 |
| `align-top` / `align-middle` / `align-bottom` | 縦の位置 |
| `wrap` | 折り返して全体を表示 |
| `shrink` | 縮小して全体を表示 |
| `bg-[#DDEBF7]` / `text-[#1F4E79]` | 背景色 / 文字の色 |
| `text-11` | 文字の大きさ（ポイント。Excel の「フォント サイズ」に出る数値）。`text-10.5` のように小数も書けます |
| `h-45` / `w-20` | 行の高さ（ポイント）/ 列の幅（文字数）。`<row height>`・`<column width>` と同じ数です |
| `border` / `border-outer` | 格子 / 外枠だけ |
| `border-t` / `-b` / `-l` / `-r` | 上・下・左・右だけ |
| `border-medium` / `border-thick` | 中くらい / 太い線 |
| `border-dashed` / `-dotted` / `-double` | 破線・点線・二重線 |
| `border-[#C00000]` / `border-none` | 線の色 / 線を消す |
| `break-before-page` | その行の前で改ページ（Excel の「改ページの挿入」） |
| `tab-[#C00000]` | シート見出しの色（`<sheet>` に書く） |

- 表では「表 → 行 → セル」の順に付け、内側が優先です。
- 罫線は書いた順に付けます。太さ・種類・色は、直前の位置（`border`、`border-t` など）に付きます。`class="border border-outer border-medium"` は、細い格子を引いて外枠だけを太くします。
- 数のクラス（`text-`、`h-`、`w-`）には、単位を書きません。
- `h-` と `w-` は、セルではなく、そのセルがある行と列に付きます。
  - 結合したセルでは、広がるそれぞれの行・列に付きます。`<table>` に書くと、表の全部の行・列に付きます。
  - 行の番号や列の文字が分からないところ（`{{#each}}` で増える行や列、`address="A+2"` で置いた表）でも使えます。
  - 同じ行や列に、高さや幅が2つあるときは、大きいほうを使います。`<head>` の `<row>` と `<column>` も数に入れます。
  - 列の幅は、同じ列にある、ほかの表にも効きます。
- `break-before-page` は、そのセルや表の一番上の行の前で改ページします。
  - `<tr>` なら、その行の前です。`<table>` なら表の一番上の行の前だけで、表の中には入りません。
  - 行の番号が分からないところでも使えます。`{{#each}}` の中の `<table address="A+2" class="break-before-page">` は、繰り返すそれぞれの表の前で改ページします（1つ目の表の前にも入ります）。
  - 1行目に付けても、何もしません。
- `tab-[…]` は、`<sheet>` の `class` に書きます（`<sheet name="参照資料" class="tab-[#A6A6A6]">`）。`<class>` の別名と `[--名前]` の変数も使えます。`<sheet>` に、ほかのクラスは書けません（ログに残します）。

### 文字の一部の書式（span）

セルの文字の一部だけ、色や太さを変えるときは、HTML と同じように `<span class="…">` で囲みます。

```xml
<cell address="A1">締切は<span class="text-[#C00000] font-bold">12月25日</span>です</cell>
```

- 使えるのは文字のクラス（太字、斜体、下線、取り消し線、フォント名、文字の色と大きさ）です。背景色、罫線、位置はセルに付けます。別名と変数も使えます。
- セルのクラスより `<span>` を優先します。
- 文字のセルだけで使えます。数値、日付、数式のセルは、Excel が文字の一部の書式に対応していません。数字だけの文字に付けるときは、セルに `type="text"` を書きます。
- `<span>` の前後の空白や改行は、HTML と同じようにスペース1つになります。

### クラスの別名（class）と変数（var）

`<book>` の `<head>` に書くと、全体で使えます。

```xml
<book>
  <head>
    <var name="--brand" value="#1F4E79" />
    <class name="t-head" value="font-bold bg-[#DDEBF7] border border-[--brand]" />
    <class name="color-red" value="text-[#C00000]" />
  </head>
  …
  <th class="t-head">品名</th>
  <td class="color-{{ item.color }}">…</td>   <!-- 値から別名を作る -->
```

- `<class>` はクラスの組み合わせに名前を付けます。`class="t-head border"` のように並べると、後ろが優先です。
- `<var>` の名前は `--` で始めます。`bg-[--名前]`、`text-[--名前]`、`border-[--名前]`、`h-[--名前]`、`w-[--名前]` と書いて使います。文字の大きさ・高さ・幅の変数は、単位を書かずに数だけにします（`<var name="--big" value="18" />`）。
- 定義していない名前を使ったときは、ログに残します。
- コンポーネントで、使う人が値を変えられる変数にするときは `default` を書きます（[テーマの色を変えられるようにする](#テーマの色を変えられるようにするvar-の-default)）。

### 入力規則（rule）

`<book>` の `<head>` に、Excel の「データの入力規則」を `<rule>` で定義します。セルには `rule="名前"` で付けます。

```xml
<book>
  <head>
    <rule name="status" type="list">
      <option>未着手</option>
      <option>対応中</option>
      <option>完了</option>
    </rule>
    <rule name="percent" type="number" min="0" max="100" />
    <rule name="due" type="date" min="2026-01-01" />
  </head>
  …
  <td rule="status">未着手</td>
  <td rule="percent" type="number">50</td>
```

| type | 書き方 | 入れられる値 |
|---|---|---|
| `list` | 子に `<option>` を並べる | `<option>` のどれか。セルを選ぶと ▼ から選べます |
| `number` | `min`、`max` | その間の数値。片方だけ書くと、`min` 以上か `max` 以下 |
| `date` | `min`、`max`（`2026-01-01`） | その間の日付。片方だけ書くと、`min` 以降か `max` 以前 |

- 合わない値を入れたときにどうするかは、`alert` で決めます（Excel の「エラー メッセージ」）。書かなければ、Excel の初期設定と同じ `stop` です。

  | alert | 合わない値を入れたとき |
  |---|---|
  | `stop`（書かないとき） | 入れられない（停止） |
  | `warn` | 「続けますか？」と聞かれ、「はい」で入れられる（注意） |
  | `info` | 知らせが出て、そのまま入れられる（情報） |
  | `none` | 何も言われずに入れられる。リストは ▼ から選べる候補になるだけ |

- 空のセルは、どの `alert` でも入れられます（Excel の「空白を無視する」がオン）。
- `<option>` にはスペースを含められます。カンマは使えません（Excel の「元の値」と同じく、カンマでつないで渡すため）。つないだ長さは255文字までです。
- YAML のリストから選ぶ項目を作れます（`{{#each statuses as s}}<option>{{ s }}</option>{{/each}}`）。
- `rule` は `<cell>`、`<th>`、`<td>` に書きます。
- コンポーネントの `<head>` にも書けます。そのコンポーネントの中だけで使え、`<book>` の同じ名前より優先されます（`<class>` と同じです）。`<option>` には、属性で渡した値を埋め込めます。
- コンポーネントの `<rule>` は、`名前@番号` の名前にして `<book>` のすぐ後ろの `<head>` に足します。「XMLを作る」で保存したXMLでは、この名前になっています。
- 書き方に誤りがある `<rule>` は使わずに、ログに残します。定義していない名前を使ったときも、ログに残します。

### 条件付き書式（condition）

セルの値によって、色や太さを変えます。`<book>` の `<head>` に、Excel の「条件付き書式」を `<condition>` で定義します。中に `<highlight>`（Excel の「セルの強調表示ルール」）を並べ、セルには `condition="名前"` で付けます。

```xml
<book>
  <head>
    <class name="safe" value="text-[#006100] bg-[#C6EFCE]" />
    <class name="error" value="text-[#9C0006] bg-[#FFC7CE]" />
    <condition name="result">
      <highlight match="OK" class="safe" />
      <highlight match="NG*" class="error" />            <!-- NG、NG（再試験）など -->
    </condition>
    <condition name="rate">
      <highlight min="0.9" class="safe" />               <!-- 90% 以上 -->
      <highlight min="0.5" max="0.9" class="bg-[#FFEB9C]" />
      <highlight max="0.5" class="error" />              <!-- 50% 以下 -->
    </condition>
  </head>
  …
  <td rule="status" condition="result">OK</td>
  <td type="number" format="0%" condition="rate">0.75</td>
```

`{{#if}}` で付けた色は、ブックを作ったときに決まります。条件付き書式は、ブックで値を変えると色も変わります。

`<highlight>` には、`match`、`min` と `max`、`formula-r1c1` のうち、1つを書きます。

| 書き方 | 色が変わるとき | Excel の設定 |
|---|---|---|
| `match="OK"` | OK と等しい | セルの値 ＝ 次の値に等しい |
| `match="*OK*"` | OK を含む | 特定の文字列 ＝ 次の値を含む |
| `match="OK*"` | OK で始まる | 特定の文字列 ＝ 次の値で始まる |
| `match="*OK"` | OK で終わる | 特定の文字列 ＝ 次の値で終わる |
| `min="80"` | 80 以上 | セルの値 ＝ 次の値以上 |
| `max="20"` | 20 以下 | セルの値 ＝ 次の値以下 |
| `min="0" max="100"` | 0 から 100 の間（0 と 100 を含む） | セルの値 ＝ 次の値の間 |
| `formula-r1c1="=TODAY()>RC"` | 式が TRUE になる | 数式を使用して、書式設定するセルを決定 |

- `*` は、前と後ろだけに書けます（`A*B` は書けません）。
- `formula-r1c1` の式は、セルの `type="formula-r1c1"` と同じ R1C1 形式で書き、そのまま Excel に渡します。`RC` は色を付けるセル自身、`RC4` は同じ行の4列目（D列）、`R4C` は4行目の同じ列です。同じ `condition` を付けたセルは、それぞれ自分のセルから見て式を計算します。

  ```xml
  <!-- 期限（D列）を過ぎて、状態（E列）が完了でない行を、行ごと赤くする。行の全部のセルに condition="overdue" を付ける -->
  <condition name="overdue">
    <highlight formula-r1c1='=AND(TODAY()>RC4,NOT(RC5="完了"))' class="error" />
  </condition>
  <!-- ガントチャート: 4行目の日付が、開始日（B列）から終了日（C列）の間なら塗る -->
  <condition name="period">
    <highlight formula-r1c1="=AND(R4C>=RC2,RC3>=R4C)" class="bg-[#9BC2E6]" />
  </condition>
  ```

- XML の属性には `<` を書けません。比べる向きを変えて `>` で書いてください（`RC4<TODAY()` は `TODAY()>RC4`、`RC5<>"完了"` は `NOT(RC5="完了")`）。式に `"` を書くときは、属性を `'` で囲むか、`&quot;` と書きます。
- A1 形式（`=$D5<TODAY()`）は書けません。A1 形式の番地は、条件を付けた範囲の左上から見た番地になり、excellent がまとめた範囲の左上はテンプレートからは分からないためです。
- Excel が受け付けない式（`=SUM(` など）は、条件を付けずに「Excelが受け付けない式です」とログに残します。
- `match` に数だけを書くと、数として比べます（`match="100"` は、数値の 100 のセル）。`1,000` のように数以外の文字を含むときは、文字として比べます。
- 大文字と小文字は区別しません（`match="OK"` は `ok` にも当たります。Excel の決まりです）。
- `class` で使えるのは、Excel の条件付き書式で変えられるものだけです: `bg-[…]`、`text-[#…]`（文字の色）、`font-bold`、`italic`、`underline`、`line-through`、`font-normal`、`not-italic`、`no-underline`。`<class>` の別名と `[--名前]` の変数も使えます。
- `<highlight>` は、書いた順に優先します（Excel の「ルールの管理」で上）。当てはまるものが2つ以上あると書式を重ね、ぶつかる所（背景色など）は上のものを使います。「条件を満たす場合は停止」はオフです。
- 同じシートで同じ `condition` を付けたセルは、まとめて1つのルールにします。
- `<highlight>` には、YAML の値を埋め込めます（`{{#each marks as m}}<highlight match="{{ m }}" class="safe" />{{/each}}`）。
- `condition` は `<cell>`、`<th>`、`<td>` に書きます。`rule` と一緒に書けます。
- コンポーネントの `<head>` にも書けます。決まりは `<rule>` と同じです（`名前@番号` の名前にして `<book>` の `<head>` に足します）。`<highlight>` の `class` には、そのコンポーネントの `<class>` と `<var>` を使えます。
- 書き方に誤りがある `<highlight>` と、使えないクラスは使わずに、ログに残します。定義していない名前を使ったときも、ログに残します。

### セルの名前（name）

`name` は、Excel の**名前ボックス**（数式バーの左の、ふだんは `F19` と出ている欄）でセルに付ける名前と同じです。名前を付けたセルは、式から名前で指せます。表の下にあって行の番号が決まらない合計のセルも、行を数えずに指せます。

```xml
<tr><td>御請求金額</td><td type="formula">=total</td></tr>          <!-- 下にある合計を指す -->
…
<tr><td>合計</td><td type="formula" name="total">=SUM(R[-3]C:R[-1]C)</td></tr>
```

- 式はそのまま Excel に渡します。`=total` は Excel の名前を使ったふつうの式で、Excel で開いても `=total` と表示されます。
- 名前は、そのシートの名前として付けます（「数式」タブの「名前の管理」の「範囲」がそのシートになります）。別のシートからは、`='作業一覧'!total_hours` のように、シート名を付けて指します。
- 別のシートには、同じ名前を付けられます。同じシートで同じ名前を2回付けると、2回目は付けずにログに残します。同じコンポーネントを1枚のシートで2回使うときは、名前を引数で渡してください（`<items-totals total_name="option_total" />`）。
- 結合したセルは、値のある左上のセルに名前を付けます。
- 名前は、シートの最後に付けます。上のセルの式から、下のセルの名前を指せます。
- 名前の決まりは Excel のものです。番地と同じ名前（`tax1`）、`R` と `C`、`-` を含む名前（`sub-total` ではなく `sub_total`）は使えず、ログに残します。
- Excel の関数と同じ名前（`base`、`price`、`sum` など）は付けないでください。名前は付きますが、式の `=base*2` が関数の名前として読まれて `#VALUE!` になり、ログには残りません。`unit_price` のように、`_` でつないだ名前にすると、ぶつかりません。
- `name` は `<cell>`、`<th>`、`<td>` に書きます。コンポーネントの中の名前も、そのまま使います（`<rule>` のように付け直しません）。

### 印刷の設定（print）

シートの `<head>` に書くと、Excel の「ページ設定」を設定します。書いていない属性は、Excel の初期設定のままです。

```xml
<sheet name="明細">
  <head>
    <print area="A1:F40" orientation="landscape" paper="a4" fit-width="1" title-rows="1:3" center="horizontal" />
  </head>
  …
</sheet>
```

| 属性 | 値 | Excel の「ページ設定」 |
|---|---|---|
| `area` | `A1:F40` | シート → 印刷範囲 |
| `orientation` | `portrait`（縦）/ `landscape`（横） | ページ → 印刷の向き |
| `paper` | `a3` / `a4` / `a5` / `b4` / `b5` / `letter` / `legal` | ページ → 用紙サイズ（`b4` / `b5` は JIS） |
| `scale` | `10` から `400`（%） | ページ → 拡大/縮小 |
| `fit-width` / `fit-height` | ページ数（`1` から） | ページ → 次のページ数に合わせて印刷（横 × 縦）。片方だけ書くと、もう一方は自動 |
| `title-rows` / `title-columns` | `1:3` / `A:B` | シート → タイトル行・タイトル列 |
| `margin-top` / `margin-bottom` / `margin-left` / `margin-right` | cm | 余白 → 上・下・左・右 |
| `margin-header` / `margin-footer` | cm | 余白 → ヘッダー・フッター（紙の端からの位置） |
| `center` | `horizontal` / `vertical`（両方はスペースで区切る） | 余白 → ページ中央（水平・垂直） |

**ヘッダーとフッター**は、`<print>` の中に `<header>` と `<footer>` を書き、その中に `<left>`、`<center>`、`<right>`（Excel の「ヘッダーの編集」の左側・中央部・右側）を書きます。書いていない場所は空のままです。

```xml
<print fit-width="1">
  <header>
    <left>株式会社A</left>
    <right><printdate/></right>
  </header>
  <footer>
    <center><pagenumber/> / <pagecount/> ページ</center>
  </footer>
</print>
```

| タグ | 入るもの（Excel の記号） |
|---|---|
| `<pagenumber/>` | ページ番号（`&P`） |
| `<pagecount/>` | 総ページ数（`&N`） |
| `<printdate/>` / `<printtime/>` | 印刷した日付・時刻（`&D` / `&T`） |
| `<filename/>` / `<filepath/>` | ファイル名・ファイルの場所（`&F` / `&Z`） |
| `<sheetname/>` | シート名（`&A`） |

- 文字の `&` は `&amp;` と書きます（XML の決まり）。Excel の記号にはならず、そのまま `&` が出ます。
- タグとタグの間のスペースは、`&#160;` で書きます（`<printdate/>&#160;<printtime/>`）。スペースだけの文字は、XML を読むときに字下げとみなされて消えるためです。`<pagenumber/> / <pagecount/>` のように、ほかの文字と一緒なら、スペースもそのまま残ります。

- `scale` と `fit-width` / `fit-height` は、どちらか一方だけ書けます。
- よく使う形: 一覧表は `fit-width="1"`（列を横1ページに収め、行は次のページへ続く）、見積書は `fit-width="1" fit-height="1"`（1ページに収める）。
- 値に誤りがあるときや、プリンターが対応していない用紙のときは、ログに残し、その `<print>` の設定はしません。

---

## テンプレートとYAML

YAMLの `template` に書いたXMLに、値を埋め込んでからブックにします。ブックの名前はYAMLと同じになります（`見積書_A社.yaml` → `見積書_A社.xlsx`）。

```yaml
# 見積書_A社.yaml
template: 見積書.xml
customer: 株式会社A
note: 納期は受注後2週間
items:
  - name: 部品A
    price: 1200
    qty: 3
  - name: 部品B
    price: 800
    qty: 5
```

この節の例は、このYAMLを使います。

- YAMLに書けるのは `キー: 値`、`- キー: 値` か `- 値` を並べたリスト、字下げした `キー: 値` のまとまり、`# コメント`、`"…"` か `'…'` で囲んだ値だけです。`[a, b]` や `{a: 1}` の形は使えません。
- 字下げの深さで入れ子になります。同じまとまりのキーは同じ深さにそろえます。ずれているときは「字下げが不正です」と出して中止します。

  ```yaml
  customer:          # 字下げしたキーは、まとまり（{{ customer.name }}）
    name: 株式会社A
    tel: 03-1234-5678
  items:
    - name: 部品A
      tags:          # 項目の中のリスト（{{#each item.tags as tag}}）
        - 赤
        - 青
      size:          # 項目の中のまとまり（{{ item.size.w }}）
        w: 10
        h: 20
  ```

- 複数行の値は `|-` の下に、キーより深く字下げして書きます。改行はそのまま値になり、`#` もコメントになりません。`|` や `>` など、ほかの書き方は使えません。

  ```yaml
  note: |-
    納期は受注後2週間です。
    送料は別途かかります。
  ```

- 字下げは半角スペースで書きます。タブを使うと中止します（値の中のタブは、そのまま値になります）。
- 値の前後のスペースとタブは取り除きます。スペースかタブの後ろの `#` から後ろはコメントです。前後の空白や ` #` を値に含めたいときは、引用符で囲みます。
- 先頭に `---`（文書の始まりの印）を書いてもかまいません。1つのファイルに書ける文書は1つだけです。
- 値に `: ` や ` #` を含むときは、`"…"` か `'…'` で囲みます（`note: "注意: 税込"`）。
- 引用符の中は、書いたとおりの文字になります。ただし `"…"` の中の `\"` だけは `"` になります（`note: "彼は \"it's OK\" と言った"`）。ほかの `\` はそのままなので、`"C:\new\file"` もそのまま読めます。
- `\` で終わる値（`C:\work\`）は、`"…"` で囲むと最後の `\"` が `"` になってしまうので、引用符で囲まないか、`'…'` で囲みます。
- 値は文字列として読むので、数値にしたいセルには `type="number"` を付けます。
- `{{` `}}` の内側には、スペースを入れても入れなくてもかまいません。
- `<!-- -->` のコメントは、埋め込む前に取り除きます。

### 値を入れる `{{ 名前 }}`

```xml
<cell address="A1">{{ customer }} 御中</cell>       <!-- 株式会社A 御中 -->
<cell address="A2">全 {{ items.length }} 件</cell>   <!-- 全 2 件 -->
```

- `{{ customer.name }}` のように `.` でつないで、まとまりの中の値を使います。`.` はいくつでもつなげます（`{{ item.size.w }}`）。
- `{{ リスト.length }}` はリストの件数です。
- `&` や `<` は自動でエスケープします。
- 値がないときは空にして、ログに残します。

### 繰り返す `{{#each}}`

```xml
<table address="A3">
  <tr><th>No</th><th>品名</th><th>単価</th></tr>
  {{#each items as item, i}}
  <tr><td type="number">{{ i + 1 }}</td><td>{{ item.name }}</td><td type="number">{{ item.price }}</td></tr>
  {{/each}}
</table>
```

| No | 品名 | 単価 |
|---|---|---|
| 1 | 部品A | 1200 |
| 2 | 部品B | 800 |

- `as item` で付けた名前で、`{{ item.キー }}` と項目の値を使います。
- `, i` は繰り返しの番号（0から）です。要らなければ `{{#each items as item}}` と書きます。
- 入れ子にするときは、外側と別の名前を付けます。

> [!TIP]
> **繰り返しの中のExcelの式**
>
> 繰り返す行の番地は決まっていないので、`=B4*C4` のようには書けません。`type="formula-r1c1"` で、自分のセルから何行・何列離れているかで書きます。
>
> ```xml
> <td type="formula-r1c1">=RC[-2]*RC[-1]</td>         <!-- 同じ行の、2つ左×1つ左 -->
> <td type="formula-r1c1">=SUM(R[-3]C:R[-1]C)</td>    <!-- 同じ列の、3つ上から1つ上まで -->
> ```
>
> `R` は行、`C` は列で、`[ ]` の中が離れている数（上と左はマイナス）です。`[ ]` を書かないと同じ行・同じ列、`R1C1` のように数だけ書くと決まった番地（`$A$1`）になります。Excel で開くと、ふつうの式（`=B4*C4`）で表示されます。
>
> `=B4*C4` のような A1 形式の番地は書けません。`#NAME?` になるか、別のセルを指します（`C4` は R1C1 では「4列目」と読まれます）。

#### 決まった回数だけ繰り返す

リストの代わりに数を書くと、1からその数まで繰り返します。

```xml
{{#each 3 as n}}<tr><td>{{ n }}</td><td></td></tr>{{/each}}   <!-- n は 1、2、3 -->
```

- YAML の数（`{{#each rows as n}}`）や式も書けます。0以下のときは何も出しません。
- `{{#each 3 as n, i}}` と書くと、`i` はリストのときと同じ0からの番号です。

品物が少なくても、いつも10行の表にするときは、残りの数だけ空の行を足します。

```xml
{{#each items as item, i}}
<tr><td>{{ i + 1 }}</td><td>{{ item.name }}</td></tr>
{{/each}}
{{#each 10 - items.length as n}}
<tr><td>{{ items.length + n }}</td><td></td></tr>
{{/each}}
```

### 切り替える `{{#if}}`

```xml
<!-- 値があるときだけ出す -->
{{#if note}}<cell address="A10">備考: {{ note }}</cell>{{/if}}

<!-- あるときとないときで変える -->
{{#if note}}<cell address="A10">{{ note }}</cell>{{:else}}<cell address="A10">備考なし</cell>{{/if}}

<!-- 上から順に調べて、最初に合ったところだけを出す -->
{{#if item.price >= 1000}}<td class="bg-[#FFC7CE]">高い</td>
{{:else if item.price >= 500}}<td class="bg-[#FFEB9C]">ふつう</td>
{{:else}}<td>安い</td>
{{/if}}
```

- `{{:else if}}` は何個でも書けます。`{{:else if}}` と `{{:else}}` は省略できます。

> [!IMPORTANT]
> **「ない」とみなす値**
>
> `{{#if 名前}}` が成り立たないのは、次の4つだけです。
>
> - YAMLにない
> - 空（スペースだけも含む）
> - 空のリスト
> - `false`（`False`、`FALSE` も）
>
> `0`、`no`、`off`、`null`、`なし` は、文字があるので「ある」とみなします。数値は比べて書きます。
>
> ```xml
> {{#if discount}}…{{/if}}         <!-- discount: 0 でも出る -->
> {{#if discount > 0}}…{{/if}}     <!-- 0 のときは出ない -->
>
> {{#if items.length}}…{{/if}}     <!-- 件数が0でも出る（"0" は「ある」） -->
> {{#if items}}…{{/if}}            <!-- リストが空のときは出ない -->
> ```

### 式

`{{ }}` の中と `{{#if }}` の後ろには、計算や比べる式を書けます。

```xml
<td type="number">{{ i + 1 }}</td>                          <!-- No. を1から -->
<td type="number">{{ item.price * item.qty }}</td>          <!-- 3600、4000 -->
<cell address="A{{ items.length + 4 }}">備考</cell>          <!-- 表のすぐ下（A6）に置く -->
<tr class="stripe-{{ i % 2 }}">…</tr>                       <!-- 1行おきに stripe-0 と stripe-1 -->

{{#if customer == "株式会社A"}}<cell address="D1">特別価格</cell>{{/if}}
{{#if 1000 > item.price}}<td>お買い得</td>{{/if}}            <!-- price が 1000 より小さい -->
{{#if item.qty >= 10 and item.price >= 1000}}<td>大口</td>{{/if}}
{{#if status == "ng" or status == "hold"}}<td class="bg-[#FFC7CE]">要確認</td>{{/if}}
<td>{{ item.qty > 0 ? item.qty : '-' }}</td>                <!-- 0 のときは「-」 -->
```

| 書き方 | 説明 |
|---|---|
| `+` `-` `*` `/` `%` `( )` | 計算。`%` は余り（`i % 2 == 0` で偶数） |
| `==` `!=` `>` `>=` | 比べる。「小さい」は左右を入れ替えて書きます（`&lt;` も使えます） |
| `and` `or` | かつ・または。`and` を `or` より先に計算します。小文字で書きます |
| `条件 ? 値 : 値` | 条件が成り立てば `?` の後ろ、成り立たなければ `:` の後ろの値にします。`and` と `or` より後に計算します |
| `123` / `"文字"` / `'文字'` / `名前` | 値 |

- 数字でない値の計算と、0で割ったときは空にして、ログに残します。
- `and` と `or` は、左側で結果が決まれば右側を計算しません（`b != 0 and 10 / b > 1` は、`b` が0でもログに残りません）。
- `? :` の条件に名前だけを書いたときも、`{{#if 名前}}` と同じ決まりです。使わない方の値は計算しません。`: ` の後ろに、さらに `? :` を続けて書けます（`n == 1 ? 'a' : n == 2 ? 'b' : 'c'`）。
- `and` と `or` の両側に名前だけを書いたときは、`{{#if 名前}}` と同じ決まりで成り立つかを決めます（`{{#if note and urgent}}`）。リストは `items.length > 0` と書きます。
- 割り切れない割り算は、そのままの桁で入ります（`10 / 3` は `3.33333333333333`）。表示の桁は `format` で決めます。
- 名前にハイフンは使えません（`unit-price` ではなく `unit_price`）。`?` と `:` も使えません。
- ブックで数量を直したら金額も変わるようにしたいときは、Excelの式（`<td type="formula-r1c1">=RC[-2]*RC[-1]</td>`）で書きます。

> [!NOTE]
> **比べ方**
>
> 両方が数字なら数字として、どちらかが数字でなければ文字として比べます。
>
> - `"10" > "9"` は成り立ちます（数字として比べる）。
> - 文字は大文字と小文字を区別します（`"Total" == "total"` は成り立たない）。

> [!WARNING]
> **式の中の打ち間違いは、ログに残らない**
>
> `{{ customer }}` は値がないとログに残りますが、式の中のYAMLにない名前は、空として扱うだけです。`{{#if custmer == "株式会社A"}}` と書き間違えると、条件が黙って成り立たなくなります。YAMLの側の打ち間違いは、[値の宣言（param）](#値の宣言param)を書いておくと、ログで見つけられます。

### 名前を付けて使い回す `{{const}}`

同じ計算を何度も書くときは、結果に名前を付けます。JS の `const` と同じ形です。

```xml
{{const last = items.length + 13}}      <!-- 明細の最後の行 -->
<cell address="E{{ last + 1 }}">合計</cell>
<cell address="A{{ last + 3 }}">{{ note }}</cell>

{{#each items as item}}
{{const amount = item.price * item.qty}}
<tr><td>{{ item.name }}</td><td type="number">{{ amount }}</td><td type="number">{{ amount * 0.1 }}</td></tr>
{{/each}}
```

- 使えるのは、書いたところから、そのブロック（`{{#each}}`、`{{#if}}`、ファイル）の終わりまでです。`{{#each}}` の中では、1回ごとに計算し直します。
- `<sheet>` や `<table>` などのタグでは区切られません。シートごとに使うときは、別の名前を付けます。
- 値は後から変えられません。同じ名前をもう一度書くと中止します。
- 名前だけを書けば、リストやまとまりにも名前を付けられます（`{{const list = shop.items}}`）。
- 名前はファイルごとに別です。コンポーネントの中で同じ名前を使っても、お互いに影響しません。値を渡すときは属性を使います（`last="{{ last }}"`）。
- 色など、`class` の中で使う値には [`<var>`](#クラスの別名classと変数var) を使います。

### 値の宣言（param）

テンプレートの `<head>` に、YAMLに書く値を `<param>` で並べます。テンプレートを開けば、YAMLに何を書けばよいかが分かります。

```xml
<book>
  <head>
    <param name="customer" />                <!-- YAMLに書く値 -->
    <param name="note" value="" />           <!-- 省略すると空 -->
    <param name="issued" type="date" />      <!-- 日付で書く -->
    <param name="items" type="list">         <!-- リストと、項目のキー -->
      <param name="name" />
      <param name="price" type="number" />
      <param name="qty" type="number" />
    </param>
    <param name="shop" type="object">        <!-- まとまりと、中のキー -->
      <param name="name" />
      <param name="tel" />
    </param>
  </head>
  …
</book>
```

```yaml
template: 見積書.xml
custmer: 株式会社A     # <param> にないキー → ログに残る（customer もないと残る）
issued: 来週           # 日付でない → ログに残る
items:
  - name: 部品A
    price: 千二百円    # 数値でない → ログに残る
    qty: 3
```

| 属性 | 説明 |
|---|---|
| `name`(必須) | YAMLのキー |
| `type` | `string`（省略時）/ `number` / `date` / `boolean`（true・false）/ `list` / `object`（字下げした `キー: 値` のまとまり）/ `path`（ファイルの場所。[パスの基準](#パスの基準)） |
| `value` | 省略したときの値。書くとYAMLで省略できます。`list` はカンマ区切り（`value="品名, 単価, 数量"`、`value=""` は空のリスト）。`object` には `value=""` だけ使えます |

- `object` の中の `<param>` にも `value` を書けます。`value=""` のない `object` をまとまりごと省略すると、中の `value` でまとまりを作ります（`value` のないキーはログに残ります）。
- 合わないものはログに残し、ブックは作ります。
- `<param>` を1つも書かなければ、照らし合わせません。

#### 省略できるようにする

`value=""` と書くと、省略してもログに残りません。省略した値は空になり、`{{#if}}` では「ない」とみなします。どの `type` でも同じです。

```xml
<param name="logo" type="path" value="" />
<param name="contact" type="object" value="">    <!-- 書くときは、name と tel が要る -->
  <param name="name" />
  <param name="tel" />
</param>
…
{{#if logo}}<img address="A1" src="{{ logo }}" />{{/if}}                  <!-- あるときだけ画像を出す -->
{{#if contact}}<cell address="A5">担当: {{ contact.name }}</cell>{{/if}}
```

---

## コンポーネント（import）

シートや行を別のファイルに分け、タグとして使えます。

```xml
<!-- report.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
  </head>
  <price-sheet title="売上" items="{{ sales_items }}" />
  <price-sheet title="経費" items="{{ cost_items }}" note="税込" />
</book>
```

```xml
<!-- components/price-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <param name="note" value="" />
    <param name="items" type="list" />
    <class name="t-head" value="font-bold bg-[#FCE4D6]" />   <!-- このコンポーネントの中だけ -->
  </head>
  <sheet name="{{ title }}">
    …
  </sheet>
</component>
```

- `name` にはハイフンを入れます。属性には、ふつうのタグと同じように `{{ }}` を書けます。式や、文字と混ぜた書き方も使えます（`address="A{{ items.length + 5 }}"`、`text="{{ company }} 御中"`）。
  - リストやまとまりを渡すときは、`items="{{ items }}"` のように `{{ 名前 }}` だけを書きます。
  - 式の中の文字は `'…'` で囲みます（`"` は属性の終わりになるため）。
  - `{{#if}}`、`{{#each}}`、`{{const}}` は、コンポーネントの属性には書けません。
- コンポーネントの `<param type="list">` には、リストをカンマ区切りで属性に直接書けます（`<tag-list tags="未着手, 対応中, 完了" />`）。
  - 項目の前後のスペースは取ります。項目にカンマは書けません。
  - 空の文字（`tags=""`）は空のリストです。空の項目（`a, , b` や最後のカンマ）があるときは中止します。
  - `type="list"` でない属性や、`<param>` を書いていないコンポーネントでは、カンマも文字のまま渡ります。
- 中で使えるのは、属性で渡した値だけです。コンポーネントの中で、さらにコンポーネントも使えます。
- コンポーネントの `<head>` の `<class>`、`<var>`、`<rule>`、`<condition>` は、そのコンポーネントの中だけで使え、`<book>` の同じ名前より優先されます。中で使ったコンポーネントには届きません。

### 中身を渡す（slot）

コンポーネントのタグの中に書いたものは、コンポーネントの `<slot />` の所に入ります。共通の形（会社のシートの上の部分や、表の枠）をコンポーネントにして、中身だけを書き分けるときに使います。

```xml
<!-- components/company-sheet.xml -->
<component>
  <head>
    <param name="title" />
  </head>
  <sheet name="{{ title }}">
    <cell address="A1" class="font-bold text-16">株式会社A　{{ title }}</cell>
    <table address="F1">…承認欄…</table>
    <slot />                                <!-- ここに中身が入る -->
  </sheet>
</component>

<!-- 作業報告.xml -->
<company-sheet title="作業報告">
  <table address="A+2">
    {{#each tasks as task}}<tr><td>{{ task.date }}</td><td>{{ task.name }}</td></tr>{{/each}}
  </table>
</company-sheet>
```

- 中身には、**中身を書いたファイル**の値とクラスを使います（YAML の値、`{{#each}}` で付けた名前、`<class>`・`<var>`・`<rule>`・`<condition>`）。コンポーネントの属性（上の `title`）と、コンポーネントの `<class>` は、中身には届きません。
- 中身のセルの番地は、ふつうに書きます。コンポーネントの上の部分の下に置くなら、`address="A+2"` が便利です（上の部分が何行あるかを知らなくて済みます）。
- `<slot />` は、コンポーネントの中のどこにでも書けます。`<table>` の中に書けば、中身の `<tr>` が入ります。
- 中身を書かなければ、`<slot />` の所には何も出ません。`<slot />` を2つ書くと、中身は2か所に出ます。
- コンポーネントに `<slot />` がないときは、中身は使いません。
- コンポーネントの中で使うコンポーネントにも、中身を渡せます。受け取った中身をそのまま渡すときは、中身に `<slot />` を書きます（`<task-rows><slot /></task-rows>`）。

### テーマの色を変えられるようにする（var の default）

コンポーネントの `<var>` に `value` の代わりに `default` を書くと、**使う人が `<book>` で同じ名前の `<var>` を書いたときは、その値**になります。書かなければ `default` の値です。CSS の `var(--accent, #ED7D31)` と同じ考え方です。

```xml
<!-- components/price-sheet.xml -->
<head>
  <var name="--accent" default="#ED7D31" />   <!-- 使う人が変えられる -->
  <var name="--line" value="#BFBFBF" />       <!-- 変えられない -->
</head>
<th class="bg-[--accent]">品名</th>
```

```xml
<!-- 使う人の見積書.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
    <var name="--accent" value="#1F4E79" />   <!-- テーマを青にする -->
  </head>
  …
</book>
```

| コンポーネントの書き方 | `<book>` に同じ名前があるとき | ないとき |
|---|---|---|
| `value="…"` | コンポーネントの値 | コンポーネントの値 |
| `default="…"` | `<book>` の値 | `default` の値 |

- 中で使ったコンポーネントも同じ名前を `default` で持っていれば、`<book>` の1行でまとめて変わります。
- `value` と `default` は、どちらか1つだけ書きます（両方書いたときは `value` を使います）。`<book>` の `<var>` には `value` を書きます。

> [!TIP]
> コンポーネントで使う人に変えてほしい変数は、ファイルの先頭のコメントに名前を並べておくと親切です。

### パスの基準

パスは、**それを書いたファイルのフォルダー**が基準です。コンポーネントをどこから使っても、書いたときの場所のまま読みます。

| 書く場所 | 基準 |
|---|---|
| `<import src>` | `<import>` を書いたファイル |
| `<img src>` | `<img>` を書いたファイル（コンポーネントの中なら、そのコンポーネントのファイル） |
| YAML の `template` | YAML のファイル |
| `<param type="path">` の値 | 値を書いたファイル（YAMLの値は YAML、`value` は `<param>` を書いたファイル） |

コンポーネントに画像のパスを渡すときは、受け取る `<param>` に `type="path"` を書きます。渡した側のファイルを基準にした場所に直してから、コンポーネントに渡します。

```xml
<!-- root/template.xml -->
<company-header logo="images/logo.png" />          <!-- root/images/logo.png -->

<!-- root/components/others/company-header.xml -->
<component>
  <head>
    <param name="logo" type="path" />
  </head>
  <img address="B2" src="{{ logo }}" />               <!-- root/images/logo.png -->
  <img address="E2" src="stamp.png" />                <!-- root/components/others/stamp.png -->
</component>
```

> [!IMPORTANT]
> `type="path"` を書かずにパスを渡すと、ただの文字として渡ります。その `<img>` は、一番上のテンプレートのフォルダーを基準に探します。

---

## 開発

### モジュール

| モジュール | すること | 使うモジュール |
|---|---|---|
| `Main` | ボタンのマクロ（`CreateBook`、`CreateXml`） | `YamlTemplate`、`XmlToBook`、`Common` |
| `YamlTemplate` | YAML の値をテンプレートに埋め込み、コンポーネントを展開する | `Common` |
| `XmlToBook` | XML の文字列からブックを作る（`BuildBook`） | `Common` |
| `Common` | ログ、ファイルの読み書き、XML の読み込み、パス、`<head>` の `<class>` と `<var>` の読み込み、バージョン | なし |
| `TestRunner` / `UnitTests` | テスト（開発用） | すべて |

`YamlTemplate` と `XmlToBook` は互いに使いません。`XmlToBook` は `Common` と組み合わせれば、テンプレートなしで使えます。

### 条件でクラスを付ける

`class` に `{{ 条件 ? 'クラス' : '' }}` を書くと、YAML の値でクラスを付けたり外したりできます。

```xml
<tr class="border {{ task.status == '完了' ? 'done' : '' }}">…</tr>              <!-- 完了の行だけ done -->
<tr class="{{ i % 2 == 1 ? 'stripe' : '' }} {{ task.important ? 'font-bold' : '' }}">…</tr>
<td class="{{ item.price >= 10000 ? 'text-[#C00000]' : 'text-[#000000]' }}">…</td>
```

- クラスの名前は `'…'` で囲みます（属性の `"` の中なので）。何も付けないときは `''` と書きます。
- 条件に使えるのは、YAML の値と `{{#each}}` の名前です。ブックでセルの値を直したときに色を変えたいなら、[条件付き書式](#条件付き書式condition)を使います。

### 式に機能を足すときの方針

`{{ }}` の中では、Excel の式は計算しません。Excel の機能が必要になったときは、excellent の書き方として足します。

1. 今の式と同じ書き方にそろえます（`==`、`!=`、`%` など）。たとえば「かつ・または」は、Excel の `AND(…)` や JS の `&&` ではなく、`a > 1 and b > 2` の形にしました。
2. XML で書きにくい記号（`<`、`&`）が要る書き方にはしません。
3. 書き方の誤りは、どこが違うかを示して中止します。値がないなどの問題は、ログに残して続けます。
4. セルの値の計算は Excel に任せます（`<td type="formula">=ROUND({{ item.price }}*1.1,0)</td>`）。`{{ }}` に足すのは、番地、`class`、`{{#if}}` の条件のように、Excel の式では書けないところで必要なものだけです。
5. 困る場面が出てから足します。

> [!NOTE]
> **Excel の式をそのまま使わない理由**
>
> Excel の比べる記号（`<`、`<=`、`<>`）や文字をつなぐ `&` は、XML の書き方とぶつかります。テンプレートは XML なので、`&lt;`、`&amp;` のように毎回書き換える必要があり、現実的ではありません。そのため、比べ方などは excellent で独自に決めています（`==`、`!=`、「小さい」は左右を入れ替えて `>` で書く）。
>
> ほかにも、`TAX1` のような名前がセルの番地として読まれる、比べ方（大文字と小文字、数字に見える文字）が変わる、誤りのログが `#VALUE!` だけになる、といった問題があります。

### テスト

開発用の `excellent-dev.xlsm` に、`src` の6つの `.bas`（使う人と同じ4つと、`TestRunner`、`UnitTests`）を取り込みます。「テストを実行」（`RunTests`）を押すと、テストフォルダーのテストと単体テストを実行し、「テスト」シートに結果を並べます。

ターミナルからも実行できます。`src` の `.bas` を `excellent-dev.xlsm` に取り込み直してから `RunTests` を実行し、結果をターミナルに出します（NG があれば終了コードは 1）。`excellent-dev.xlsm` は読み取り専用で開くので、変わりません。

```bash
powershell -ExecutionPolicy Bypass -File test\run-tests.ps1
```

- 先に Excel の「トラスト センター」→「マクロの設定」で、「VBA プロジェクト オブジェクト モデルへのアクセスを信頼する」をオンにします（`.bas` を取り込むのに必要です）。
- 実行中は Excel が画面に出ます（`<freeze>` は、画面に出ていないと設定できないため）。終わると閉じます。
- 作ったブックは保存せずに閉じます。見た目を確かめるテスト（`名前.xml` だけのフォルダー）は、Excel で「テストを実行」を押して確かめます。

後ろに名前を書くと、そのテストだけを実行します。NG を直している間は関係するテストだけを実行し、最後に名前を書かずに全部を実行します。

```bash
powershell -ExecutionPolicy Bypass -File test\run-tests.ps1 cell-problems component* unit
```

- 名前は `test` の下のフォルダーの名前です。スペースで区切っていくつでも書けます。
- `component*` は、`component` で始まるテストすべてです。
- 単体テストは `unit` と書きます。

テストフォルダーは「メニュー」シートの「テストフォルダー」に書きます。空なら、ブックと同じフォルダーの `test` を使います。ほかのプロジェクトのテストも実行できます。

テストフォルダーの下の1つのフォルダーが1つのテストです。フォルダーと同じ名前のファイルで、するテストを決めます。

| ファイル | 確かめること |
|---|---|
| `名前.yaml` と `名前.expected.xml` | 埋め込んだXMLが同じか（`名前.rendered.xml` にも保存） |
| `名前.yaml` と `名前.expected.txt` | ログに出た問題が同じ順で出るか |
| `名前.xml` と `名前.expected.txt` | ブックを作るときに、ログに出た問題が同じ順で出るか |
| `名前.xml` だけ | ブックを作れるか。見た目は、開いた `名前.xlsx` で見比べます |

見た目を確かめるシートは、「書き方」（結果の列に書いたXML）・「確かめること」・「結果」・「期待する結果」の列で並べ、確かめる構文ごとに見出しの行で分けています。

<details>
<summary><b>単体テストの書き方</b></summary>

<br>

`src/UnitTests.bas` に1行に1つずつ書きます。

```vb
CheckRender "掛け算を先に計算する", "{{ 1 + 2 * 3 }}", "", "7"
CheckRenderProblem "0で割ると空にする", "{{ 1 / 0 }}", "", "", "0で割ろう"
CheckRenderError "最後に値がないとエラー", "{{ 1 + }}", "", "最後に値が足りません"
CheckEqual "#FF0000 は赤", XmlToBook.ConvertColor("[#FF0000]"), RGB(255, 0, 0)
```

ほかのモジュールの関数を直接確かめるときは、その関数を `Public` にします。

</details>

---

## 注意点

- XMLとYAMLはUTF-8で保存します。
- 改行は `<br/>` と書きます。閉じていない `<br>` は、XML として読めないので中止します。
- `&nbsp;` のような HTML の文字参照は使えません。`&#160;`（空白）のように番号で書きます。
- パス（画像、テンプレート、コンポーネント）は、それを書いたファイルのフォルダーが基準です（[パスの基準](#パスの基準)）。
- XMLのコメント（`<!-- … -->`）の中には `--` を書けません。XMLとして読めなくなり、中止します。変数の名前を書くときは、`--` を付けずに書きます（`<!-- brand の色を使う -->`）。

> [!CAUTION]
> 保存先に同じ名前のファイルがあるときは、上書きするか確認します。同じ名前のブックを開いているときは中止します。

---

## 謝辞

テンプレートとクラスの書き方は、次のプロジェクトの考え方を参考にしました。すばらしいツールを公開してくださっている皆さんに感謝します。

| プロジェクト | 参考にしたところ |
|---|---|
| [Mustache](https://github.com/mustache/mustache) | `{{名前}}` で値を埋め込む書き方 |
| [Svelte](https://github.com/sveltejs/svelte) | `{#each}`、`{#if}`、`{:else if}` のブロックの書き方と、コンポーネントの中だけで効くスタイル |
| [Tailwind CSS](https://github.com/tailwindlabs/tailwindcss) | `font-bold`、`bg-[#DDEBF7]`、`border-t` のようなクラスの名前 |
