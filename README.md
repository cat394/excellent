# excellent

HTMLに似たXMLから、Excelのブック(.xlsx)を作るVBAです。

## 使い方

1. リポジトリのいちばん上にある `excellent.xlsm` を開き、マクロを有効にします。「ブックを作る」「XMLを作る」のボタンが付いた、配布用のブックです（マクロはまだ入っていません）。どこに置いても使えます。
2. VBE(Alt+F11)の「ファイル → ファイルのインポート」で、`src/XmlToBook.bas` と `src/YamlTemplate.bas` を取り込み、ブックを上書き保存します。これでボタンが使えます。
3. 「ブックを作る」ボタン（マクロ `CreateBook`）を押し、XMLファイルかYAMLファイルを選びます。YAMLは `template` に書いたXMLに値を埋め込んでからブックにします。どちらも、コンポーネントがあれば展開してからブックにします。
4. 終わるとメッセージが出ます。エラーや警告は、マクロを入れたブックの「ログ」シートに記録されます（シートがなければ自動で作ります）。

`.bas` を直したときは、VBEで古いモジュールを削除（解放）してから、取り込み直します。マクロを実行するとマクロのブックを上書き保存するので、ログもマクロのブックに残ります。

### 機能を確かめる（開発用）

テストには、開発用のブック `excellent-dev.xlsm` を使います。配布用のボタンに「テストを実行」ボタンと「テストフォルダー」のセルを足したブックです。`src/XmlToBook.bas`、`src/YamlTemplate.bas`、`src/TestRunner.bas`、`src/UnitTests.bas` の4つを取り込んで使います。

「テストを実行」ボタン（マクロ `RunTests`）を押すと、テストフォルダーのテストと単体テストをまとめて実行し、開発用のブックの「テスト」シートに結果を一覧にします。

テストフォルダーは、「メニュー」シートの「テストフォルダー」のセルに、パスをそのまま書きます（たとえば `C:\work\見積もり\test`）。ほかのプロジェクトのテストも、このブック1つで実行できます。エクスプローラーの「パスのコピー」で貼り付けたときの前後の `"` はそのままでかまいません。空のときは、このブックと同じフォルダーの `test` を使うので、リポジトリのいちばん上に置いたままなら、このリポジトリのテストを実行します。

テストフォルダーの下のフォルダーが1つのテストです。フォルダーと同じ名前のファイルを見て、するテストを決めます。

| フォルダーにあるもの | するテスト |
|---|---|
| `名前.yaml` と `名前.expected.xml` | 値を埋め込んだXMLが `名前.expected.xml` と同じか、ログの問題が0件か。埋め込んだXMLは `名前.rendered.xml` にも保存するので、違ったときに見比べられます |
| `名前.yaml` と `名前.expected.txt` | ログに出た問題が `名前.expected.txt` と同じ（同じ順）か。わざと間違えたYAMLで、問題が正しく見つかるかを確かめます |
| `名前.xml`（`名前.yaml` がない） | ブックを作って保存できるか、ログの問題が0件か。見た目は自動では確かめられないので、開いたままの `名前.xlsx` の各シートで「結果」と「期待する結果」を見比べます（「目で確認」と表示します） |

| フォルダー | 確かめるもの |
|---|---|
| `test/book` | XMLからブックを作る処理（値、文字と配置、罫線、結合、リンク、ウィンドウ枠の固定、画像など）。シートは `sheets` のコンポーネントに分けています |
| `test/template` | テンプレートの埋め込み（値、`{{#each}}`、`{{#if}}`） |
| `test/component` | コンポーネント（`<import>`） |
| `test/expression` | 式と `{{:else if}}` |
| `test/scope` | コンポーネントの中だけで使う `<class>` と `<var>` |
| `test/param-check` | `<param>` とYAMLの照らし合わせ |

テストを増やすときは、テストフォルダーの下にフォルダーを足し、上の表のファイルを置きます。テストのコンポーネントは、そのフォルダーの `components` に置きます。

「結果」が NG のときは、「詳細」に最初に違った行や、ログに出た問題を書きます。

#### 単体テスト

式の計算や色の書き方のような決まりごとは、`src/UnitTests.bas` に1行に1つずつ書きます。結果は「テスト」シートに「単体: 式」のような名前で並びます。

```vb
Private Sub TestExpression()
    m_group = "式"
    CheckRender "掛け算を先に計算する", "{{ 1 + 2 * 3 }}", "", "7"
    CheckRenderProblem "0で割ると空にする", "{{ 1 / 0 }}", "", "", "0で割ろう"
    CheckRenderError "最後に値がないとエラー", "{{ 1 + }}", "", "最後に値が足りません"
End Sub
```

| 道具 | 確かめること |
|---|---|
| `CheckRender 名前, テンプレート, YAML, 期待する結果` | 値を埋め込んだ結果が同じか、ログに問題が出ないか |
| `CheckRenderProblem 名前, テンプレート, YAML, 期待する結果, 問題の一部` | 結果が同じで、ログにその問題が出るか |
| `CheckRenderError 名前, テンプレート, YAML, エラーの一部` | 書き方の誤りでエラーになるか |
| `CheckEqual 名前, 実際の値, 期待する値` | 2つの値が同じか（`XmlToBook.ConvertColor` などを直接確かめる） |
| `CheckError 名前, エラーの説明, エラーの一部` | `On Error Resume Next` で呼んだ関数がエラーになったか |

テンプレートと YAML は文字列で渡します（`YamlTemplate.RenderText` を使います。`<head>` の `<param>`、`<import>`、`<class>`、`<var>` は読みません）。VBAの文字列の中の `"` は `""` と書き、YAMLの改行は `vbLf` でつなぎます。ほかのモジュールの `Private` の関数は呼べないので、直接確かめたい関数は `Public` にします。

テストを足すときは `Test…` の Sub に1行足します。Sub を新しく作ったときは、`RunUnitTests` にも足します。

テストを1つずつ確かめたいときは、`CreateXml`（値を埋め込んだXMLを保存する）と `CreateBook` でテストのファイルを選んでも確かめられます。

| マクロ | すること |
|---|---|
| `CreateBook` | ボタンから呼ぶ入口。YAMLは値を埋め込み、コンポーネントを展開してから、ブックにします |
| `RunTests` | テストフォルダーのテストと単体テストをまとめて実行し、「テスト」シートに結果を一覧にします |
| `CreateXml` | ブックは作らず、値を埋め込み、コンポーネントを展開したXMLを「選んだファイルの名前.rendered.xml」として保存します。XMLもYAMLも選べます（同じ名前のファイルは上書きします） |

> `.bas` はShift_JIS(CP932)・CRLFでないとVBEで文字化けします。リポジトリにはUTF-8で保存し、`.gitattributes` の設定でチェックアウト時に変換しています。GitHubの「Download ZIP」では変換されないので、`git clone` で取得してください。
>
> VS Codeでは、リポジトリの `.vscode/settings.json` により `.bas` / `.cls` をShift_JISで開くので文字化けしません。ほかのエディタでは、文字コードをShift_JISにして開いてください。

## XMLの書き方

```xml
<?xml version="1.0" encoding="UTF-8"?>
<book>
  <sheet name="見積書">
    <head>
      <column address="A" width="120"/>   <!-- 列幅(ピクセル)。0で非表示 -->
      <row address="1" height="32"/>      <!-- 行の高さ(ピクセル) -->
    </head>
    <cell address="A1" class="font-bold">タイトル</cell>
    <table address="A3">
      <tr><th>品名</th><th>金額</th></tr>
      <tr><td>部品A</td><td type="number">1200</td></tr>
    </table>
    <img address="E1" src="logo.png" width="100"/>
  </sheet>
</book>
```

| タグ | 属性 | 説明 |
|---|---|---|
| `<book>` | | 一番外側のタグ。ブックは、選んだファイル（XMLかYAML）と同じフォルダーに、同じ名前の `.xlsx` で保存します（`見積書_A社.yaml` なら `見積書_A社.xlsx`） |
| `<sheet>` | `name`(必須) | シート名。Excelが受け付けない名前（使えない文字、31文字超え、重複など）のときは「シート名が不正です」と表示し、ブックを保存せずに中止します |
| `<head><column>` | `address`, `width` | 列幅をピクセルで指定 |
| `<head><row>` | `address`, `height` | 行の高さをピクセルで指定 |
| `<head><freeze>` | `address` | ウィンドウ枠の固定。書いたセルより上の行と左の列を固定します（`A2` で1行目、`B1` でA列、`B2` で両方）。セルは1つだけ書けます |
| `<cell>` | `address`, `colspan`, `rowspan`, `type`, `format`, `class` | 1つのセル。`<br/>` で改行。`address` にはセルを1つだけ書きます（[結合](#セルの結合colspan--rowspan)は `colspan` / `rowspan`） |
| `<table>` | `address`, `class` | 左上のセルから表を書き込みます。中には `<tr>` を直接書きます（`<thead>` / `<tbody>` は使えません） |
| `<tr>` | `class` | 行 |
| `<th>` / `<td>` | `colspan`, `rowspan`, `type`, `format`, `class` | セル |
| `<a>` | `href`(必須) | `<cell>` / `<th>` / `<td>` の中に書くリンク。`<a>` の中の文字がセルに表示され、セル全体がリンクになります。`href` にはURL、`mailto:`、`#'シート名'!A1`（ブックの中の場所）を書けます。1つのセルに付けられるリンクは1つで、2つ以上書いたときは最初の1つを使い、ログに残します |
| `<img>` | `address`, `src`(必須), `width`, `height` | 画像。`src` はXML（テンプレート）のフォルダーが基準。幅か高さの片方だけなら縦横比を保ちます |

### セルの結合（colspan / rowspan）

HTMLと同じく、`colspan`（何列分か）と `rowspan`（何行分か）で結合します。`<cell>` でも `<th>` / `<td>` でも同じ書き方です。

```xml
<cell address="A1" colspan="4" class="text-center">御見積書</cell>   <!-- A1〜D1 を結合 -->
<cell address="F3" colspan="2" rowspan="3">備考</cell>              <!-- F3〜G5 を結合 -->

<table address="A5" class="border">
  <tr><th rowspan="2">品名</th><th colspan="2">金額</th></tr>   <!-- A5〜A6、B5〜C5 を結合 -->
  <tr><th>税抜</th><th>税込</th></tr>                           <!-- B6、C6 に入る -->
</table>
```

- 表の中では、左や上のセルが広がった分だけ、後ろのセルがずれます（上の例の「税抜」は、1列目ではなく2列目に入ります）。
- 広げたセルがほかのセルと重なるときは、そのセルを書かずにログに残します。
- 結合しないで範囲に罫線などを付けるときは、空のセルを並べた表を使います（`<table address="B3" class="border">` の中に `<tr><td/><td/><td/></tr>` を3行など）。

### type属性

| 値 | 書き込み方 |
|---|---|
| なし | Excelの自動判定。ただし `=` で始まる文字列は数式にせず、文字列として書き込みます |
| `text` | 文字列（`00123` などをそのまま残す） |
| `number` | 数値。読めないときは文字列で書き込み、ログに残します |
| `date` | 日付。読めないときは文字列で書き込み、ログに残します |
| `formula` | 数式。関数名と区切り文字は英語版の書き方（例: `=SUM(A1:A3)`） |

### format属性

表示形式を、Excelの「セルの書式設定」→「表示形式」→「ユーザー定義」と同じ書き方で指定します。Excelが受け付けない書き方のときは、ログに残します。

| 例 | 表示 |
|---|---|
| `format="#,##0"` | 1,234,500 |
| `format="¥#,##0"` | ¥1,234,500 |
| `format="0.0%"` | 12.5%（値は 0.125） |
| `format="yyyy年m月d日"` | 2026年12月19日 |
| `format="ggge年m月d日"` | 令和8年12月19日 |
| `format='#,##0"円"'` | 1,234,500円 |

`"` を含む形式は、`format='…'` のように属性をシングルクォートで囲みます。

### class属性

| クラス | 効果 |
|---|---|
| `font-bold` | 太字 |
| `text-left` / `text-center` / `text-right` | 左・中央・右にそろえる |
| `wrap` | 折り返して全体を表示 |
| `align-top` / `align-middle` / `align-bottom` | 縦の位置を上・中央・下にそろえる |
| `border` | 格子の罫線（範囲の外枠と内側の線） |
| `border-outer` | 範囲の外枠だけ |
| `border-t` / `border-b` / `border-l` / `border-r` | 上・下・左・右の線だけ |
| `border-2` / `border-4` | 線を中くらいの太さ・太線にする |
| `border-dashed` / `border-dotted` / `border-double` | 破線・点線・二重線にする |
| `border-[#C00000]` | 線の色 |
| `border-0` | 線を消す |
| `bg-[#DDEBF7]` | 背景色 |
| `text-[#1F4E79]` | 文字の色 |
| `text-[14px]` | 文字の大きさ（ピクセル。14px は 10.5ポイント、16px は 12ポイント） |

表のスタイルは「表全体 → 行 → セル」の順に適用され、内側の指定が優先されます。

罫線のクラスは、書いた順に適用します。位置のクラス（`border`、`border-outer`、`border-t` など）を書くと、その位置に細い黒の実線を引きます。その後ろに書いた太さ・種類・色は、直前の位置に適用します。たとえば `class="border border-outer border-2"` なら、細い格子を引いてから、外枠だけを中くらいの太さにします。`border-0` は、そこまでに引いた線も含めて範囲の線をすべて消します。

```xml
<table address="A4" class="border border-outer border-2">  <!-- 細い格子と、中くらいの太さの外枠 -->
  <tr class="font-bold border-b border-2">…</tr>         <!-- 見出しの下を中くらいの太さに -->
  …
  <tr class="font-bold border-t border-double">…</tr>   <!-- 合計の上を二重線に -->
</table>
```

## テンプレートとYAML

同じ形の帳票をデータだけ変えて何枚も作るときは、XMLをテンプレートにして、データをYAMLに書きます。`CreateBook` でYAMLファイルを選ぶと、`template` で指定したテンプレートに値を埋め込んでからブックを作ります。テンプレートのXMLを直接選ぶと、値がないものとして埋め込みます（`{{名前}}` は空になり、ログに残ります）。

```yaml
# 見積書_A社.yaml（ブックは 見積書_A社.xlsx になる）
template: 見積書.xml
customer: 株式会社A
note: 納期は受注後2週間
items:
  - name: 部品A
    price: 1200
  - name: 部品B
    price: 800
```

```xml
<!-- 見積書.xml -->
<book>
  <head>
    <param name="customer" />
    <param name="note" value="" />
    <param name="items" type="list">
      <param name="name" />
      <param name="price" type="number" />
    </param>
  </head>
  <sheet name="見積書">
    <cell address="A1">{{customer}} 御中</cell>
    <table address="A3">
      <tr><th>No</th><th>品名</th><th>単価</th></tr>
      {{#each items as item, index}}
      <tr><td type="number">{{index + 1}}</td><td>{{item.name}}</td><td type="number">{{item.price}}</td></tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A10">備考: {{note}}</cell>{{/if}}
  </sheet>
</book>
```

### テンプレートで使う値の宣言（param）

テンプレートの `<book>` の直下の `<head>` に、YAMLに書く値を `<param>` で並べておけます。テンプレートを開けば、YAMLに何を書けばよいかが分かります。

| 属性 | 説明 |
|---|---|
| `name`(必須) | YAMLのキー |
| `type` | `string`（省略したとき）/ `number` / `date` / `boolean`（true・false・yes・no）/ `list` |
| `value` | YAMLで省略したときに入れる値。書いた `<param>` は、YAMLで省略できます |

リストの項目のキーは、`<param type="list">` の中に `<param>` で書きます。中に `<param>` を書かないリストは、項目のキーを照らし合わせません。

埋め込む前に、`<param>` とYAMLを照らし合わせ、次のときはログに残します（中止はしません）。

- `value` のない `<param>` が、YAMLにない
- YAMLのキー（`template` を除く）が、`<param>` にない（打ち間違いが見つかります）
- 値が `type` に合わない（空の値は、どの `type` でもよいことにします）

`<param>` を1つも書いていないテンプレートでは、照らし合わせをしません。テンプレートがXMLとして読めないとき（`<td {{#if x}}class="a"{{/if}}>` のように、タグの中に `{{…}}` のブロックを書いたときなど）も照らし合わせをせず、そのことをログに残します。`type` は値を確かめるためだけのもので、セルへの書き込み方は今までどおり `<td type="number">` などで決めます。

### YAMLに書ける内容

| YAML | 説明 |
|---|---|
| `キー: 値` | 1つの値 |
| `キー:` の下に `- キー: 値` | リスト（表の行など）。項目の2つ目以降のキーは、`-` の後ろの位置にそろえて字下げします |
| `# …` | コメント |
| `"…"` / `'…'` | 値に `: ` や ` #` を含めるときは引用符で囲みます |

値はすべて文字列として扱います。数値や日付として書き込むときは、テンプレート側で `type` 属性を付けます。2段以上の入れ子、複数行の値（`|`）、`[a, b]` の形などは使えません。

### テンプレートに書ける内容

| テンプレート | 説明 |
|---|---|
| `{{名前}}` | 値を入れます。`&` や `<` は自動でエスケープします |
| `{{#each リスト as 名前}}…{{/each}}` | リストの件数だけ繰り返します。中では `{{名前.キー}}` で項目の値を使えます |
| `{{#each リスト as 名前, 番号}}…{{/each}}` | 繰り返しの番号（0から）も、中で `{{番号}}` として使えます |
| `{{#if 名前}}…{{:else}}…{{/if}}` | 値があるときは前半を、ないときは `{{:else}}` の後ろを出力します。`{{:else}}` は省略できます |
| `{{#if 式}}…{{:else if 式}}…{{:else}}…{{/if}}` | 上から順に条件を調べて、最初に合ったところだけを出力します。`{{:else if}}` は何個でも書けます。`{{:else}}` は省略できますが、書くときは最後に書きます |
| `{{リスト.length}}` | リストの件数を入れます |
| `{{式}}` / `{{#if 式}}…{{/if}}` | 計算した値を入れたり、比べた結果で切り替えたりします（[式](#式)） |

- `{{#if}}` では、値がない、空、空のリスト、`false`、`no` のときを「ない」とみなします。`0` は「ある」とみなします。
- `{{#if item.note}}` のように、`{{#each}}` で付けた名前の項目も条件に使えます。
- `{{#each}}` と `{{#if}}` は入れ子にできます。入れ子の `{{#each}}` には、外側と別の名前を付けてください。
- `as` で付けた名前は、その `{{#each}}` の中では、一番上の同じ名前の値より優先されます。
- `{{ #each items as item }}` のように、`{{` `}}` の内側にはスペースを入れられます。
- 値がないときは空にして、ログに残します。閉じタグの間違いなど、テンプレートの書き方の誤りは中止します。
- テンプレートの場所はYAMLファイルのフォルダーが基準です。ブックはYAMLと同じフォルダーに保存し、`<img src>` はテンプレートのフォルダーが基準です。
- データごとに別の名前のブックにしたいときは、YAMLのファイル名を変えます（`見積書_A社.yaml`、`見積書_B社.yaml` など）。
- 構文エラーの行番号は、値を埋め込んだ後のものです。ログの「詳細」に出るエラー行の内容で場所を探してください。
- 繰り返しの中では行番号が決まらないので、同じ行のセルを使う式は `=INDEX(B:B,ROW())*INDEX(C:C,ROW())` のように書きます。

### 式

`{{ }}` の中と `{{#if }}` の後ろには、計算と、比べる式を書けます。

```xml
{{#each items as item, i}}
<tr><td type="number">{{ i + 1 }}</td><td>{{ item.name }}</td></tr>   <!-- No. を1から -->
{{/each}}

{{#if type == "total"}}<tr class="font-bold">…</tr>{{:else}}<tr>…</tr>{{/if}}   <!-- 値で行の形を変える -->

<cell address="A{{ items.length + 4 }}">備考</cell>   <!-- 表の件数に合わせて、表の下に置く -->

<tr class="stripe-{{ i % 2 }}">…</tr>   <!-- 1行おきに色を変える（stripe-0 と stripe-1 を <class> で決めておく） -->

<!-- 範囲で3段階に分ける -->
{{#if item.days >= 30}}<td class="bg-[#FFC7CE]">30日以上遅れ</td>
{{:else if item.days >= 7}}<td class="bg-[#FFEB9C]">7日以上遅れ</td>
{{:else}}<td>期限内</td>
{{/if}}
```

| 書き方 | 説明 |
|---|---|
| `+` / `-` / `*` / `/` | 足し算・引き算・掛け算・割り算。`*` `/` `%` は `+` `-` より先に計算します。`( )` も使えます |
| `%` | 割った余り（`7 % 3` は `1`）。`i % 2 == 0` で偶数かどうかが分かります |
| `==` / `!=` | 等しい・等しくない |
| `>` / `>=` | 大きい・以上。「小さい」「以下」は、左右を入れ替えて書きます（`price < 500` は `500 > price`） |
| `123` / `1.5` | 数字 |
| `"文字"` / `'文字'` | 文字。属性の中では `'文字'` を使います |
| `名前` / `名前.キー` / `リスト.length` | 値 |

- 比べるときは、両方が数字なら数字として、そうでなければ文字として比べます（`price > 999` は、`1000` なら「大きい」）。
- 比べた結果をそのまま `{{ }}` に書くと、`true` か `false` になります。
- `{{#if items.length}}` は件数が0でも「ある」になります（`0` は「ある」とみなすため）。リストが空かどうかは `{{#if items}}` か `{{#if items.length > 0}}` で書きます。
- 数字でない値を計算したときと、0で割ったときは空にして、ログに残します。式の中のYAMLにない名前は、空として扱います（ログには残しません）。
- 割り切れない割り算は、そのままの桁で入ります（`10 / 3` は `3.33333333333333`）。表示の桁は `format` で決めます。
- 余りの符号は、割られる数に合わせます（`-7 % 3` は `-1`）。
- 計算した値は、ただの数字としてセルに入ります。ブックで数量を直したら金額も変わるようにしたいときは、テンプレートで計算せず、Excelの式（`<td type="formula">=B3*C3</td>`）で書きます。
- `<` はXMLの決まりでそのままは書けません。`&lt;` と書いても使えます（`price &lt; 500`）。
- 式の中では `-` を引き算として読むので、名前にハイフンを入れないでください（`unit-price` ではなく `unit_price`）。
- コンポーネントの属性には式を書けません。計算はコンポーネントの中で書きます（`index="{{ i }}"` を渡して、中で `{{ index + 1 }}`）。`count="{{ items.length }}"` のように、件数は渡せます。

## コンポーネント（import）

シートや表の行などを別のファイルに分け、タグとして使えます。同じ形のシートに、別の値を渡して何度でも使えます。

```xml
<!-- report.xml -->
<book>
  <head>
    <import name="price-sheet" src="components/price-sheet.xml" />
    …
  </head>
  <price-sheet title="{{ sales_title }}" company="{{ company }}" items="{{ sales_items }}" />
  <price-sheet title="{{ cost_title }}"  company="{{ company }}" items="{{ cost_items }}" note="経費は税込" />
</book>
```

```xml
<!-- components/price-sheet.xml -->
<component>
  <head>
    <param name="title" />
    <param name="company" />
    <param name="note" value="備考なし" />
    <param name="items" type="list">
      <param name="name" />
      <param name="price" type="number" />
    </param>
  </head>
  <sheet name="{{ title }}">
    <cell address="A1">{{ company }} {{ title }}</cell>
    <table address="A3">
      {{#each items as item}}
      <tr><td>{{ item.name }}</td><td type="number">{{ item.price }}</td></tr>
      {{/each}}
    </table>
    <cell address="A10">{{ note }}</cell>
  </sheet>
</component>
```

- 使うコンポーネントは、`<head>` に `<import name="名前" src="ファイル" />` で書きます。`src` は `<import>` を書いたファイルのフォルダーが基準です。`name` にはハイフン(`-`)を入れます（組み込みのタグと区別するためです）。
- コンポーネントのファイルは `<component>` で囲みます。中の `<head>` の `<param>` が、受け取る値の宣言です。渡し忘れや `type` に合わない値は、[param](#テンプレートで使う値の宣言param) と同じようにログに残します。`value` を書いた値は省略できます。
- コンポーネントの中で使える値は、属性で渡した値だけです。YAMLの値を使うときも、属性で渡します。
- 属性には、文字（`note="経費は税込"`）か `{{ 名前 }}` だけ（`items="{{ sales_items }}"`）を書きます。`{{ 名前 }}` ならリストもそのまま渡せます。`title="第{{ n }}期"` のように、文字と混ぜることはできません。
- `{{#each}}` の中でも使えます（`<price-row name="{{ item.name }}" />` など）。コンポーネントの中で、さらにコンポーネントを使うこともできます。
- タグは `<price-sheet … />` の形で書きます。中にタグは書けません。
- 一番上の `<book>` の `<head>` に書いた `<class>` と `<var>` は、コンポーネントの中でも使えます。コンポーネントの中だけで使うものは、コンポーネントの `<head>` に書けます（[コンポーネントの中だけで使う class と var](#コンポーネントの中だけで使う-class-と-var)）。
- `<img src>` は、一番上のファイルのフォルダーが基準です。
- `<import>` にないタグ、見つからないファイル、自分自身を使うコンポーネントは、中止します。

### コンポーネントの中だけで使う class と var

コンポーネントの `<head>` に `<class>` と `<var>` を書くと、そのコンポーネントの中だけで使えます。ほかのコンポーネントや、コンポーネントの外のタグには影響しません。

```xml
<!-- components/task-table.xml -->
<component>
  <head>
    <param name="items" type="list" />
    <var name="--brand" value="#C00000" />
    <class name="t-head" value="font-bold bg-[#FCE4D6]" />
    <class name="status-ok" value="bg-[#C6EFCE]" />
  </head>
  <table address="A3" class="border">
    <tr class="t-head">…</tr>                       <!-- このコンポーネントの t-head -->
    {{#each items as item}}
    <tr><td class="status-{{ item.status }}">…</td></tr>
    {{/each}}
  </table>
</component>
```

- `<book>` の `<head>` と同じ名前のときは、コンポーネントの方を使います。
- コンポーネントの `<var>` は、そのコンポーネントの中で使う `<book>` のクラスにも使われます。たとえば `<book>` の `<class name="brand-text" value="text-[--brand]">` をコンポーネントの中で使うと、`--brand` はコンポーネントの値になります。
- コンポーネントの中で使ったコンポーネントには届きません。中のコンポーネントでは、`<book>` の `<class>` と `<var>`（または、そのコンポーネント自身の `<head>` のもの）を使います。
- `class="status-{{ item.status }}"` のように、値から作った名前にも使えます。
- 書き方の決まり（`name` と `value` が要る、`<var>` の `name` は `--` で始める、など）は、`<book>` の `<head>` と同じです。

## クラスの別名（class）

よく使うクラスの組み合わせに名前を付けられます。`<book>` の直下の `<head>` に書きます。

```xml
<book>
    <head>
        <class name="t-head" value="font-bold text-center bg-[#DDEBF7] border" />
        <class name="color-red" value="text-[#C00000]" />
        <class name="color-yellow" value="text-[#BF8F00]" />
    </head>
    <sheet name="hello">
        <table address="B4">
            <tr><th class="t-head">Name</th><th class="t-head">Color</th></tr>
            {{#each fruits as fruit}}
            <tr><td>{{fruit.name}}</td><td class="color-{{fruit.color}}">{{fruit.color}}</td></tr>
            {{/each}}
        </table>
    </sheet>
</book>
```

- `class="t-head border"` のように、別名と元からあるクラスを並べて書けます。並べた順に適用されるので、後ろに書いたクラスが優先されます。
- `class="color-{{fruit.color}}"` のように、値から別名を作ると、値ごとに見た目を変えられます。定義していない名前になったときは、ログに残します。
- 別名の `value` の中に、別の別名は書けません。

## 変数（var）

色や文字の大きさに名前を付けて、全体で使えます。`<book>` の直下の `<head>` に書きます。

```xml
<book>
    <head>
        <var name="--brand" value="#1F4E79" />
        <var name="--brand-light" value="#DDEBF7" />
        <var name="--title-size" value="24px" />

        <class name="t-head" value="font-bold bg-[--brand-light] border border-[--brand]" />
    </head>
    <sheet name="見積書">
        <cell address="A1" class="font-bold text-[--title-size] text-[--brand]">御見積書</cell>
        …
```

- クラスの `[…]` に `[--名前]` と書くと、`<var>` の値に置き換わります。`bg-[--brand]` は `bg-[#1F4E79]` と同じです。
- `bg-[…]`、`text-[…]`、`border-[…]` で使えます。`<class>` の `value` の中でも使えるので、色を変えたいときは `<var>` を1行直すだけで済みます。
- `name` は `--` で始めます。`value` には `[ ]` を付けずに書きます（`#1F4E79`、`24px`）。
- コンポーネントの中でも、一番上の `<book>` の `<head>` に書いた `<var>` を使えます。コンポーネントの `<head>` に書いた `<var>` は、そのコンポーネントの中だけで使えます（[コンポーネントの中だけで使う class と var](#コンポーネントの中だけで使う-class-と-var)）。
- `{{…}}` の埋め込みや、`width` などの属性では使えません（見た目の値なので、クラスの中だけで使います）。
- 定義していない変数を使ったとき、そのクラスは使わず、ログに残します。

## 注意点

- YAMLとテンプレート(XML)は、どちらもUTF-8で保存してください（XMLの `encoding` の指定は使いません）。
- `&nbsp;` と `<br>` は、HTMLの書き方のままでも使えます（読み込む前に `&#160;` と `<br/>` に直します）。そのほかのHTMLの文字参照（`&copy;` など）は、`&#169;` のように番号で書いてください。
- 保存先に同じ名前のファイルがあるときは、上書きするか確認します。同じ名前のブックを開いているときは中止します。
- 保存に失敗したときは、作成したブックを開いたままにします。
- `CreateXml` で作ったXMLは選んだファイルと同じフォルダーに保存するので、テンプレートが別のフォルダーにあり、画像を使っているときは、そのXMLから作ったブックでは画像が見つかりません（YAMLから `CreateBook` で作るときは問題ありません）。
- XMLの中に `{{` を文字として書くと、テンプレートの書き方として読まれます。
- `<!-- -->` のコメントは、値を埋め込む前に取り除きます。コメントの中の `{{ }}` は読まれず、`CreateXml` で作るXMLにもコメントは残りません。
- ブックを作っている間は、速くするために画面の更新と自動計算を止めています。終わったら（途中で中止したときも）元の設定に戻します。
- 結合できないなど、セルごとの誤りでは中止せず、ログに残して次へ進みます。
