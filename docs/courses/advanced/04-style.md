---
outline: 2
---

# 4. 色と見た目に名前を付ける

表の見出しには、`class="text-center h-24 text-[#316745] bg-[#E2EEDA]"` と書いています。シートを増やすたびに、この長い組み合わせを写すことになります。名前を付けて、短く書けるようにします。

## 名前を付ける {#step1}

`<book>` のすぐ下に `<head>` を足して、色と、クラスの組み合わせに名前を付けます。使う所は、その名前に置き換えます。

```xml
<!-- 献立帖.xml -->
<book>
  <head> // [!code ++]
    <var name="--ink" value="#316745" /> // [!code ++]
    <var name="--main" value="#E2EEDA" /> // [!code ++]
    <var name="--line" value="#CFCCC2" /> // [!code ++]
    <class name="t-title" value="text-16 text-center align-middle h-45" /> // [!code ++]
    <class name="t-table" value="align-middle border border-[--line]" /> // [!code ++]
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]" /> // [!code ++]
  </head> // [!code ++]
  <sheet name="料理">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="text-16 text-center align-middle h-45">{{ title }}</cell> // [!code --]
    <table address="A3" class="align-middle border border-[#CFCCC2]"> // [!code --]
      <tr class="text-center h-24 text-[#316745] bg-[#E2EEDA]"> // [!code --]
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell> // [!code ++]
    <table address="A3" class="t-table"> // [!code ++]
      <tr class="t-head"> // [!code ++]
        <th>絵</th><th>料理</th><th>時間</th>
      </tr>
      {{#each dishes as dish}}
      <tr>
        <td><img src="{{ dish.picture }}" height="3.3"/></td>
        <td>{{ dish.name }}</td>
        <td class="text-center" format='0"分"'>{{ dish.minutes }}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

作ってみると、見た目は前と同じです。書く量だけが減りました。

## 2つの違い {#difference}

| | 名前を付ける相手 | 使い方 |
|---|---|---|
| `<var>` | 色などの**値1つ** | `bg-[--main]` のように、`[ ]` の中に書く |
| `<class>` | **クラスの組み合わせ** | `class="t-head"` のように、そのまま書く |

`{{const}}` も値に名前を付けますが、コンポーネントの中までは届きません。ここの色は、後の章で作るコンポーネントでも使うので、`<var>` で名前を付けます。

`<var>` の名前は、`--` で始めます。ここでは、次の3つの色を決めました。

- `--ink`：見出しの文字
- `--main`：見出しの背景
- `--line`：表の線

`<class>` の中でも、`<var>` の名前を使えます。`t-head` は `--ink` と `--main` を使っているので、`--main` の色を変えると、`t-head` を付けた見出しの色も変わります。

## 遊んでみる {#play}

3つの色を、桜のような色に変えてみてください。

```xml
<var name="--ink" value="#9E3D3F" />
<var name="--main" value="#F1E2E0" />
<var name="--line" value="#DDD0CC" />
```

試し終わったら、緑に戻しておきます。次は、[一週間の日付を並べます](/courses/advanced/05-dates)。
