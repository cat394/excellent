---
outline: 2
---

# 5. 日ごとのおかずを入れる

ごはんと味噌汁は、毎日つくります。決めるのは、おかずだけです。

## おかずを決める {#step1}

YAML に `plan` を足して、日付とおかずを並べます。

```yaml
# 春の献立.yaml
template: 献立帖.xml
title: 春の献立
start: 2027-04-05
end: 2027-04-11
plan: # [!code ++]
  - date: 2027-04-05 # [!code ++]
    dish: 焼き鮭 # [!code ++]
  - date: 2027-04-06 # [!code ++]
    dish: 菜の花のおひたし # [!code ++]
  - date: 2027-04-07 # [!code ++]
    dish: だし巻き卵 # [!code ++]
  - date: 2027-04-09 # [!code ++]
    dish: 菜の花のおひたし # [!code ++]
  - date: 2027-04-10 # [!code ++]
    dish: 焼き鮭 # [!code ++]
dishes:
  - name: ごはん
  # …
```

4/8 と 4/11 は、書いていません。決まっていない日や、作らない日は、書かなくてかまいません。

## 日付の合うおかずを探す {#step2}

「予定」シートの空のセルを、次のように変えます。

```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <var name="--line" value="#CFCCC2" />
    <class name="t-title" value="text-16 text-center align-middle h-45" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]" />
  </head>
  <sheet name="料理">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
  <sheet name="予定">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">一週間の予定</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>おかず</th></tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td></td> // [!code --]
        <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td> // [!code ++]
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

長いので、外側から順に読みます。

1. `{{#each dates(start, end) as day}}`：日付を1日ずつ
2. `{{#each plan as p}}`：`plan` を上から1つずつ見て
3. `{{#if p.date == day}}`：日付が、この行の日付と同じなら
4. `{{ p.dish }}`：おかずを入れる

`==` は、「同じなら」という意味です。くり返しの中にも、くり返しを書けます。

作ってみると、4/5(月) に焼き鮭、4/6(火) に菜の花のおひたしが入ります。4/8(木) は、合うものがないので、空のままです。

次は、2枚のシートにある[題名を部品にします](/courses/advanced/06-title)。

::: details ここまでのコード
```xml
<!-- 献立帖.xml -->
<book>
  <head>
    <var name="--ink" value="#316745" />
    <var name="--main" value="#E2EEDA" />
    <var name="--line" value="#CFCCC2" />
    <class name="t-title" value="text-16 text-center align-middle h-45" />
    <class name="t-table" value="align-middle border border-[--line]" />
    <class name="t-head" value="text-center h-24 text-[--ink] bg-[--main]" />
  </head>
  <sheet name="料理">
    <head>
      <column address="A:B" width="24"/>
      <column address="C" width="12"/>
    </head>
    <cell address="A1" colspan="3" class="t-title">{{ title }}</cell>
    <table address="A3" class="t-table">
      <tr class="t-head">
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
  <sheet name="予定">
    <head>
      <column address="A" width="16"/>
      <column address="B" width="30"/>
    </head>
    <cell address="A1" colspan="2" class="t-title">一週間の予定</cell>
    <table address="A3" class="t-table">
      <tr class="t-head"><th>日付</th><th>おかず</th></tr>
      {{#each dates(start, end) as day}}
      <tr class="h-24 text-center">
        <td type="date" format="m/d([$-411]aaa)">{{ day }}</td>
        <td>{{#each plan as p}}{{#if p.date == day}}{{ p.dish }}{{/if}}{{/each}}</td>
      </tr>
      {{/each}}
    </table>
  </sheet>
</book>
```

```yaml
# 春の献立.yaml
template: 献立帖.xml
title: 春の献立
start: 2027-04-05
end: 2027-04-11
plan:
  - date: 2027-04-05
    dish: 焼き鮭
  - date: 2027-04-06
    dish: 菜の花のおひたし
  - date: 2027-04-07
    dish: だし巻き卵
  - date: 2027-04-09
    dish: 菜の花のおひたし
  - date: 2027-04-10
    dish: 焼き鮭
dishes:
  - name: ごはん
    picture: images/gohan.png
    minutes: 60
  - name: 豆腐の味噌汁
    picture: images/misoshiru.png
    minutes: 15
  - name: 焼き鮭
    picture: images/yakizake.png
    minutes: 20
  - name: 菜の花のおひたし
    picture: images/nanohana.png
    minutes: 10
  - name: だし巻き卵
    picture: images/dashimaki.png
    minutes: 15
```
:::
