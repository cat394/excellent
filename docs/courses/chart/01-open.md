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

このコースは、[基礎①](/courses/basics-1/01-open)、[基礎②](/courses/basics-2/01-open)、[基礎③](/courses/basics-3/01-open)の内容と、[上級の3章](/courses/advanced/03-yaml)の YAML を、説明なしで使います。まだのときは、先に読んでください。上級の4章からは、読んでいなくても大丈夫です。

前のコースで作ったファイルは使いません。

## 完成品を作ってみる {#start}

1. ダウンロードした ZIP の `examples` フォルダーから、`household` フォルダーをデスクトップなどにコピーします。

2. `excellent.xlsm` の「ブックを作る」を押し、`4月の家計.yaml` を選びます。

同じフォルダーに `4月の家計.xlsx` ができて、開きます。

## 触ってみる {#play}

- 「記録」シートの、4/1 の米の金額を `3480` から `9000` に変えます。「まとめ」シートを開くと、食費の合計が増え、グラフの棒も伸びています。
- 「記録」シートの「分類」の ▼ を押し、`食費` だけにチェックを付けます。食費の行だけが残ります。

## この先の章 {#chapters}

| 章 | 使えるようになるもの |
|---|---|
| [2. もとになるブックを用意する](/courses/chart/02-base) | （準備） |
| [3. 長い表を見やすくする](/courses/chart/03-long) | 見出しの固定と、絞り込み |
| [4. 分類ごとに合計する](/courses/chart/04-group) | 関数 |
| [5. 棒グラフを作る](/courses/chart/05-bar) | `<chart>` と `<bar>` |
| [6. 題名と数字を付ける](/courses/chart/06-label) | グラフの題名、単位、数字 |
| [7. 予算の線を重ねる](/courses/chart/07-line) | `<line>` |
| [8. 割合を円グラフにする](/courses/chart/08-pie) | `<pie>` |
| [9. 印刷する](/courses/chart/09-print) | ページ番号と、見出しのくり返し |

次は、[もとになるブックを用意します](/courses/chart/02-base)。
