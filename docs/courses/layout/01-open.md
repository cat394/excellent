---
outline: 2
---

# 1. できあがりを見る

このコースでは、2泊3日の旅のしおりを作ります。行く所の写真を入れて、日にちごとに予定をまとめます。

<style>
.soft { background: rgba(170, 150, 90, 0.13); }
.photo { width: 150px; max-width: none; }
</style>

<table>
<thead><tr><th>日にち</th><th>時間</th><th>行き先</th><th>写真</th><th>メモ</th></tr></thead>
<tbody>
<tr><td rowspan="4">4月9日（金）<br><small>東山</small></td><td class="soft">9:00</td><td class="soft">東京駅 → 京都駅</td><td class="soft"><img class="photo" src="../../../examples/trip/images/fuji.jpg" alt="車窓から見た富士山"></td><td class="soft"><b style="color:#B4532A">要予約</b> 新幹線。富士山の見える席</td></tr>
<tr><td>12:00</td><td><a href="https://www.google.com/maps/search/鴨川">鴨川</a></td><td><img class="photo" src="../../../examples/trip/images/kamogawa.jpg" alt="鴨川"></td><td>川べりでお弁当を食べる</td></tr>
<tr><td>14:00</td><td><a href="https://www.google.com/maps/search/清水寺">清水寺</a></td><td><img class="photo" src="../../../examples/trip/images/kiyomizu.jpg" alt="清水寺の塔"></td><td>坂が多いので、歩きやすい靴で行く。雨が降ったら、先に三十三間堂へ行く</td></tr>
<tr><td class="soft">17:00</td><td class="soft">東山の宿に泊まる</td><td class="soft"></td><td class="soft"></td></tr>
<tr><td rowspan="4">4月10日（土）<br><small>嵐山</small></td><td class="soft">9:30</td><td class="soft">京都駅 → 嵯峨嵐山駅</td><td class="soft"></td><td class="soft"></td></tr>
<tr><td>10:00</td><td><a href="https://www.google.com/maps/search/渡月橋">渡月橋</a></td><td><img class="photo" src="../../../examples/trip/images/togetsukyo.jpg" alt="渡月橋"></td><td>橋を渡った先の公園で休む</td></tr>
<tr><td>12:00</td><td><a href="https://www.google.com/maps/search/天龍寺">天龍寺</a></td><td><img class="photo" src="../../../examples/trip/images/tenryuji.jpg" alt="天龍寺の建物"></td><td></td></tr>
<tr><td class="soft">17:00</td><td class="soft">東山の宿に泊まる</td><td class="soft"></td><td class="soft"></td></tr>
<tr><td rowspan="2">4月11日（日）<br><small>京都駅の近く</small></td><td>10:00</td><td><a href="https://www.google.com/maps/search/東寺">東寺</a></td><td><img class="photo" src="../../../examples/trip/images/toji.jpg" alt="東寺の塔と新幹線"></td><td></td></tr>
<tr><td class="soft">14:00</td><td class="soft">京都駅 → 東京駅</td><td class="soft"></td><td class="soft"><b style="color:#B4532A">要予約</b> 乗る前に、駅でお土産を買う</td></tr>
</tbody>
</table>

シートは、3枚あります。

| シート | 中身 |
|---|---|
| 予定 | 上の表。写真が入り、行き先を押すと、地図のページが開く |
| 宿 | 宿の電話番号と、入れる時間 |
| 持ち物 | 種類ごとに分けた、持って行く物 |

## 始める前に {#before}

このコースは、[初級](/courses/beginner/01-open)と[中級](/courses/intermediate/01-open)の内容と、[上級の3章](/courses/advanced/03-yaml)の YAML を、説明なしで使います。まだのときは、先に読んでください。上級の4章からは、読んでいなくても大丈夫です。

前のコースで作ったファイルは使いません。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`trip` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`春の京都.yaml` を選びます。

同じフォルダーに `春の京都.xlsx` ができて、開きます。

## 触ってみる {#play}

- 「予定」シートの「持ち物へ」を押すと、「持ち物」シートに移ります。
- 清水寺を押すと、ブラウザーで地図のページが開きます。

## この先の章 {#chapters}

| 章 | 使えるようになるもの |
|---|---|
| [2. もとになるブックを用意する](/courses/layout/02-base) | （準備） |
| [3. 1日の予定を並べる](/courses/layout/03-plans) | 配列の中の配列 |
| [4. 日にちのセルをつなげる](/courses/layout/04-rowspan) | `rowspan` |
| [5. 種類によって書き方を変える](/courses/layout/05-else) | `{{:else if}}` と `{{:else}}` |
| [6. 移動と宿の行に色を付ける](/courses/layout/06-choose) | `? :` と `or` |
| [7. メモを読みやすくする](/courses/layout/07-memo) | `wrap`、`<span>`、`<br/>` |
| [8. 宿と持ち物のシートを足す](/courses/layout/08-sheets) | シート見出しの色 |
| [9. リンクを付ける](/courses/layout/09-link) | `link` |
| [10. 横向きに印刷する](/courses/layout/10-print) | 紙の向きと、ヘッダー |

次は、[もとになるブックを用意します](/courses/layout/02-base)。
