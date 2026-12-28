# テンプレートとYAML

変わる値を YAML に、表の形や色を XML に分けて書くと、同じ形のブックを何枚も作れます。値を入れて使う XML を、テンプレートと呼びます。

初めてのときは、先に[チュートリアルの中級](/guide/intermediate/01-open)を試すと、このページが読みやすくなります。

## まず動かす {#start}

新しいフォルダーに、次の2つのファイルを作ります（文字コードは UTF-8）。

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

```xml
<!-- 見積書.xml -->
<book>
  <sheet name="見積書">
    <head>
      <column address="B" width="16"/>
    </head>
    <cell address="A1" class="font-bold text-16">{{ customer }} 御中</cell>
    <table address="A3" class="border">
      <tr class="font-bold bg-[#DDEBF7]"><th>No</th><th>品名</th><th>単価</th><th>数量</th><th>金額</th></tr>
      {{#each items as item, i}}
      <tr>
        <td type="number">{{ i + 1 }}</td>
        <td>{{ item.name }}</td>
        <td type="number" format="#,##0">{{ item.price }}</td>
        <td type="number">{{ item.qty }}</td>
        <td type="number" format="#,##0">{{ item.price * item.qty }}</td>
      </tr>
      {{/each}}
    </table>
    {{#if note}}<cell address="A+2">備考: {{ note }}</cell>{{/if}}
  </sheet>
</book>
```

「ブックを作る」で `見積書_A社.yaml` を選ぶと、同じ名前の `見積書_A社.xlsx` ができます。

| | A | B | C | D | E |
|---|---|---|---|---|---|
| **1** | **株式会社A 御中** | | | | |
| **2** | | | | | |
| **3** | **No** | **品名** | **単価** | **数量** | **金額** |
| **4** | 1 | 部品A | 1,200 | 3 | 3,600 |
| **5** | 2 | 部品B | 800 | 5 | 4,000 |
| **6** | | | | | |
| **7** | 備考: 納期は受注後2週間 | | | | |

この先の短い例は、`見積書.xml` の一部だけを載せたものです。`<sheet>` の中に書き足すか、同じ番地のものと置き換えて試します。ファイル名の付いた例は、それだけで動きます。

このページで使う言葉は、次のとおりです。

| 言葉 | 意味 | 上の例 |
|---|---|---|
| キー | 値に付けた名前 | `customer`、`price` |
| リスト | `-` で並べたもの | `items` |
| 項目 | リストの1つ分 | 部品A の3行（`name`、`price`、`qty`） |
| まとまり | 字下げして、1つのキーの下に集めた値 | [YAMLの書き方](#yaml)の `customer` |

## 値を入れる `{{ 名前 }}`

```xml
<cell address="A1">{{ customer }} 御中</cell>       <!-- 株式会社A 御中 -->
<cell address="A2">全 {{ items.length }} 件</cell>   <!-- 全 2 件 -->
```

- まとまりの中の値は、`{{ customer.name }}` のように `.` でつないで使います（[YAMLの書き方](#yaml)の例）。`.` はいくつでもつなげます（`{{ item.size.w }}`）。
- `{{ リスト.length }}` はリストの件数です。
- 値に `&` や `<` があっても、そのまま書けます（XML で読める形に自動で直します）。
- 値がないときは空にして、ログに残します。

## 繰り返す `{{#each}}`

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

### 繰り返しの中のExcelの式（R1C1形式） {#r1c1}

ブックで数量を直したら金額も変わるようにするには、`{{ }}` の計算ではなく、Excel の式を入れます。繰り返す行の番地は決まっていないので、`=C4*D4` のようには書けません。`type="formula-r1c1"` を付けて、自分のセルから何行・何列離れているかで書きます。この書き方を R1C1 形式といいます。

```xml
<td type="formula-r1c1">=RC[-2]*RC[-1]</td>         <!-- 同じ行の、2つ左×1つ左 -->
<td type="formula-r1c1">=SUM(R[-3]C:R[-1]C)</td>    <!-- 同じ列の、3つ上から1つ上まで -->
```

`R` は行、`C` は列で、`[ ]` の中が離れている数（上と左はマイナス）です。`[ ]` を書かないと同じ行・同じ列、`R1C1` のように数だけ書くと決まった番地（`$A$1`）になります。Excel で開くと、ふつうの式（`=C4*D4`）で表示されます。

`見積書.xml` の金額のセルを、`<td type="formula-r1c1" format="#,##0">=RC[-2]*RC[-1]</td>` に置き換えて試せます。

`=B4*C4` のような A1 形式の番地は書けません。`#NAME?` になるか、別のセルを指します（`C4` は R1C1 では「4列目」と読まれます）。

### 決まった回数だけ繰り返す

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

### 日付を並べる `dates(開始日, 終了日)` {#dates}

`dates` は、開始日から終了日までの日付を、1日ずつ並べたリストを作る関数です。両方の日を含みます。

**例1: 当番表（1日を1行にする）**

```yaml
# 当番表.yaml
template: 当番表.xml
start: 2027-01-01
end: 2027-01-31
```

```xml
<!-- 当番表.xml -->
<book>
  <sheet name="当番表">
    <table address="A1" class="border">
      <tr class="font-bold bg-[#DDEBF7]"><th>日付</th><th class="w-14">担当</th></tr>
      {{#each dates(start, end) as day}}
      <tr><td type="date" format="m/d">{{ day }}</td><td></td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`当番表.yaml` を選ぶと、1/1 から 1/31 までの31行の表ができます。YAML の `end` を変えると、行の数も変わります。

**例2: ガントチャート（1日を1列にする）**

作業の期間に色を付けた予定表です。同じ日付を何度も使うので、[`{{const}}`](#const) で `days` という名前を付けています。

```yaml
# 予定表.yaml
template: 予定表.xml
start: 2027-02-01
end: 2027-02-12
tasks:
  - name: 設計
    start: 2027-02-01
    end: 2027-02-03
  - name: 実装
    start: 2027-02-04
    end: 2027-02-09
  - name: 試験
    start: 2027-02-10
    end: 2027-02-12
```

```xml
<!-- 予定表.xml -->
<book>
  <head>
    <!-- 4行目の日付が、開始（B列）から終了（C列）の間なら青く塗る -->
    <condition name="period">
      <highlight formula-r1c1="=AND(R4C>=RC2,RC3>=R4C)" class="bg-[#9BC2E6]" />
    </condition>
  </head>
  {{const days = dates(start, end)}}
  <sheet name="予定表">
    <cell address="A1" class="font-bold text-14">予定表（{{ days.length }}日間）</cell>
    <table address="A4" class="border">
      <tr class="font-bold bg-[#DDEBF7]">
        <th>作業</th><th>開始</th><th>終了</th>
        {{#each days as day}}<th type="date" format="d" class="w-4">{{ day }}</th>{{/each}}
      </tr>
      {{#each tasks as task}}
      <tr>
        <td>{{ task.name }}</td>
        <td type="date" format="m/d">{{ task.start }}</td>
        <td type="date" format="m/d">{{ task.end }}</td>
        {{#each days as day}}<td condition="period"/>{{/each}}
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

`予定表.yaml` を選ぶと、次のような表ができます（■ は青い背景の所です）。

| 作業 | 開始 | 終了 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 設計 | 2/1 | 2/3 | ■ | ■ | ■ | | | | | | | | | |
| 実装 | 2/4 | 2/9 | | | | ■ | ■ | ■ | ■ | ■ | ■ | | | |
| 試験 | 2/10 | 2/12 | | | | | | | | | | ■ | ■ | ■ |

色は[条件付き書式](/xml/condition)で付けているので、できたブックで開始日や終了日を直すと、色も変わります。

**決まり**

- 日付は `2027-01-01` の形になります。セルには `type="date"` を付け、見た目は `format` で決めます。
- 日数は `{{ days.length }}` です。`{{const}}` を使わずに、`{{ dates(start, end).length }}` とも書けます。
- 日付には、YAML の名前か、`'2027-01-01'` のように引用符で囲んだ日付を書きます。
- 日付のリストとして使えるのは、`{{#each}}` と `{{const}}` です。ほかの式の中では、`.length` を付けたときだけ使えます（`colspan="{{ dates(start, end).length + 3 }}"`）。
- 終了日が開始日より前なら、何も出しません。日付として読めないときも何も出さず、ログに残します。
- 名前のすぐ後ろに `(` があれば関数です。YAML に `dates` という値があっても、ぶつかりません。

> [!WARNING]
> 式の中では、日付を文字として比べます。`2027/1/9` と `2027-01-10` のように書き方が違うと、正しく比べられません。日付で色を変えるときは、条件付き書式を使います。

### 同じ値ごとにまとめる `group(リスト, 'キー')` {#group}

`group` は、リストの項目を、キーの値が同じものどうしにまとめる関数です。担当者ごとに見出しを付ける、部署ごとに件数を出す、のように使います。

```yaml
# 担当者別.yaml
template: 担当者別.xml
tasks:
  - name: 設計
    owner: 佐藤
  - name: 実装
    owner: 鈴木
  - name: 試験
    owner: 佐藤
```

```xml
<!-- 担当者別.xml -->
<book>
  <sheet name="担当者別">
    <table address="A1" class="border">
      {{#each group(tasks, 'owner') as g}}
      <tr class="font-bold bg-[#DDEBF7]"><td class="w-20">{{ g.key }}（{{ g.items.length }}件）</td></tr>
      {{#each g.items as task}}
      <tr><td>{{ task.name }}</td></tr>
      {{/each}}
      {{/each}}
    </table>
  </sheet>
</book>
```

`担当者別.yaml` を選ぶと、離れて書いた佐藤さんの2つの作業が、1つの見出しの下に集まります。

| | A |
|---|---|
| **1** | **佐藤（2件）** |
| **2** | 設計 |
| **3** | 試験 |
| **4** | **鈴木（1件）** |
| **5** | 実装 |

グループには、次の2つが入っています。

| 名前 | 中身 |
|---|---|
| `g.key` | まとめた値（`佐藤`） |
| `g.items` | その値の項目のリスト。`{{#each}}` で繰り返し、`g.items.length` で件数が分かる |

- キーは `'owner'` のように引用符で囲みます。まとまりの中のキーは `'owner.name'` と書けます。
- グループも項目も、リストに出てきた順に並びます。
- キーのない項目は、`g.key` が空のグループにまとまります。
- 値は文字として比べます。`佐藤` と `佐藤さん` は別のグループです。
- 2つのキーで分けるときは、`{{#each}}` の中に、もう1つ書きます（`{{#each group(g.items, 'phase') as p}}`）。
- グループの数は `{{ group(tasks, 'owner').length }}` です。
- `group(…)` と `dates(…)` は、書いた所を計算するたびにリストを作り直します（結果は同じです）。何度も使うときや、大きいリストを `{{#each}}` の中で使うときは、`{{const}}` で名前を付けておくと、作るのは1回で済みます。
- グループのリストとして使えるのは、[`dates`](#dates) と同じく `{{#each}}` と `{{const}}` です。コンポーネントには、`{{const}}` で名前を付けてから渡します。

  ```xml
  {{const by_owner = group(tasks, 'owner')}}
  <gantt-sheet groups="{{ by_owner }}" />
  ```

`dates` と組み合わせて、同じリストから担当者別と工程別のガントチャートを作る例が、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) にあります。ダウンロードした ZIP にも入っているので、すぐに試せます。

## 切り替える `{{#if}}`

`見積書_A社.yaml` の `note` の行を消すと、「備考」が出なくなります。

```xml
<!-- 値があるときだけ出す -->
{{#if note}}<cell address="A10">備考: {{ note }}</cell>{{/if}}

<!-- あるときとないときで変える -->
{{#if note}}<cell address="A10">{{ note }}</cell>{{:else}}<cell address="A10">備考なし</cell>{{/if}}

<!-- 上から順に調べて、最初に合ったところだけを出す（{{#each items as item}} の <tr> の中に書く） -->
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

## 式

`{{ }}` の中と `{{#if }}` の後ろには、計算や比べる式を書けます。

```xml
<td type="number">{{ i + 1 }}</td>                          <!-- No. を1から -->
<td type="number">{{ item.price * item.qty }}</td>          <!-- 3600、4000 -->
<cell address="A{{ items.length + 4 }}">備考</cell>          <!-- 表のすぐ下（A6） -->
<tr class="stripe-{{ i % 2 }}">…</tr>                       <!-- 1行おきに stripe-0 と stripe-1 -->

{{#if customer == "株式会社A"}}<cell address="D1">特別価格</cell>{{/if}}
{{#if 1000 > item.price}}<td>お買い得</td>{{/if}}            <!-- price が 1000 より小さい -->
{{#if item.qty >= 10 and item.price >= 1000}}<td>大口</td>{{/if}}
{{#if item.name == "部品A" or item.name == "部品C"}}<td>新商品</td>{{/if}}
<td>{{ item.qty > 0 ? item.qty : '-' }}</td>                <!-- 0 のときは「-」 -->
```

| 書き方 | 説明 |
|---|---|
| `+` `-` `*` `/` `%` `( )` | 計算。`%` は余り（`i % 2 == 0` で偶数） |
| `==` `!=` `>` `>=` | 比べる。「小さい」は左右を入れ替えて書きます（`&lt;` も使えます） |
| `and` `or` | かつ・または。`and` を `or` より先に計算します。小文字で書きます |
| `条件 ? 値 : 値` | 条件が成り立てば `?` の後ろ、成り立たなければ `:` の後ろの値にします。`and` と `or` より後に計算します |
| `123` / `"文字"` / `'文字'` / `名前` | 値 |
| `dates(開始日, 終了日).length` | [`dates`](#dates) の日数 |
| `group(リスト, 'キー').length` | [`group`](#group) のグループの数 |

- 数字でない値の計算と、0で割ったときは空にして、ログに残します。
- `and` と `or` は、左側で結果が決まれば右側を計算しません（`b != 0 and 10 / b > 1` は、`b` が0でもログに残りません）。
- `? :` の条件に名前だけを書いたときも、`{{#if 名前}}` と同じ決まりです。使わない方の値は計算しません。`: ` の後ろに、さらに `? :` を続けて書けます（`n == 1 ? 'a' : n == 2 ? 'b' : 'c'`）。
- `and` と `or` の両側に名前だけを書いたときは、`{{#if 名前}}` と同じ決まりで成り立つかを決めます（`{{#if note and urgent}}`）。リストは `items.length > 0` と書きます。
- 割り切れない割り算は、そのままの桁で入ります（`10 / 3` は `3.33333333333333`）。表示の桁は `format` で決めます。
- 名前にハイフンは使えません（`unit-price` ではなく `unit_price`）。`?` と `:` も使えません。
- `{{ }}` の計算の結果は、ブックを作ったときに決まります。ブックで数量を直したら金額も変わるようにしたいときは、[Excelの式](#r1c1)で書きます。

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
> `{{ customer }}` は値がないとログに残りますが、式の中のYAMLにない名前は、空として扱うだけです。`{{#if custmer == "株式会社A"}}` と書き間違えると、条件が黙って成り立たなくなります。YAMLの側の打ち間違いは、[値の宣言（param）](/template/param)を書いておくと、ログで見つけられます。

## 条件でクラスを付ける {#class}

`class` に `{{ 条件 ? 'クラス' : '' }}` を書くと、YAML の値でクラスを付けたり外したりできます。

```xml
<tr class="{{ item.qty >= 5 ? 'font-bold' : '' }}">…</tr>                            <!-- 5個以上の行だけ太字 -->
<tr class="{{ i % 2 == 1 ? 'bg-[#F2F2F2]' : '' }} {{ item.qty >= 5 ? 'font-bold' : '' }}">…</tr>
<td class="{{ item.price >= 1000 ? 'text-[#C00000]' : 'text-[#000000]' }}">…</td>
```

`見積書.xml` の `{{#each}}` のすぐ下にある `<tr>` を、1行目の `<tr class="…">` に置き換えると、数量が5の部品Bだけが太字になります。

- クラスの名前は `'…'` で囲みます（属性の `"` の中なので）。何も付けないときは `''` と書きます。
- 条件に使えるのは、YAML の値と `{{#each}}` の名前です。ブックでセルの値を直したときに色を変えたいなら、[条件付き書式](/xml/condition)を使います。

## 名前を付けて使い回す `{{const}}` {#const}

同じ計算を何度も書くときは、結果に名前を付けます。

```xml
{{const last = items.length + 3}}      <!-- 明細の最後の行。見出しが3行目なので、品物の数 + 3 -->
<cell address="D{{ last + 1 }}">合計</cell>
<cell address="E{{ last + 1 }}" type="formula" format="#,##0">=SUM(E4:E{{ last }})</cell>

{{#each items as item}}
{{const amount = item.price * item.qty}}
<tr><td>{{ item.name }}</td><td type="number">{{ amount }}</td><td type="number">{{ amount * 0.1 }}</td></tr>
{{/each}}
```

- 使えるのは、書いたところから、それを囲んでいる `{{#each}}` か `{{#if}}` の終わりまでです。囲んでいるものがなければ、ファイルの終わりまで使えます。`{{#each}}` の中では、1回ごとに計算し直します。
- `<sheet>` や `<table>` などのタグでは区切られません。シートごとに使うときは、別の名前を付けます。
- 値は後から変えられません。同じ名前をもう一度書くと中止します。
- YAML のリストやまとまりにも名前を付けられます（`{{const list = shop.items}}`）。
- 名前はファイルごとに別です。コンポーネントの中で同じ名前を使っても、お互いに影響しません。値を渡すときは属性を使います（`last="{{ last }}"`）。
- 色など、`class` の中で使う値には [`<var>`](/xml/class#alias) を使います。

### リストとまとまりを書く {#literal}

YAML を使わずに、XML の中にリスト `[ ]` とまとまり `{ }` を書けます。次の XML は、これだけでブックになります。

```xml
<!-- メニュー.xml -->
<book>
  {{const shop = {name: 'カフェ', tel: '03-0000-0000'}}}
  {{const menu = [
    {name: 'カフェラテ', price: 450},
    {name: 'ホットココア', price: 480}
  ]}}
  <sheet name="メニュー">
    <cell address="A1">{{ shop.name }}　TEL {{ shop.tel }}</cell>
    <table address="A3" class="border">
      {{#each menu as item}}
      <tr><td>{{ item.name }}</td><td>{{ item.price }}</td></tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

- 見出しの一覧や「未着手・対応中・完了」のように、**変わらない短いリスト**に使います。ブックごとに変わる値や、よく直す値は YAML に書きます。
- 文字は `'` か `"` で囲みます。数値と `true`、`false` は、そのまま書きます。日付は `'2027-01-31'` のように囲みます。
- リストとまとまりは、互いの中に入れられます。まとまりの途中で `}` が2つ続くときは、`} }` のように間を空けます（`}}` は `{{const}}` の終わりの印なので）。
- 値に、ほかの名前や計算は書けません。
- `[ ]` と `{ }` を書けるのは、`{{const}}` の `=` の後ろだけです。

## YAMLの書き方の決まり {#yaml}

ふだんは、次の3つの形だけで書けます。

```yaml
note: 納期は受注後2週間   # キー: 値（「:」の後ろに半角スペース）
customer:                 # まとまり。{{ customer.name }} で使う
  name: 株式会社A
  tel: 03-1234-5678
items:                    # リスト。{{#each items as item}} で使う
  - name: 部品A
    tags:                 # 項目の中のリスト（{{#each item.tags as tag}}）
      - 赤
      - 青
    size:                 # 項目の中のまとまり（{{ item.size.w }}）
      w: 10
      h: 20
```

細かい決まりは、次のとおりです。

- YAMLに書けるのは `キー: 値`、`- キー: 値` か `- 値` を並べたリスト、字下げした `キー: 値` のまとまり、`# コメント`、`"…"` か `'…'` で囲んだ値だけです。`[a, b]` や `{a: 1}` の形は使えません。
- 字下げの深さで、どのキーの下に入るかが決まります。同じ並びのキーは同じ深さにそろえます。ずれているときは「字下げが不正です」と出して中止します。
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
