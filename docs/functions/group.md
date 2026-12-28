# 同じ値ごとにまとめる（group）

`group(リスト, 'キー')` は、キーの値が同じ項目をまとめて、グループのリストを返します。担当者ごとに見出しを付ける、部署ごとに件数を出す、というときに使います。

## 担当者ごとに見出しを付ける {#example}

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
      <tr class="font-bold bg-[#E2EEDA]">
        <td class="w-20">{{ g.key }}（{{ g.items.length }}件）</td>
      </tr>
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

## グループの中身 {#items}

グループには、次の2つが入っています。

| 名前 | 中身 |
|---|---|
| `g.key` | まとめた値（`佐藤`） |
| `g.items` | その値の項目のリスト |

## まとめ方の決まり {#rule}

- キーは、`'owner'` のように囲みます。まとまりの中のキーは、`'owner.name'` と書けます。
- グループも項目も、リストに出てきた順に並びます。
- 値は、文字として比べます。`佐藤` と `佐藤さん` は、別のグループです。
- キーのない項目は、`g.key` が空のグループにまとまります。
- 2つのキーで分けるときは、`{{#each}}` の中に、もう1つ書きます（`{{#each group(g.items, 'phase') as p}}`）。
- グループの数は、`{{ group(tasks, 'owner').length }}` です。

## ガントチャートと組み合わせる {#gantt}

[`dates`](/functions/dates) と組み合わせて、同じリストから担当者別と工程別のガントチャートを作る例が、[`examples/gantt`](https://github.com/cat394/excellent/tree/main/examples/gantt) にあります。ダウンロードした ZIP にも入っています。
