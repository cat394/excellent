---
outline: 2
---

# 1. できあがりを見る

このコースでは、2泊3日の旅のしおりを作ります。行く所の写真を入れて、日にちごとに予定をまとめます。

<style>
.soft { background: rgba(170, 150, 90, 0.13); }
.photo { width: 150px; max-width: none; }
</style>

<div class="sheet">
<table style="min-width: 680px">
<thead><tr><td></td><th scope="col">A</th><th scope="col">B</th><th scope="col">C</th><th scope="col">D</th><th scope="col">E</th></tr></thead>
<tbody>
<tr class="title"><th scope="row">1</th><td colspan="5">春の京都</td></tr>
<tr><th scope="row">2</th><td>持ち物へ</td><td></td><td></td><td></td><td></td></tr>
<tr class="head"><th scope="row">3</th><td>日にち</td><td>時間</td><td>行き先</td><td>写真</td><td>メモ</td></tr>
<tr><th scope="row">4</th><td rowspan="4">4月9日（金）<br><small>東山</small></td><td class="soft">9:00</td><td class="soft">東京駅 → 京都駅</td><td class="soft"><img class="photo" src="@examples/trip/images/fuji.jpg" alt="車窓から見た富士山"></td><td class="soft"><b style="color:#B4532A">要予約</b> 新幹線。富士山の見える席</td></tr>
<tr><th scope="row">5</th><td>12:00</td><td><a href="https://www.google.com/maps/search/鴨川">鴨川</a></td><td><img class="photo" src="@examples/trip/images/kamogawa.jpg" alt="鴨川"></td><td>川べりでお弁当を食べる</td></tr>
<tr><th scope="row">6</th><td>14:00</td><td><a href="https://www.google.com/maps/search/清水寺">清水寺</a></td><td><img class="photo" src="@examples/trip/images/kiyomizu.jpg" alt="清水寺の塔"></td><td>坂が多いので、歩きやすい靴で行く。雨が降ったら、先に三十三間堂へ行く</td></tr>
<tr><th scope="row">7</th><td class="soft">17:00</td><td class="soft">東山の宿に泊まる</td><td class="soft"></td><td class="soft"></td></tr>
<tr><th scope="row">8</th><td rowspan="4">4月10日（土）<br><small>嵐山</small></td><td class="soft">9:30</td><td class="soft">京都駅 → 嵯峨嵐山駅</td><td class="soft"></td><td class="soft"></td></tr>
<tr><th scope="row">9</th><td>10:00</td><td><a href="https://www.google.com/maps/search/渡月橋">渡月橋</a></td><td><img class="photo" src="@examples/trip/images/togetsukyo.jpg" alt="渡月橋"></td><td>橋を渡った先の公園で休む</td></tr>
<tr><th scope="row">10</th><td>12:00</td><td><a href="https://www.google.com/maps/search/天龍寺">天龍寺</a></td><td><img class="photo" src="@examples/trip/images/tenryuji.jpg" alt="天龍寺の建物"></td><td></td></tr>
<tr><th scope="row">11</th><td class="soft">17:00</td><td class="soft">東山の宿に泊まる</td><td class="soft"></td><td class="soft"></td></tr>
<tr><th scope="row">12</th><td rowspan="2">4月11日（日）<br><small>京都駅の近く</small></td><td>10:00</td><td><a href="https://www.google.com/maps/search/東寺">東寺</a></td><td><img class="photo" src="@examples/trip/images/toji.jpg" alt="東寺の塔と新幹線"></td><td></td></tr>
<tr><th scope="row">13</th><td class="soft">14:00</td><td class="soft">京都駅 → 東京駅</td><td class="soft"></td><td class="soft"><b style="color:#B4532A">要予約</b> 乗る前に、駅でお土産を買う</td></tr>
</tbody>
</table>
</div>

シートは、3枚あります。

| シート | 中身 |
|---|---|
| 予定 | 上の表。写真が入り、行き先を押すと、地図のページが開く |
| 宿 | 宿の電話番号と、入れる時間 |
| 持ち物 | 種類ごとに分けた、持って行く物。`□` に印を付けられる |

## 始める前に {#before}

このコースは、[基礎①](/courses/basics-1/01-open)から[基礎④](/courses/basics-4/01-open)までの内容を、説明なしで使います。まだのときは、先に読んでください。

前のコースで作ったファイルは使いません。

## 完成したブックを作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`trip` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`春の京都.yaml` を選びます。

同じフォルダーに `春の京都.xlsx` ができて、開きます。

## 遊んでみる {#play}

- 「予定」シートの「持ち物へ」を押すと、「持ち物」シートに移ります。
- 清水寺を押すと、ブラウザーで地図のページが開きます。

## この先の章 {#chapters}

- [2. もとになるブックを用意する](/courses/layout/02-base)
- [3. 1日の予定を並べる](/courses/layout/03-plans)
- [4. 日にちのセルをつなげる](/courses/layout/04-rowspan)
- [5. 予定の書き方を種類によって変える](/courses/layout/05-else)
- [6. 移動と宿の行に色を付ける](/courses/layout/06-choose)
- [7. メモを読みやすくする](/courses/layout/07-memo)
- [8. 宿と持ち物のシートを足す](/courses/layout/08-sheets)
- [9. セルにリンクを付ける](/courses/layout/09-link)
- [10. しおりを横向きに印刷する](/courses/layout/10-print)

次は、[もとになるブックを用意します](/courses/layout/02-base)。
