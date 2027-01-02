---
outline: 2
---

<script setup>
import HouseholdChart from '../../figures/HouseholdChart.vue'
</script>

# 1. できあがりを見る

このコースでは、1か月の家計簿を作ります。買った物を書いておくと、分類ごとの合計とグラフができます。

<HouseholdChart kind="named" />
<HouseholdChart kind="months" />
<HouseholdChart kind="pie" />

シートは、2枚あります。

| シート | 中身 |
|---|---|
| 記録 | 1か月に使ったお金の一覧 |
| まとめ | 分類ごとの合計、月ごとの合計と、上の3つのグラフ |

## 始める前に {#before}

このコースは、[基礎①](/courses/basics-1/01-open)から[基礎④](/courses/basics-4/01-open)までの内容を、説明なしで使います。まだのときは、先に読んでください。

前のコースで作ったファイルは使いません。

## 完成したブックを作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`household` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`4月の家計.yaml` を選びます。

同じフォルダーに `4月の家計.xlsx` ができて、開きます。

## 遊んでみる {#play}

- 「記録」シートの、4/1 の米の金額を `3480` から `9000` に変えます。「まとめ」シートを開くと、食費の合計が増え、グラフの棒も伸びています。
- 「記録」シートの「分類」の ▼ を押し、`食費` だけにチェックを付けます。食費の行だけが残ります。

## この先の章 {#chapters}

- [2. もとになるブックを用意する](/courses/chart/02-base)
- [3. 長い表を見やすくする](/courses/chart/03-long)
- [4. 支出を分類ごとに合計する](/courses/chart/04-group)
- [5. 棒グラフを作る](/courses/chart/05-bar)
- [6. グラフにタイトルと数字を付ける](/courses/chart/06-label)
- [7. 予算の線を重ねる](/courses/chart/07-line)
- [8. 割合を円グラフにする](/courses/chart/08-pie)
- [9. 家計簿を印刷する](/courses/chart/09-print)

次は、[もとになるブックを用意します](/courses/chart/02-base)。
