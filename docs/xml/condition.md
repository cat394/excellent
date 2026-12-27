# 条件付き書式（condition）

セルの値によって、色や太さを変えます。`<book>` の `<head>` に、Excel の「条件付き書式」を `<condition>` で定義します。中に `<highlight>`（Excel の「セルの強調表示ルール」）を並べ、セルには `condition="名前"` で付けます。

```xml
<!-- テスト結果.xml -->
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
  <sheet name="テスト結果">
    <table address="A1" class="border">
      <tr class="font-bold"><th>項目</th><th>結果</th><th>達成率</th></tr>
      <tr><td>印刷</td><td condition="result">OK</td><td type="number" format="0%" condition="rate">0.95</td></tr>
      <tr><td>検索</td><td condition="result">NG（再試験）</td><td type="number" format="0%" condition="rate">0.4</td></tr>
      <tr><td>保存</td><td condition="result">OK</td><td type="number" format="0%" condition="rate">0.75</td></tr>
    </table>
  </sheet>
</book>
```

OK は緑、NG は赤になります。できたブックで B3 を `OK` に書き換えると、色も緑に変わります。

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
  <!-- ガントチャート（全体のコードは「テンプレートとYAML」の dates にあります）: 4行目の日付が、開始日（B列）から終了日（C列）の間なら塗る -->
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
