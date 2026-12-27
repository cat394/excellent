---
outline: 2
---

# 5. 売上を計算する

初心者編 ●●●● ・ **中級者編 ●○○** ・ 上級者編 ○○○

ここから中級者編です。メニューの商品が今週いくつ売れて、いくらもうかったのかを計算します。

| | A | B | C | D | E | F | G |
|---|---|---|---|---|---|---|---|
| **3** | **商品** | **値段** | **原価** | **売れた数** | **売上** | **材料費** | **もうけ** |
| **4** | カフェラテ | 450円 | 120円 | 80 | 36,000円 | 9,600円 | 26,400円 |
| **5** | ホットココア | 480円 | 140円 | 45 | 21,600円 | 6,300円 | 15,300円 |
| **6** | いちごのパンケーキ | 620円 | 220円 | 50 | 31,000円 | 11,000円 | 20,000円 |
| **7** | たまごマフィン | 550円 | 200円 | 40 | 22,000円 | 8,000円 | 14,000円 |
| **8** | | | | **合計** | **110,600円** | **34,900円** | **75,700円** |

## 段階1: 売上シートを足す {#step1}

初心者編で覚えた書き方だけで、表の形は作れます。`カフェ.xml` のいちばん下にある `</book>` のすぐ上に、次のコードを貼り付けます。

```xml
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td></td>
        <td></td>
        <td></td>
      </tr>
      {{/each}}
    </table>
  </sheet>
```

`ねこのひるねカフェ.yaml` を選んで作ると、「売上」シートが増えます。右の3列は、まだ空です。

この章では、この `<sheet name="売上">` から `</sheet>` までを、段階ごとに置き換えていきます。

## 段階2: 売上を計算する {#step2}

### まず、知っているやり方で

Excel なら、カフェラテの売上は `=B4*D4` です。2章と同じように、`type="formula"` で書きます。1つ目の `<td></td>` を、次の行に置き換えて作ってみてください。

```xml
<td type="formula" format='#,##0"円"'>=B4*D4</td>
```

### 困ったこと

**どの商品も、売上が 36,000円になりました。** 式はくり返しの中にあるので、4行とも同じ `=B4*D4` になり、全部がカフェラテを計算しています。

### 解決: 自分のセルから見た場所で書く

「B4」のような番地ではなく、「3つ左」のように、自分のセルから見た場所で書きます。それには、`type="formula-r1c1"` を使います。さっきの行を、次の行に置き換えます。

```xml
<td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
```

`RC[-3]` は「同じ行の3つ左」、`RC[-1]` は「同じ行の1つ左」です。売上の列から見ると、3つ左が値段、1つ左が売れた数です。

今度は、商品ごとの売上が出ました。どの行も同じ式ですが、「自分から見て3つ左」なので、それぞれの行の値段を見ます。

材料費ともうけも、同じように書けます。

| 計算したいこと | 式 | 意味 |
|---|---|---|
| 材料費 ＝ 原価 × 売れた数 | `=RC[-3]*RC[-2]` | 3つ左 × 2つ左 |
| もうけ ＝ 売上 − 材料費 | `=RC[-2]-RC[-1]` | 2つ左 − 1つ左 |

残りの2つの `<td></td>` も置き換えると、次のようになります。

```xml {17-19}
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
```

できたブックで「売れた数」を書き換えると、売上ともうけも変わります。

## 段階3: 合計を出す {#step3}

### まず、知っているやり方で

商品は4つなので、合計は「4つ上から1つ上まで」です。`{{/each}}` と `</table>` の間に、次の行を足します。

```xml
<tr class="font-bold h-28 bg-[{{ theme.total }}]">
  <td colspan="4" class="text-right">合計</td>
  <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-4]C:R[-1]C)</td>
  <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-4]C:R[-1]C)</td>
  <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-4]C:R[-1]C)</td>
</tr>
```

`R[-4]C` は「同じ列の4つ上」、`R[-1]C` は「同じ列の1つ上」です。

売上の合計は 110,600円。正しく出ました。

### 困ったこと

YAML の `menu` に、新しい商品を足して作り直してみてください。

```yaml
  - name: レモンスカッシュ
    note: 練習用に足した商品
    photo: images/latte.jpg
    price: 500
    cost: 100
    sold: 20
```

売上の合計が 84,600円に**減りました**。商品は5つになったのに、足しているのは4行分だけです。いちばん上のカフェラテが、合計から抜けています。エラーも出ないので、気付かないまま使ってしまうかもしれません。

### 解決: 商品の数を数えさせる

`{{ menu.length }}` は、`menu` に書いた商品の数です。4 の代わりに、これを書きます。

```xml
<td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
```

合計の3つのセルを、全部この行に置き換えます。

```xml {22-26}
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item}}
      <tr class="h-24">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
```

合計が 120,600円になりました。何個足しても、正しく計算されます。確かめたら、足した商品は消しておきます。

## 段階4: 横に長い表を読みやすくする {#step4}

### 困ったこと

列が7つもあると、右の「もうけ」がどの商品のものか、目で追いにくくなります。1行おきに色を付けたいのですが、`<tr>` はくり返しているので、色を書くと全部の行に付いてしまいます。

### 解決: くり返しの番号を使う

くり返しの始まりを、次のように変えます。

```xml
{{#each menu as item, i}}
```

`i` には、0、1、2、3 と、くり返しの番号が入ります。これを使って、1行おきに色を付けます。

```xml
<tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }}">
```

`i % 2 == 1` は、「2で割った余りが1」という意味です。1と3のときに成り立つので、1行おきに薄いクリーム色になります。

```xml {11-12}
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }}">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
```

**売上シートのできあがりです。** 次は、店で働くバイトの[シフトを組みます](/guide/06-cafe-shift)。

## ここまでのコード {#full}

::: details カフェ.xml の全体（5章まで）
```xml
<!-- カフェ.xml -->
<book>
  <sheet name="メニュー">
    <head>
      <column address="A" width="24"/>
      <column address="B" width="24"/>
      <column address="C" width="42"/>
      <column address="D" width="12"/>
    </head>
    <cell address="A1" colspan="4" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">{{ shop }}　メニュー</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>写真</th><th>商品</th><th>ひとこと</th><th>値段</th>
      </tr>
      {{#each menu as item}}
      <tr class="{{ item.recommend ? 'font-bold bg-[#FAD4D8]' : '' }}">
        <td><img src="{{ item.photo }}" height="3.3"/></td>
        <td>{{#if item.recommend}}★ {{/if}}{{ item.name }}</td>
        <td>{{ item.note }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
  <sheet name="売上">
    <head>
      <column address="A" width="24"/>
      <column address="B:G" width="12"/>
    </head>
    <cell address="A1" colspan="7" class="font-bold text-16 text-center align-middle h-45 text-[#FFFFFF] bg-[{{ theme.main }}]">今週の売上</cell>
    <table address="A3" class="align-middle border border-[{{ theme.line }}]">
      <tr class="font-bold text-center h-24 text-[#FFFFFF] bg-[{{ theme.main }}]">
        <th>商品</th><th>値段</th><th>原価</th><th>売れた数</th><th>売上</th><th>材料費</th><th>もうけ</th>
      </tr>
      {{#each menu as item, i}}
      <tr class="h-24 {{ i % 2 == 1 ? 'bg-[#FBF3E4]' : '' }}">
        <td>{{ item.name }}</td>
        <td format='#,##0"円"'>{{ item.price }}</td>
        <td format='#,##0"円"'>{{ item.cost }}</td>
        <td class="text-center">{{ item.sold }}</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-1]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-3]*RC[-2]</td>
        <td type="formula-r1c1" format='#,##0"円"'>=RC[-2]-RC[-1]</td>
      </tr>
      {{/each}}
      <tr class="font-bold h-28 bg-[{{ theme.total }}]">
        <td colspan="4" class="text-right">合計</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
        <td type="formula-r1c1" format='#,##0"円"'>=SUM(R[-{{ menu.length }}]C:R[-1]C)</td>
      </tr>
    </table>
  </sheet>
</book>
```
:::
