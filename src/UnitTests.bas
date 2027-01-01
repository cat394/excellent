Attribute VB_Name = "UnitTests"
Option Explicit
' マクロの一覧に出さない（RunTests から実行する）
Option Private Module

' 単体テスト。決まりごとを1つずつ、1行で確かめる
' 開発用のブック excellent-dev.xlsm に取り込み、RunTests から実行する。結果は「テスト」シートに書く
'
' テストを足すときは、Test… の Sub に1行足す。Sub を新しく作ったら、RunUnitTests にも足す
'   CheckEqual         名前, 実際の値, 期待する値
'   CheckRender        名前, テンプレート, YAML, 期待する結果（ログに問題が出ないことも確かめる）
'   CheckRenderProblem 名前, テンプレート, YAML, 期待する結果, ログに出る問題の一部
'   CheckRenderError   名前, テンプレート, YAML, エラーの説明の一部
'   CheckError         名前, エラーの説明, エラーの説明の一部（On Error Resume Next で呼んだ後に使う）
'   CheckRuleError     名前, <rule>のXML, エラーの説明の一部
'   CheckHighlightError 名前, <highlight>のXML, エラーの説明の一部
'   CheckPrintError    名前, <print>のXML, エラーの説明の一部
'   CheckLines         名前, 範囲, 上, 下, 左, 右, 内側の線（線は LineText で書く）
' ブックを作って確かめるときは、BuildSheet に<sheet>の中のXMLを渡し、できたシートの値や書式を CheckEqual で比べる。属性は ' で囲むと書きやすい
' VBAの文字列の中の " は "" と書く。YAMLの改行は vbLf でつなぐ

' 結果の「テスト」の列に書く、テストのまとまりの名前
Private m_group As String

Public Sub RunUnitTests()
    ' 道具の外でエラーになっても、ほかのテストの結果は残す
    On Error GoTo Failed
    Common.StartLog "単体テスト"
    TestExpression
    TestCompare
    TestLogic
    TestIf
    TestEach
    TestIndex
    TestDates
    TestGroup
    TestConst
    TestDeclaration
    TestLiteral
    TestMistakes
    TestPlaces
    TestText
    TestYaml
    TestColor
    TestFontSize
    TestSizeText
    TestRule
    TestHighlight
    TestDefinitionOrder
    TestPrint
    TestAddresses
    TestSpans
    TestValues
    TestBorders
    TestSave
    TestCellValues
    TestSizes
    TestImages
    TestAlign
    TestFormat
    TestFontClasses
    TestClassAndVar
    TestSpanFont
    TestBorderClasses
    TestLinks
    TestFreeze
    TestTables
    TestRuleCells
    TestPageSetup
    TestBelow
    TestConditions
    TestNames
    TestPageBreaks
    TestTabColor
    TestFilter
    TestCellImages
    TestCallouts
    TestDateCells
    TestChartData
    TestChartOtherSheet
    TestChartKinds
    TestChartTitleAndLegend
    TestChartLabels
    TestChartColors
    TestChartAxes
    TestChartAxisPosition
    TestChartInCell
    TestChartSheets
    Exit Sub

Failed:
    AddResult "最後まで実行できる", False, Err.Description
End Sub

' ---------------------------------------------------------------- テスト

Private Sub TestExpression()
    m_group = "式"
    CheckRender "掛け算を先に計算する", "{{ 1 + 2 * 3 }}", "", "7"
    CheckRender "( ) の中を先に計算する", "{{ (1 + 2) * 3 }}", "", "9"
    CheckRender "割り算", "{{ 7 / 2 }}", "", "3.5"
    CheckRender "余り", "{{ 7 % 3 }}", "", "1"
    CheckRender "余りの符号は割られる数に合わせる", "{{ -7 % 3 }}", "", "-1"
    CheckRender "YAMLの値で計算する", "{{ 番号 + 1 }}", "番号: 4", "5"
    CheckRenderProblem "数字でない値は空にする", "{{ a + 1 }}", "a: x", "", "数字でない値"
    CheckRenderProblem "0で割ると空にする", "{{ 1 / 0 }}", "", "", "0で割ろう"
    CheckRenderProblem "最後に値がないと、空にしてログに残す", "{{ 1 + }}", "", "", "最後に値が足りません"
    CheckRenderProblem ") がないと、空にしてログに残す", "{{ (1 + 2 }}", "", "", "「)」が足りません"
    CheckRenderProblem "文字を閉じないと、空にしてログに残す", "{{ a == ""x }}", "a: 1", "", "文字を閉じる"
    CheckRenderProblem "読めない記号は、空にしてログに残す", "{{ 1 + * 2 }}", "", "", "書き方が分かりません"
    CheckRenderProblem "式の中の配列は空にする", "{{ items == """" }}", "items:" & vbLf & "  - a", "true", "配列かオブジェクト"
    CheckRender "引き算を続ける", "{{ 10 - 2 - 3 }}", "", "5"
    CheckRender "掛け算と割り算を続ける", "{{ 12 / 2 * 3 }}", "", "18"
    CheckRenderProblem "配列は計算できない", "{{ items + 1 }}", "items:" & vbLf & "  - 1", "", "数字でない値"
End Sub

Private Sub TestCompare()
    m_group = "比べる"
    CheckRender ">", "{{#if 3 > 2}}y{{:else}}n{{/if}}", "", "y"
    CheckRender ">=", "{{#if 2 >= 2}}y{{:else}}n{{/if}}", "", "y"
    CheckRender "&lt; は < として読む", "{{#if 1 &lt; 2}}y{{:else}}n{{/if}}", "", "y"
    CheckRender "文字と比べる", "{{#if type == ""total""}}y{{:else}}n{{/if}}", "type: total", "y"
    CheckRender "!=", "{{#if type != ""total""}}y{{:else}}n{{/if}}", "type: total", "n"
    CheckRender "両方が数字なら、数字として比べる", "{{#if a > 9}}y{{:else}}n{{/if}}", "a: 10", "y"
    CheckRender "大文字と小文字を区別する", "{{#if type == ""total""}}y{{:else}}n{{/if}}", "type: Total", "n"
    CheckRenderProblem "= が1つだと、空にしてログに残す", "{{#if n = 1}}y{{/if}}", "n: 1", "", "「= 1」の書き方が分かりません"
End Sub

Private Sub TestLogic()
    m_group = "and と or"
    CheckRender "and は両方が成り立つと true", "{{#if a == 1 and b == 2}}y{{:else}}n{{/if}}", "a: 1" & vbLf & "b: 2", "y"
    CheckRender "and は片方が成り立たないと false", "{{#if a == 1 and b == 3}}y{{:else}}n{{/if}}", "a: 1" & vbLf & "b: 2", "n"
    CheckRender "or はどちらかが成り立つと true", "{{#if a == 9 or b == 2}}y{{:else}}n{{/if}}", "a: 1" & vbLf & "b: 2", "y"
    CheckRender "or は両方が成り立たないと false", "{{#if a == 9 or b == 9}}y{{:else}}n{{/if}}", "a: 1" & vbLf & "b: 2", "n"
    CheckRender "and を or より先に計算する", "{{ 1 == 2 or 1 == 1 and 2 == 2 }}", "", "true"
    CheckRender "( ) の中を先に計算する", "{{ (1 == 2 or 1 == 1) and 2 == 3 }}", "", "false"
    CheckRender "名前だけのときは if と同じ（false は成り立たない）", "{{#if note and urgent}}y{{:else}}n{{/if}}", "note: x" & vbLf & "urgent: false", "n"
    CheckRender "値のない名前は成り立たない（or の右が成り立つので true）", "{{#if note or urgent}}y{{:else}}n{{/if}}", "urgent: true", "y"
    CheckRender "and の左が false なら右は計算しない（0で割らない）", "{{#if b != 0 and 10 / b > 1}}y{{:else}}n{{/if}}", "b: 0", "n"
    CheckRender "or の左が true なら右は計算しない（0で割らない）", "{{#if b == 0 or 10 / b > 1}}y{{:else}}n{{/if}}", "b: 0", "y"
    CheckRender "else if でも使える", "{{#if n == 1 or n == 2}}a{{:else if n == 3 and m == 1}}b{{:else}}c{{/if}}", "n: 3" & vbLf & "m: 1", "b"
    CheckRender "or で始まる名前は、or と読まない", "{{#if order}}y{{:else}}n{{/if}}", "order: x", "y"
    CheckRender "配列は、1件以上あると成り立つ", "{{#if items and flag}}y{{:else}}n{{/if}}", "items:" & vbLf & "  - a" & vbLf & "flag: true", "y"
    CheckRender "空の配列は成り立たない", "{{#if items and flag}}y{{:else}}n{{/if}}", "items:" & vbLf & "flag: true", "n"
    CheckRender "and の右の配列", "{{#if flag and items}}y{{:else}}n{{/if}}", "items:" & vbLf & "flag: true", "n"
    CheckRender "or の左の配列", "{{#if items or note}}y{{:else}}n{{/if}}", "items:" & vbLf & "  - a" & vbLf & "flag: true", "y"
    CheckRender "( ) の中の配列", "{{#if (items) and flag}}y{{:else}}n{{/if}}", "items:" & vbLf & "  - a" & vbLf & "flag: true", "y"
    CheckRender "オブジェクトは成り立つ", "{{#if a and flag}}y{{:else}}n{{/if}}", "flag: true" & vbLf & "a:" & vbLf & "  name: x" & vbLf & "b:" & vbLf & "  name: y", "y"

    m_group = "? :"
    CheckRender "成り立てば ? の後ろ", "[{{ s == 'done' ? 'gray' : '' }}]", "s: done", "[gray]"
    CheckRender "成り立たなければ : の後ろ", "[{{ s == 'done' ? 'gray' : '' }}]", "s: todo", "[]"
    CheckRender "名前だけの条件は if と同じ（false は成り立たない）", "{{ urgent ? 'a' : 'b' }}", "urgent: false", "b"
    CheckRender "値を選べる", "{{ qty > 0 ? qty : '-' }}", "qty: 3", "3"
    CheckRender "and と or より後に計算する", "{{ 1 == 2 or 2 == 2 ? 'a' : 'b' }}", "", "a"
    CheckRender ": の後ろに続けて書ける", "{{ n == 1 ? 'a' : n == 2 ? 'b' : 'c' }}", "n: 2", "b"
    CheckRender "使わない方は計算しない（0で割らない）", "{{ b == 0 ? '-' : 10 / b }}", "b: 0", "-"
    CheckRender "属性の中で使える", "<a class=""border {{ i % 2 == 1 ? 'stripe' : '' }}""/>", "i: 1", "<a class=""border stripe""/>"
    CheckRender "配列を条件にする（1件以上ある）", "{{ items ? 'a' : 'b' }}", "items:" & vbLf & "  - a" & vbLf & "flag: true", "a"
    CheckRender "配列を条件にする（空）", "{{ items ? 'a' : 'b' }}", "items:" & vbLf & "flag: true", "b"
    CheckRender "配列を選ぶ（? の後ろ）", "{{const list = flag ? a : b}}{{#each list as x}}{{ x }}{{/each}}", "flag: true" & vbLf & "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3", "12"
    CheckRender "配列を選ぶ（: の後ろ）", "{{const list = flag ? a : b}}{{#each list as x}}{{ x }}{{/each}}", "flag: false" & vbLf & "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3", "3"
    CheckRender "選んだ配列を、そのままくり返す", "{{#each flag ? a : b as x}}{{ x }}{{/each}}", "flag: true" & vbLf & "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3", "12"
    CheckRender "( ) の中で配列を選ぶ", "{{#each (flag ? a : b) as x}}{{ x }}{{/each}}", "flag: false" & vbLf & "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3", "3"
    CheckRender "オブジェクトを選ぶ", "{{const s = flag ? a : b}}{{ s.name }}", "flag: true" & vbLf & "a:" & vbLf & "  name: x" & vbLf & "b:" & vbLf & "  name: y", "x"
    CheckRender "配列と文字のどちらかを選ぶ", "{{ flag ? '-' : a }}", "flag: true" & vbLf & "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3", "-"
    CheckRenderProblem "選んだ配列は、そのままは書けない", "[{{ flag ? a : '-' }}]", "flag: true" & vbLf & "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3", "[]", "そのままは書けません"
    CheckRenderProblem ": がないと、空にしてログに残す", "{{ a ? 'x' }}", "a: 1", "", "「:」が足りません"
    CheckRenderProblem "and の後ろに値がないと、空にしてログに残す", "{{#if a and}}y{{/if}}", "a: 1", "", "最後に値が足りません"
End Sub

Private Sub TestIf()
    Const CHAIN As String = "{{#if n == 1}}a{{:else if n == 2}}b{{:else if n == 3}}c{{:else}}d{{/if}}"

    m_group = "if"
    CheckRender "else if の3つ目に合う", CHAIN, "n: 3", "c"
    CheckRender "どれにも合わないと else", CHAIN, "n: 9", "d"
    CheckRender "no はふつうの文字なので成り立つ", "{{#if v}}y{{:else}}n{{/if}}", "v: no", "y"
    CheckRender "false は成り立たない", "{{#if v}}y{{:else}}n{{/if}}", "v: false", "n"
    CheckRender "値があれば成り立つ", "{{#if v}}y{{:else}}n{{/if}}", "v: x", "y"
    CheckRender "値がなければ成り立たない", "{{#if v}}y{{:else}}n{{/if}}", "", "n"
    CheckRender "0 は成り立つ", "{{#if v}}y{{:else}}n{{/if}}", "v: 0", "y"
    CheckRender "スペースだけの値は成り立たない", "{{#if v}}y{{:else}}n{{/if}}", "v: ""  """, "n"
    CheckRender "空の配列は成り立たない", "{{#if v}}y{{:else}}n{{/if}}", "v:", "n"
    CheckRender "入れ子の if", "{{#if a}}{{#if b}}1{{:else}}2{{/if}}{{:else}}3{{/if}}", "a: x", "2"
    CheckRenderError "閉じないとエラー", "{{#if v}}y", "", "対応する{{/if}}がありません"
    CheckRenderError "{{#if}} のない {{/if}} はエラー", "y{{/if}}", "", "対応する{{#if"
    CheckRenderError "{{#if}} のない {{:else}} はエラー", "y{{:else}}n", "", "対応する{{#if"
    CheckRenderError "{{/each}} で閉じるとエラー", "{{#if v}}y{{/each}}", "", "{{/each}}になっています"
    CheckRenderError "{{:else}} の後ろの {{:else if}} はエラー", "{{#if v}}a{{:else}}b{{:else if w}}c{{/if}}", "", "最後に書いて"
    CheckRenderError "条件がないとエラー", "{{#if}}y{{/if}}", "", "後ろに名前"
    CheckRenderError "{{:else if}} に条件がないとエラー", "{{#if v}}a{{:else if}}b{{/if}}", "", "後ろに条件"
End Sub

Private Sub TestEach()
    Dim items As String

    m_group = "each"
    items = "items:" & vbLf & "  - name: A" & vbLf & "  - name: B" & vbLf & "  - name: C"
    CheckRender "項目と番号", "{{#each items as item, i}}{{i}}{{item.name}},{{/each}}", items, "0A,1B,2C,"
    CheckRender "件数", "{{items.length}}", items, "3"
    CheckRender "偶数と奇数", "{{#each items as item, i}}{{#if i % 2 == 0}}e{{:else}}o{{/if}}{{/each}}", items, "eoe"
    CheckRender "空の配列は何も出さない", "[{{#each items as item}}x{{/each}}]", "items:", "[]"
    CheckRender "入れ子の each", "{{#each a as x}}{{#each b as y}}{{x}}{{y}},{{/each}}{{/each}}", "a:" & vbLf & "  - 1" & vbLf & "  - 2" & vbLf & "b:" & vbLf & "  - 3" & vbLf & "  - 4", "13,14,23,24,"
    CheckRenderProblem "配列がないと何も出さない", "[{{#each items as item}}x{{/each}}]", "", "[]", "値がないため"
    CheckRenderProblem "配列でないと何も出さない", "[{{#each items as item}}x{{/each}}]", "items: a", "[]", "配列でも整数でもない"
    CheckRender "数を書くと、1からその数まで繰り返す", "{{#each 3 as n, i}}{{n}}{{i}},{{/each}}", "", "10,21,32,"
    CheckRender "YAML の数の回数だけ繰り返す", "{{#each rows as n}}{{n}}{{/each}}", "rows: 3", "123"
    CheckRender "式で残りの回数を計算する", "{{#each 5 - items.length as n}}{{items.length + n}}{{/each}}", items, "45"
    CheckRender "0回とマイナスは何も出さない", "[{{#each 0 as n}}x{{/each}}{{#each 2 - items.length as n}}x{{/each}}]", items, "[]"
    CheckRender "数の each の入れ子", "{{#each 2 as a}}{{#each a as b}}{{a}}{{b}},{{/each}}{{/each}}", "", "11,21,22,"
    CheckRender "名前に - がある配列も使える", "{{#each my-list as x}}{{x}}{{/each}}", "my-list:" & vbLf & "  - a" & vbLf & "  - b", "ab"
    CheckRenderProblem "小数は何も出さない", "[{{#each 2.5 as n}}x{{/each}}]", "", "[]", "配列でも整数でもない"
    CheckRenderProblem "Excel の行の数より多い回数は何も出さない", "[{{#each 1048577 as n}}x{{/each}}]", "", "[]", "「1048577」は 1048577 で、Excelの行の数を超えるため"
    CheckRenderProblem "計算した回数が多すぎると何も出さない", "[{{#each count * 1000000 as n}}x{{/each}}]", "count: 5000", "[]", "「count * 1000000」は 5000000000 で"
    CheckRenderProblem "式に数字でない値があると何も出さない", "[{{#each 10 - rows as n}}x{{/each}}]", "rows: a", "[]", "数字でない値"
    CheckRenderError "as がないとエラー", "{{#each items}}x{{/each}}", items, "配列 as 名前"
    CheckRenderError "「,」の後ろに名前がないとエラー", "{{#each items as item, }}x{{/each}}", items, "番号の名前"
    CheckRenderError "外側と同じ名前はエラー", "{{#each items as a}}{{#each items as a}}x{{/each}}{{/each}}", items, "重なっています"
    CheckRenderError "each の中の {{:else}} はエラー", "{{#each items as a}}x{{:else}}y{{/each}}", items, "書けません"
End Sub

Private Sub TestIndex()
    Const MEMBERS As String = "{{const a = ['佐藤', '鈴木', '高橋']}}"
    Const ROW As String = "{{const row = {name: 'りんご', price: 100, tags: ['赤', '青森']}}}"
    Dim items As String

    m_group = "配列の番号"
    items = "items:" & vbLf & "  - name: A" & vbLf & "    price: 100" & vbLf & "  - name: B" & vbLf & "    price: 200"
    CheckRender "0から数えた番号で取り出す", MEMBERS & "{{ a[0] }}{{ a[2] }}", "", "佐藤高橋"
    CheckRender "まとまりの配列から、中の値を取り出す", "{{ items[1].name }}", items, "B"
    CheckRender "each の番号で、別の配列から取り出す", MEMBERS & "{{#each items as item, i}}{{ item.name }}{{ a[i] }},{{/each}}", items, "A佐藤,B鈴木,"
    CheckRender "const で計算した番号で、順番にくり返す", MEMBERS & "{{#each 5 as n, i}}{{const k = i % a.length}}{{ a[k] }}{{/each}}", "", "佐藤鈴木高橋佐藤鈴木"
    CheckRender "まとまりの中の値を、番号に使う", MEMBERS & "{{const b = {no: 1}}}{{ a[b.no] }}", "", "鈴木"
    CheckRender "番号の中の番号", MEMBERS & "{{const b = [2, 1]}}{{ a[b[0]] }}", "", "高橋"
    CheckRender "配列の中の配列", "{{const a = [['x', 'y'], ['z']]}}{{ a[0][1] }}{{ a[1].length }}{{#each a[0] as v}}{{ v }}{{/each}}", "", "y1xy"
    CheckRender "式の中で使う", "{{ items[0].price + items[1].price }}{{#if items[0].name == 'A'}}y{{/if}}", items, "300y"
    CheckRender "取り出した値の計算に、名前を付ける", "{{const a = [3, 4]}}{{const b = a[0] + 1}}{{const c = a[0] * a[1]}}{{ b }},{{ c }}", "", "4,12"
    CheckRender "取り出したまとまりに、名前を付ける", "{{const x = items[1]}}{{ x.name }}{{ x.price }}", items, "B200"
    CheckRenderProblem "ない番号は空にする", MEMBERS & "[{{ a[3] }}]", "", "[]", "「a[3]」の値がない"
    CheckRenderProblem "マイナスの番号は空にする", MEMBERS & "{{const k = 0 - 1}}[{{ a[k] }}]", "", "[]", "「a[k]」の値がない"
    CheckRenderProblem "番号でない値は空にする", MEMBERS & "{{const k = 'x'}}[{{ a[k] }}]", "", "[]", "「a[k]」の値がない"
    CheckRenderProblem "まとまりは、番号で取り出せない", "{{const a = {b: 1}}}[{{ a[0] }}]", "", "[]", "「a[0]」の値がない"
    CheckRenderProblem "a.0 とは書けない", MEMBERS & "[{{ a.0 }}]", "", "[]", "「a.0」の値がない"
    CheckRender "番号に計算を書く", MEMBERS & "{{const i = 0}}{{ a[i + 1] }}{{ a[a.length - 1] }}", "", "鈴木高橋"
    CheckRender "番号の計算で、順番にくり返す", MEMBERS & "{{#each 5 as n, i}}{{ a[i % a.length] }}{{/each}}", "", "佐藤鈴木高橋佐藤鈴木"
    CheckRender "番号の計算の後ろに、キーを続ける", "{{const i = 0}}{{ items[i + 1].name }}{{ items[i + 1].price - items[i].price }}", items, "B100"
    CheckRender "番号の計算の中の番号", MEMBERS & "{{const b = [0, 1]}}{{ a[b[0 + 1] + 1] }}", "", "高橋"
    CheckRender "番号に ? : を書く", MEMBERS & "{{const i = 2}}{{ a[i == 2 ? 0 : i + 1] }}", "", "佐藤"
    CheckRender "配列の中で、計算した番号を使う", MEMBERS & "{{const b = [a[1 + 1], 'x']}}{{ b[0] }}{{ b[1] }}", "", "高橋x"
    CheckRender "使わない側の番号は計算しない（0で割らない）", MEMBERS & "{{ 1 == 1 ? 'y' : a[1 / 0] }}", "", "y"
    CheckRenderProblem "計算した番号がなければ空にする", MEMBERS & "{{const i = 2}}[{{ a[i + 1] }}]", "", "[]", "「a[i + 1]」の値がない"
    CheckRenderProblem "番号を計算できなければ空にする", MEMBERS & "[{{ a[x + 1] }}]", "x: b", "[]", "数字でない値"
    CheckRenderProblem "番号の名前に値がなければ空にする（最初の値にしない）", MEMBERS & "[{{ a[k] }}]", "", "[]", "「a[k]」の値がない"
    CheckRenderProblem "[ ] の中が空なら空にする", MEMBERS & "[{{ a[] }}]", "", "[]", "「a[]」の値がない"
    CheckRender "オブジェクトから、キーの名前で取り出す", ROW & "{{ row['name'] }}", "", "りんご"
    CheckRender "オブジェクトから、値に入っているキーで取り出す", ROW & "{{const key = 'price'}}{{ row[key] + 1 }}", "", "101"
    CheckRender "くり返しの中で、列のキーで取り出す", ROW & "{{#each [{key: 'name'}, {key: 'price'}] as c}}{{ row[c.key] }},{{/each}}", "", "りんご,100,"
    CheckRender "計算で作ったキーで取り出す", ROW & "{{ row['na' == 'na' ? 'name' : 'price'] }}", "", "りんご"
    CheckRender "キーと番号と .length をつなげる", ROW & "{{ row['tags'][1] }}{{ row['tags'].length }}{{const rows = [row]}}{{ rows[0]['name'] }}", "", "青森2りんご"
    CheckRender "数字のキーで取り出す", "{{ sales[2027] }},{{ sales[2026 + 1] }},{{ sales['007'] }},{{ sales[1.5] }}", "sales:" & vbLf & "  2027: A" & vbLf & "  007: B" & vbLf & "  1.5: C", "A,A,B,C"
    CheckRenderProblem "ないキーは空にする", ROW & "[{{ row['color'] }}]", "", "[]", "「row['color']」の値がない"
    CheckRenderProblem "キーの名前に値がなければ空にする", ROW & "[{{ row[key] }}]", "", "[]", "「row[key]」の値がない"
    CheckRenderProblem "配列は、文字では取り出せない", MEMBERS & "[{{ a['x'] }}]", "", "[]", "「a['x']」の値がない"
    CheckRenderProblem "配列は、小数の番号では取り出せない", MEMBERS & "[{{ a[0.5] }}]", "", "[]", "「a[0.5]」の値がない"
End Sub

Private Sub TestDates()
    m_group = "dates"
    CheckRender "開始日から終了日まで、両方を含めて並べる", "{{#each dates(start, end) as d, i}}{{ i }}:{{ d }},{{/each}}", "start: 2027-01-30" & vbLf & "end: 2027/2/1", "0:2027-01-30,1:2027-01-31,2:2027-02-01,"
    CheckRender "うるう年の2月29日", "{{#each dates('2028-02-28', '2028-03-01') as d}}{{ d }},{{/each}}", "", "2028-02-28,2028-02-29,2028-03-01,"
    CheckRender "まとまりの中の日付", "{{#each dates(p.start, p.end) as d}}{{ d }}{{/each}}", "p:" & vbLf & "  start: 2027-01-30" & vbLf & "  end: 2027-01-30", "2027-01-30"
    CheckRender "const で名前を付けて、件数と繰り返しに使う", "{{const days = dates('2027-01-01', '2027-01-02')}}{{ days.length }}{{#each 2 as n}}[{{#each days as d}}{{ d }},{{/each}}]{{/each}}", "", "2[2027-01-01,2027-01-02,][2027-01-01,2027-01-02,]"
    CheckRender "YAML の dates という配列は、そのまま使える", "{{#each dates as d}}{{ d }}{{/each}}:{{#each dates('2027-01-01', '2027-01-01') as d}}{{ d }}{{/each}}", "dates:" & vbLf & "  - a" & vbLf & "  - b", "ab:2027-01-01"
    CheckRender "終了日が前なら、何も出さない", "[{{#each dates('2027-01-02', '2027-01-01') as d}}x{{/each}}]", "", "[]"
    CheckRenderProblem "日付として読めなければ、何も出さない", "[{{#each dates(start, '2027-01-01') as d}}x{{/each}}]", "start: 来週", "[]", "日付として読めない"
    CheckRenderProblem "値がなければ、何も出さない", "[{{#each dates('2027-01-01', end) as d}}x{{/each}}]", "", "[]", "日付として読めない"
    CheckRenderProblem "日付が1つだけだと、空にしてログに残す", "{{#each dates('2027-01-01') as d}}x{{/each}}", "", "", "dates(開始日, 終了日)"
    CheckRender "同じ期間を、くり返しの中と外で何度も使う", "{{#each dates(start, end) as a}}{{#each dates(start, end) as b}}{{ b }},{{/each}}{{ dates(start, end).length }};{{/each}}", "start: 2027-01-01" & vbLf & "end: 2027-01-02", "2027-01-01,2027-01-02,2;2027-01-01,2027-01-02,2;"
    CheckRender "くり返しの中で、項目ごとに違う期間を使う", "{{#each tasks as t}}{{#each dates(t.start, t.end) as d}}{{ d }},{{/each}};{{/each}}", "tasks:" & vbLf & "  - start: 2027-01-01" & vbLf & "    end: 2027-01-02" & vbLf & "  - start: 2027-01-05" & vbLf & "    end: 2027-01-05", "2027-01-01,2027-01-02,;2027-01-05,;"
    CheckRender ".length で日数を出す", "{{ dates('2027-01-30', '2027-02-02').length }}", "", "4"
    CheckRender ".length を式の中で使う", "{{ 1 + dates(start, end).length * (2 + 1) }}{{#if dates(start, end).length > 1}}a{{/if}}{{ dates(start, end).length - dates(end, end).length }}", "start: 2027-01-30" & vbLf & "end: 2027-01-31", "7a1"
    CheckRender ".length の後ろに ( ) があっても読める", "{{ dates(start, end).length * (2 + 1) }}", "start: 2027-01-30" & vbLf & "end: 2027-01-31", "6"
    CheckRender ".length に const で名前を付ける、その数だけ繰り返す", "{{const n = dates('2027-01-01', '2027-01-03').length}}{{ n }}{{#each dates('2027-01-01', '2027-01-03').length as i}}{{ i }}{{/each}}", "", "3123"
    CheckRender "条件で使わない方の関数は計算しない", "{{ 1 == 1 ? 0 : dates('a', 'b').length }}", "", "0"
    CheckRenderProblem "日付として読めなければ、.length は 0", "{{ dates(start, '2027-01-01').length }}", "start: 来週", "0", "日付として読めない"
    CheckRenderProblem "配列なので、計算には使えない", "{{ dates('2027-01-01', '2027-01-02') + 1 }}", "", "", "数字でない値"
    CheckRender "? : で関数を選ぶ", "{{const days = flag ? dates(start, end) : []}}{{#each days as d}}{{ d }},{{/each}}", "flag: true" & vbLf & "start: 2027-01-30" & vbLf & "end: 2027-01-31", "2027-01-30,2027-01-31,"
    CheckRender "? : で使わない方の関数は計算しない", "{{const days = flag ? [1] : dates('a', 'b')}}{{#each days as d}}{{ d }},{{/each}}", "flag: true" & vbLf & "start: 2027-01-30" & vbLf & "end: 2027-01-31", "1,"
    CheckRender "配列とまとまりの中に、関数を書く", "{{const a = [dates(start, end), 1]}}{{const b = {days: dates(start, start)}}}{{ a[0].length }}{{ b.days[0] }}", "flag: true" & vbLf & "start: 2027-01-30" & vbLf & "end: 2027-01-31", "22027-01-30"
    CheckRender "番号で取り出す", "{{ dates(start, end)[1] }}{{ dates(start, end)[0] == start }}", "flag: true" & vbLf & "start: 2027-01-30" & vbLf & "end: 2027-01-31", "2027-01-31true"
    CheckRender "引数に式を書く", "{{ dates(flag ? end : start, end).length }}", "flag: true" & vbLf & "start: 2027-01-30" & vbLf & "end: 2027-01-31", "1"
End Sub

Private Sub TestGroup()
    Dim tasks As String

    m_group = "group"
    tasks = "tasks:" & vbLf & "  - name: A" & vbLf & "    owner: 佐藤" & vbLf & "    phase: 1" & vbLf & "  - name: B" & vbLf & "    owner: 鈴木" & vbLf & "    phase: 1" & vbLf & "  - name: C" & vbLf & "    owner: 佐藤" & vbLf & "    phase: 2"
    CheckRender "同じ値の項目を、出てきた順にまとめる", "{{#each group(tasks, 'owner') as g, i}}{{ i }}{{ g.key }}{{ g.items.length }}:{{#each g.items as t}}{{ t.name }}{{/each}},{{/each}}", tasks, "0佐藤2:AC,1鈴木1:B,"
    CheckRender "同じ配列を、別のキーでもまとめる", "{{#each group(tasks, 'phase') as g}}{{ g.key }}:{{#each g.items as t}}{{ t.name }}{{/each}},{{/each}}", tasks, "1:AB,2:C,"
    CheckRender "グループの中を、さらにまとめる", "{{#each group(tasks, 'owner') as g}}{{ g.key }}[{{#each group(g.items, 'phase') as p}}{{ p.key }}:{{ p.items.length }},{{/each}}]{{/each}}", tasks, "佐藤[1:1,2:1,]鈴木[1:1,]"
    CheckRender "同じ配列を、くり返しの中で何度もまとめる", "{{#each tasks as t}}{{ group(tasks, 'owner').length }}{{#each group(tasks, 'owner') as g}}{{ g.key }}{{ g.items.length }}{{/each}},{{/each}}", tasks, "2佐藤2鈴木1,2佐藤2鈴木1,2佐藤2鈴木1,"
    CheckRender "キーの値が同じでも、別の配列は別にまとめる", "{{const a = [{n: 'A', s: 1}]}}{{const b = [{n: 'B', s: 1}]}}{{#each group(a, 's') as g}}{{#each g.items as x}}{{ x.n }}{{/each}}{{/each}}{{#each group(b, 's') as g}}{{#each g.items as x}}{{ x.n }}{{/each}}{{/each}}", "", "AB"
    CheckRender "const で名前を付けて使う", "{{const g = group(tasks, ""owner"")}}{{ g.length }}{{#each g as x}}{{ x.key }}{{/each}}", tasks, "2佐藤鈴木"
    CheckRender ".length でグループの数を出す", "{{ group(tasks, 'owner').length }}{{ group(tasks, 'owner').length + tasks.length }}", tasks, "25"
    CheckRender "まとまりの中のキー", "{{#each group(tasks, 'owner.name') as g}}{{ g.key }}{{ g.items.length }}{{/each}}", "tasks:" & vbLf & "  - id: 1" & vbLf & "    owner:" & vbLf & "      name: 佐藤" & vbLf & "  - id: 2" & vbLf & "    owner:" & vbLf & "      name: 佐藤", "佐藤2"
    CheckRender "キーのない項目は、key が空のグループになる", "{{#each group(tasks, 'owner') as g}}[{{ g.key }}]{{ g.items.length }}{{/each}}", "tasks:" & vbLf & "  - name: A" & vbLf & "    owner: 佐藤" & vbLf & "  - name: B", "[佐藤]1[]1"
    CheckRender "YAML の group という値は、そのまま使える", "{{ group }}{{#each group(tasks, 'owner') as g}}{{ g.key }}{{/each}}", "group: x" & vbLf & tasks, "x佐藤鈴木"
    CheckRender "キーの値が配列なら、key が空のグループになる", "{{#each group([{t: [1]}, {t: 'x'}, {t: [2]}], 't') as g}}[{{ g.key }}]{{ g.items.length }}{{/each}}", "", "[]2[x]1"
    CheckRender "空の配列は、何も出さない", "[{{#each group(tasks, 'owner') as g}}x{{/each}}]", "tasks:", "[]"
    CheckRenderProblem "配列でなければ、何も出さない", "[{{#each group(tasks, 'owner') as g}}x{{/each}}]", "tasks: a", "[]", "配列ではないため"
    CheckRender "直接書いた配列をまとめる", "{{#each group([{n: 'A', s: 1}, {n: 'B', s: 1}], 's') as g}}{{ g.key }}{{ g.items.length }}{{/each}}", "", "12"
    CheckRender "まとめた結果から、番号で取り出す", "{{ group(tasks, 'owner')[1].key }}{{ group(tasks, 'owner')[0].items.length }}", tasks, "鈴木2"
    CheckRender "キーを名前で渡す", "{{const k = 'phase'}}{{#each group(tasks, k) as g}}{{ g.key }}{{/each}}", tasks, "12"
    CheckRenderProblem "キーを引用符で囲まないと、空にしてログに残す", "{{#each group(tasks, owner) as g}}x{{/each}}", tasks, "", "group(配列, 'キー')"
    CheckRenderProblem "キーがないと、空にしてログに残す", "{{#each group(tasks) as g}}x{{/each}}", tasks, "", "group(配列, 'キー')"
End Sub

Private Sub TestConst()
    Dim items As String

    m_group = "const"
    items = "items:" & vbLf & "  - name: A" & vbLf & "    price: 100" & vbLf & "  - name: B" & vbLf & "    price: 200"
    CheckRender "式の結果に名前を付ける", "{{const last = items.length + 3}}A{{ last }},A{{ last + 2 }}", items, "A5,A7"
    CheckRender "const で付けた名前を、次の const で使う", "{{const a = 2}}{{const b = a * 3}}{{ b }}", "", "6"
    CheckRender "each の中では、1回ごとに計算し直す", "{{#each items as item}}{{const tax = item.price / 10}}{{ tax }},{{/each}}", items, "10,20,"
    CheckRender "ブロックが別なら、同じ名前を使える", "{{#if 1 == 1}}{{const a = 1}}{{ a }}{{/if}}{{const a = 2}}{{ a }}", "", "12"
    CheckRender "比べた結果を {{#if}} で使う", "{{const big = 5 > 3}}{{const small = 3 > 5}}{{ big }}{{#if big}}a{{/if}}{{#if small}}b{{/if}}", "", "truea"
    CheckRender "配列に名前を付ける", "{{const list = shop.items}}{{ list.length }}{{#each list as x}}{{ x }}{{/each}}", "shop:" & vbLf & "  items:" & vbLf & "    - a" & vbLf & "    - b", "2ab"
    CheckRender "まとまりに名前を付ける", "{{#each items as item}}{{const x = item}}{{ x.name }}{{/each}}", items, "AB"
    CheckRender "文字に名前を付ける", "{{const mark = '=A1'}}{{ mark }}", "", "=A1"
    CheckRender "値は変わらない桁で使う", "{{const a = 1 / 3}}{{ a * 3 }}", "", "1"
    CheckRender "each の回数に使う", "{{const rest = 4 - items.length}}{{#each rest as n}}{{ n }}{{/each}}", items, "12"
    CheckRender "YAML の const という値は、そのまま使える", "{{ const }}{{ const + 1 }}{{ const == 5 }}{{ const >= 9 }}", "const: 5", "56truefalse"
    CheckRenderProblem "書く前に使うと空にする", "[{{ a }}]{{const a = 1}}", "", "[]", "「a」の値がない"
    CheckRenderProblem "ブロックの外では使えない", "{{#if 1 == 1}}{{const a = 1}}{{/if}}[{{ a }}]", "", "[]", "「a」の値がない"
    CheckRenderProblem "値がない名前は空にする", "{{const a = b}}[{{ a }}]", "", "[]", "「b」の値がない"
    CheckRenderProblem "計算できないときは空にする", "{{const a = b + 1}}[{{ a }}]", "b: x", "[]", "数字でない値"
    CheckRenderProblem "計算できない値を、次の計算に使っても空にする", "{{const a = 1 / 0}}[{{ a + 1 }}]", "", "[]", "数字でない値"
    CheckRenderError "同じ名前をもう一度書くとエラー", "{{const a = 1}}{{const a = 2}}", "", "もう使っています"
    CheckRenderError "外側の名前と同じ名前はエラー", "{{#each items as item}}{{const item = 1}}{{/each}}", items, "もう使っています"
    CheckRenderError "const の名前を each で使うとエラー", "{{const a = 1}}{{#each items as a}}x{{/each}}", items, "重なっています"
    CheckRenderError "名前に . があるとエラー", "{{const a.b = 1}}", "", "const 名前 = 式"
    CheckRenderError "値がないとエラー", "{{const a = }}", "", "const 名前 = 式"
End Sub

Private Sub TestDeclaration()
    m_group = "{{param}} と {{import}}"
    CheckRender "種類を省略すると、どんな値も受け取る", "{{param v}}{{param a}}{{param b}}{{ v }}{{ a.length }}{{ b.name }}", "v: 1" & vbLf & "a:" & vbLf & "  - p" & vbLf & "b:" & vbLf & "  name: q", "11q"
    CheckRenderProblem "string に配列を渡すと、ログに残す", "{{param a: string}}{{ a.length }}", "a:" & vbLf & "  - p", "1", "値を1つ書いてください"
    CheckRenderProblem "YAML にないと、ログに残す", "{{param v}}[]", "", "[]", "「v」がYAMLにありません"
    CheckRenderProblem "{{param}} にない値は、ログに残す", "{{param v}}{{ v }}", "v: 1" & vbLf & "w: 2", "1", "「w」は、テンプレートの{{param}}にありません"
    CheckRenderProblem "オブジェクトの配列の中も確かめる", "{{param a: {name, price: number}[]}}{{ a[1].name }}", "a:" & vbLf & "  - name: p" & vbLf & "    price: 1" & vbLf & "  - name: q" & vbLf & "    price: 高い", "q", "「a」の2番目の「price」は数値で"
    CheckRenderProblem "配列の配列の中も確かめる", "{{param a: number[][] = [[1, 2], [3, 'p']]}}{{ a[1][0] }}", "", "3", "「a」の2番目の2番目は数値で"
    CheckRenderProblem "オブジェクトの中も確かめる", "{{param a: {name, day: date}}}{{ a.name }}", "a:" & vbLf & "  name: p" & vbLf & "  day: 明日", "p", "「a」の「day」は日付で"
    CheckRenderProblem "対応していない種類は、ログに残す", "{{param v: text}}{{ v }}", "v: 1", "1", "対応していない種類です: text"

    CheckRender "省略したときの値", "{{param a = 'p'}}{{param b: number = 2}}{{param c: array = [1, 2]}}{{ a }}{{ b + 1 }}{{ c.length }}", "", "p32"
    CheckRender "渡した値を優先する", "{{param a = 'p'}}{{ a }}", "a: q", "q"
    CheckRender "省略したときの値に、先に書いた値を使える", "{{param start: date}}{{param end: date = start}}{{ end }}", "start: 2027-01-01", "2027-01-01"
    CheckRender "省略したときの値に、式を書ける", "{{param n: number}}{{param m = n > 1 ? 'a, b' : 'c'}}{{ m }}", "n: 2", "a, b"
    CheckRender "省略したときの値の文字に、} を書ける", "{{param a: {b: string = '}'}}}{{ a.b }}", "", "}"
    CheckRender "配列の中の値も省略できる", "{{param a: {name, memo = name}[]}}{{ a[0].memo }}", "a:" & vbLf & "  - name: p", "p"
    CheckRenderProblem "省略したときの値も、種類を確かめる", "{{param n: number = 'p'}}{{ n }}", "", "p", "「n」は数値で"
    CheckRenderProblem "省略したときの値に、ない名前を書くと、空にしてログに残す", "{{param a = naem}}[{{ a }}]", "", "[]", "「naem」の値がない"
    CheckRender "? を付けると、省略しても空になるだけ", "{{param a?}}{{param b?: number}}{{param c?: {name, tel}}}{{param d?: {name}[]}}[{{ a }}{{ b }}]{{#if c}}1{{:else}}2{{/if}}{{ d.length }}", "", "[]20"
    CheckRender "? を付けると、空を渡しても、省略したのと同じ", "{{param a?: string[]}}{{param b?: {name}}}{{ a.length }}{{#if b}}1{{:else}}2{{/if}}", "a: ''" & vbLf & "b:", "02"
    CheckRender "種類を書かなければ、? を付けても、空の配列は配列のまま", "{{param a?}}{{ a.length }}", "a:", "0"

    CheckRender "途中で改行できる", "{{param a: {" & vbLf & "  name," & vbLf & "  memo = ''," & vbLf & "}[]}}{{ a[0].name }}", "a:" & vbLf & "  - name: p", "p"
    CheckRender "空の行を残さない", "<book>" & vbLf & "  {{param a}}" & vbLf & vbLf & "  {{param b}}" & vbLf & "  {{ a }}{{ b }}", "a: 1" & vbLf & "b: 2", "<book>" & vbLf & "  12"
    CheckRender "YAML の param と import という値は、式の中で使える", "{{ param }}{{ param + 1 }}{{ param or a }}{{ import == 2 }}", "param: 1" & vbLf & "import: 2", "12truetrue"
    CheckRenderError "ほかの {{ }} の後ろには書けない", "{{const a = 1}}{{param v}}", "v: 1", "一番初めに書いてください"
    CheckRenderError "ほかのタグの後ろには書けない", "<book><sheet/>{{param v}}", "v: 1", "一番初めに書いてください"
    CheckRenderError "{{#if}} の中には書けない", "{{#if v}}{{param v}}{{/if}}", "v: 1", "一番初めに書いてください"
    CheckRenderError "名前がないとエラー", "{{param a: {: number}}}", "", "の形で書いてください"
    CheckRenderError "同じ名前が2つあるとエラー", "{{param a}}{{param a}}", "a: 1", "もう使っています"
    CheckRenderError "名前に true は使えない", "{{param true}}", "", "の形で書いてください"
    CheckRenderError "名前に or は使えない", "{{param or}}", "", "の形で書いてください"
    CheckRenderError "名前に and は使えない", "{{param and: string}}", "", "の形で書いてください"
    CheckRenderError "? と = は、一緒に書けない", "{{param a? = 1}}", "", "の形で書いてください"
    CheckRenderError "カッコが合わないとエラー", "{{param a: {name: string[}}}", "", "の形で書いてください"
    CheckRenderError "[string] とは書けない", "{{param a: [string]}}", "", "の形で書いてください"
    CheckRenderError "{{import}} のファイルの名前を囲まないとエラー", "{{import page-title.xml}}", "", "の形で書いてください"
    CheckRenderError "コンポーネントの名前に - がないとエラー", "{{import title from 'page-title.xml'}}", "", "ハイフン(-)を入れてください"
End Sub

Private Sub TestLiteral()
    m_group = "const の配列"
    CheckRender "配列を書く", "{{const a = ['水', '土']}}{{ a.length }}{{#each a as x, i}}{{ i }}{{ x }}{{/each}}", "", "20水1土"
    CheckRender "まとまりの配列を、改行して書く", "{{const a = [" & vbCrLf & "  {name: 'A', price: 400}," & vbCrLf & vbTab & "{name: 'B', price: 450}," & vbCrLf & "]}}{{#each a as x}}{{ x.name }}{{ x.price + 10 }},{{/each}}", "", "A410,B460,"
    CheckRender "まとまりを書く", "{{const a = {main: '#C62828', size: 12}}}{{ a.main }}{{ a.size }}", "", "#C6282812"
    CheckRender "配列とまとまりを、互いの中に入れる", "{{const a = {b: {c: 1}, d: ['x', ['y', 'z']]}}}{{ a.b.c }}{{#each a.d as e, i}}{{#if i == 1}}{{ e.length }}{{:else}}{{ e }}{{/if}}{{/each}}", "", "1x2"
    CheckRender "まとまりで終わるまとまり", "{{const a = {b: {c: 1}}}}{{ a.b.c }}", "", "1"
    CheckRender "空の配列とまとまり", "{{const a = []}}{{const b = {}}}{{ a.length }}{{#if a}}x{{/if}}", "", "0"
    CheckRender "true と false は、{{#if}} で切り替えられる", "{{const a = [true, false]}}{{#each a as x}}{{ x ? 'o' : 'x' }}{{/each}}", "", "ox"
    CheckRender "数値は、書いたとおりの文字にする", "{{const a = [-1.50, 007]}}{{#each a as x}}{{ x }},{{/each}}", "", "-1.50,007,"
    CheckRender "引用符の中の記号は、文字になる", "{{const a = ['a, b', ""it's"", ']', 'R&amp;D', '']}}{{#each a as x}}{{ x }}/{{/each}}", "", "a, b/it&apos;s/]/R&amp;D//"
    CheckRender "group でまとめる", "{{const a = [{n: 'A', s: 1}, {n: 'B', s: 2}, {n: 'C', s: 1}]}}{{#each group(a, 's') as g}}{{ g.key }}{{ g.items.length }},{{/each}}", "", "12,21,"
    CheckRender "const でなければ、閉じる印は最初の「}}」", "{{ a }}}", "a: 1", "1}"
    CheckRender "直接書いた配列をくり返す", "{{#each ['水', '土'] as x, i}}{{ i }}{{ x }}{{/each}}", "", "0水1土"
    CheckRender "数字だけの配列も、番号と読まない", "{{#each [10] as x}}{{ x }}{{/each}}{{#each [10,20] as x}}{{ x }}{{/each}}", "", "101020"
    CheckRender "直接書いたまとまりの配列を、改行して書く", "{{#each [" & vbCrLf & "  {name: 'A'}," & vbCrLf & "  {name: 'B'}" & vbCrLf & "] as x}}{{ x.name }}{{/each}}", "", "AB"
    CheckRender "空の配列は、何も出さない", "[{{#each [] as x}}x{{/each}}]", "", "[]"
    CheckRender "文字の中に as があっても、名前と読まない", "{{#each ['a as b'] as x}}{{ x }}{{/each}}", "", "a as b"
    CheckRender "? : で、直接書いた配列を選ぶ", "{{#each flag ? ['a', 'b'] : ['c'] as x}}{{ x }}{{/each}}", "flag: false", "c"
    CheckRender "YAMLの配列がないときに、空の配列にする", "{{const list = flag ? items : []}}{{ list.length }}", "flag: false" & vbLf & "items:" & vbLf & "  - a", "0"
    CheckRender "? : で、直接書いたまとまりを選ぶ", "{{const s = flag ? {c: 'red'} : {c: 'blue'}}}{{ s.c }}", "flag: true", "red"
    CheckRenderProblem "直接書いた配列は、そのままは書けない", "[{{ ['a'] }}]", "", "[]", "そのままは書けません"
    CheckRender "配列の中に名前を書く", "{{const a = [p, q]}}{{#each a as x}}{{ x }},{{/each}}", "p: 1" & vbLf & "q: x", "1,x,"
    CheckRender "まとまりの中に、名前と計算を書く", "{{#each items as item}}{{const row = {name: item.name, total: item.price * 2}}}{{ row.name }}{{ row.total }},{{/each}}", "items:" & vbLf & "  - name: A" & vbLf & "    price: 100" & vbLf & "  - name: B" & vbLf & "    price: 200", "A200,B400,"
    CheckRender "配列の中に、番号で取り出した値を書く", "{{const a = [items[1].name, items[0].price + 1]}}{{#each a as x}}{{ x }},{{/each}}", "items:" & vbLf & "  - name: A" & vbLf & "    price: 100" & vbLf & "  - name: B" & vbLf & "    price: 200", "B,101,"
    CheckRender "配列の中に、配列とまとまりを入れる", "{{const a = [items, items[0]]}}{{ a[0].length }}{{ a[1].name }}", "items:" & vbLf & "  - name: A" & vbLf & "    price: 100" & vbLf & "  - name: B" & vbLf & "    price: 200", "2A"
    CheckRender "配列の中で ? : を使う", "{{const a = [flag ? 'o' : 'x', flag ? [1] : 2]}}{{ a[0] }}{{ a[1].length }}", "flag: true", "o1"
    CheckRender "まとまりの中で ? : を使う", "{{const a = {b: flag ? 1 : 2, c: 3}}}{{ a.b }}{{ a.c }}", "flag: false", "23"
    CheckRender "each に直接書いた配列の中の名前", "{{#each [p, 'z'] as x}}{{ x }}{{/each}}", "p: 1", "1z"
    CheckRender "計算した値でも、group でまとめられる", "{{const a = [{s: 1 + 1}, {s: 2}]}}{{#each group(a, 's') as g}}{{ g.key }}:{{ g.items.length }},{{/each}}", "", "2:2,"
    CheckRender "式の途中で改行できる", "{{const a = flag" & vbCrLf & "  ? [p," & vbCrLf & "    q]" & vbCrLf & "  : []}}{{#each a as x}}{{ x }},{{/each}}", "flag: true" & vbLf & "p: 1" & vbLf & "q: 2", "1,2,"
    CheckRenderProblem "引用符のない文字は名前と読み、値がなければ空にする", "{{const a = [水, 1]}}{{#each a as x}}{{ x }},{{/each}}", "", ",1,", "「水」の値がない"
    CheckRenderProblem "計算できない値は、そこだけ空にする", "{{const a = [1 / 0, 2]}}{{#each a as x}}{{ x }},{{/each}}", "", ",2,", "0で割ろう"
    CheckRenderProblem "「,」がないと、空にしてログに残す", "{{const a = [1 2]}}", "", "", "「,」が足りません"
    CheckRenderProblem "値がないと、空にしてログに残す", "{{const a = [1,,2]}}", "", "", "値が足りません"
    CheckRenderProblem "「]」がないと、空にしてログに残す", "{{const a = [1, 2}}", "", "", "「]」が足りません"
    CheckRenderProblem "「:」がないと、空にしてログに残す", "{{const a = {b}}}", "", "", "キー: 値"
    CheckRenderProblem "同じキーが2回あると、空にしてログに残す", "{{const a = {b: 1, b: 2}}}", "", "", "2回あります"
    CheckRenderProblem "引用符を閉じないと、空にしてログに残す", "{{const a = ['x]}}", "", "", "文字を閉じる"
    CheckRenderProblem "後ろに余分な文字があると、空にしてログに残す", "{{const a = [1] 1}}", "", "", "書き方が分かりません"
End Sub

' 書き間違いと、計算できない値。どこに書いても、同じ結果になることも確かめる
Private Sub TestMistakes()
    m_group = "書き間違い"
    CheckRenderProblem "計算できない所があれば、比べた結果も空にする", "{{ 1 / 0 == 0 ? 'A' : 'B' }}", "", "", "0で割ろう"
    CheckRenderProblem "{{const}} でも空にする", "{{const r = 1 / 0 == 0 ? 'A' : 'B'}}[{{ r }}]", "", "[]", "0で割ろう"
    CheckRenderProblem "{{#if}} では成り立たない", "{{#if 1 / 0 != 5}}A{{:else}}B{{/if}}", "", "B", "0で割ろう"
    CheckRenderProblem "配列の番号では、値がないことにする", "{{ list[1 / 0 == 0 ? 0 : 1] }}", "list:" & vbLf & "  - p" & vbLf & "  - q", "", "0で割ろう"
    CheckRenderProblem "配列の中では、そこだけを空にする", "{{const a = [1 / 0 == 0 ? 'A' : 'B', 2]}}[{{ a[0] }}{{ a[1] }}]", "", "[2]", "0で割ろう"
    CheckRenderProblem "関数の引数でも空にする", "{{ dates(1 / 0, '2027-01-01').length }}", "", "", "0で割ろう"
    CheckRenderProblem "? : で選んだ名前に値がなければ、ログに残す", "{{ flag ? naem : 1 }}", "flag: true", "", "「flag ? naem : 1」の値がない"
    CheckRenderProblem "{{const}} でもログに残す", "{{const a = flag ? naem : 1}}[{{ a }}]", "flag: true", "[]", "「flag ? naem : 1」の値がない"
    CheckRenderProblem "関数の結果にない番号も、ログに残す", "{{ dates('2027-01-01', '2027-01-02')[9] }}", "", "", "の値がない"
    CheckRender "比べるだけなら、値がなくてもログに残さない", "{{ naem == '' ? 'A' : 'B' }}", "", "A"
    CheckRender "小数は、Excel と同じ15桁で比べる", "{{ 0.1 + 0.2 == 0.3 }}{{ 0.1 + 0.2 > 0.3 }}", "", "truefalse"
    CheckRender "計算した整数でくり返す", "{{#each (0.1 + 0.2) * 10 as n}}{{ n }}{{/each}}", "", "123"
    CheckRenderProblem "「.」が2つある数は、空にしてログに残す", "{{ 1.2.3 }}", "", "", "数として読めません"
    CheckRenderProblem "] がないと、空にしてログに残す", "{{ list[0 }}", "list:" & vbLf & "  - p" & vbLf & "  - q", "", "書き方が分かりません"
    CheckRenderProblem "引数が「,」で始まると、空にしてログに残す", "{{ dates(, '2027-01-01') }}", "", "", "書き方が分かりません"
    CheckRender "文字の中のカッコは、終わりの印にしない", "{{ '}}' }}{{ '{{' }}{{ list[']' == '[' ? 0 : 1] }}", "list:" & vbLf & "  - p" & vbLf & "  - q", "}}{{q"
    CheckRender "オブジェクトの終わりの } が続いてもよい", "{{#each [{a: {b: 1}}] as x}}{{ x.a.b }}{{/each}}", "", "1"
    CheckRenderProblem "式の誤りがあっても、ほかの所は作る", "{{ v }}[{{ 1 + }}]{{ v }}", "v: 1", "1[]1", "最後に値が足りません"
    CheckRenderProblem "条件の書き方の誤りは、成り立たないことにする", "{{#if a && b}}A{{:else}}B{{/if}}", "a: 1", "B", "書き方が分かりません"
    CheckRenderProblem "くり返しの配列の誤りは、何も出さない", "[{{#each [1 2] as x}}{{ x }}{{/each}}]", "", "[]", "「,」が足りません"
    CheckRenderProblem "番号の誤りは、値がないことにして、続きを読む", "{{ list[1 +] == '' ? 'A' : 'B' }}", "list:" & vbLf & "  - p", "A", "最後に値が足りません"
    CheckRenderProblem "! は使えない", "[{{ !a }}]", "a: 1", "[]", "書き方が分かりません"
    CheckRenderProblem "{{ }} の中に何もない", "[{{ }}]", "", "[]", "最後に値が足りません"
    CheckRenderError "{{const}} に = がないとエラー", "{{const a}}", "", "{{const 名前 = 式}}の形"
    CheckRenderError "{{const}} の名前は数字で始められない", "{{const 1a = 1}}", "", "{{const 名前 = 式}}の形"
    CheckRender "YAML の const という値は、式の中で使える", "{{ const == 1 }}{{ const or a }}", "const: 1", "truetrue"
    CheckRenderError "{{ }} を閉じないまま、次の {{ があるとエラー", "{{ v <b>{{ v }}</b>", "v: 1", "対応する「}}」がありません"
    CheckRenderError "{{ }} を閉じないとエラー", "{{ list[0] }", "list:" & vbLf & "  - p" & vbLf & "  - q", "対応する「}}」がありません"
    CheckRenderError "{{const}} の名前に [ ] は使えない", "{{const a[0] = 1}}", "", "{{const 名前 = 式}}の形"
    CheckRenderError "{{const}} の名前に true は使えない", "{{const true = 1}}", "", "{{const 名前 = 式}}の形"
    CheckRenderError "{{const}} の名前に and は使えない", "{{const and = 1}}", "", "{{const 名前 = 式}}の形"
    CheckRenderError "{{const}} の名前に or は使えない", "{{const or=1}}", "", "{{const 名前 = 式}}の形"
    CheckRenderError "{{#each}} の名前に空白は使えない", "{{#each list as x i}}{{/each}}", "list:" & vbLf & "  - p" & vbLf & "  - q", "{{#each 配列 as 名前}}の形"
    CheckRenderError "{{#each}} の名前は2つまで", "{{#each list as x, i, j}}{{/each}}", "list:" & vbLf & "  - p" & vbLf & "  - q", "{{#each 配列 as 名前}}の形"
    CheckRenderError "{{#each}} の名前は数字で始められない", "{{#each list as 1}}{{/each}}", "list:" & vbLf & "  - p" & vbLf & "  - q", "{{#each 配列 as 名前}}の形"
    CheckRender "オブジェクト、配列、文字が混ざった配列をくり返す", "{{#each [{a: 1}, 'x', [2], 3] as x}}{{ x.a == 1 ? 'A' : x.length == 1 ? 'B' : x }}{{/each}}", "", "AxB3"
    CheckRender "{{#each}} のどこで改行してもよい", "{{#each" & vbLf & "  list" & vbLf & "  as x," & vbLf & "  i" & vbLf & "}}{{ i }}{{ x }}{{/each" & vbLf & "}}", "list:" & vbLf & "  - p" & vbLf & "  - q", "0p1q"
    CheckRender "{{#if}} のどこで改行してもよい", "{{" & vbLf & "#if" & vbLf & "a}}A{{:else" & vbLf & "if" & vbLf & "b}}B{{:else" & vbLf & "}}C{{/if}}", "b: true", "B"
    CheckRender "{{const}} のどこで改行してもよい", "{{" & vbLf & "const" & vbLf & "a" & vbLf & "=" & vbLf & "1" & vbLf & "}}{{ a }}", "", "1"
End Sub

' 同じ式は、どこに書いても同じ結果になる。書き方を増やしたら、ここに式を足す
Private Sub TestPlaces()
    m_group = "どこに書いても同じ"
    CheckPlaces "a + b * 2"
    CheckPlaces "(a + b) * 2"
    CheckPlaces "7 / 2"
    CheckPlaces "-7 % 3"
    CheckPlaces "0.1 + 0.2 == 0.3"
    CheckPlaces "s"
    CheckPlaces "s == '佐藤'"
    CheckPlaces "a > b or flag"
    CheckPlaces "flag and list"
    CheckPlaces "flag ? s : a"
    CheckPlaces "off ? s : off ? 1 : b"
    CheckPlaces "list"
    CheckPlaces "list.length"
    CheckPlaces "list[0]"
    CheckPlaces "list[list.length - 1]"
    CheckPlaces "list[a - 1] == 'p' ? b : a"
    CheckPlaces "list[9]"
    CheckPlaces "o.k"
    CheckPlaces "o.none"
    CheckPlaces "none"
    CheckPlaces "none == ''"
    CheckPlaces "none + 1"
    CheckPlaces "s + 1"
    CheckPlaces "1 / 0"
    CheckPlaces "1 / 0 == 0 ? 'A' : 'B'"
    CheckPlaces "1 / 0 or flag"
    CheckPlaces "list[1 / 0]"
    CheckPlaces "[a, b]"
    CheckPlaces "{k: a}"
    CheckPlaces "'}}'"
    CheckPlaces "dates('2027-01-01', '2027-01-03').length"
    CheckPlaces "dates('2027-01-01', '2027-01-03')[1]"
    CheckPlaces "dates(s, s).length"
    CheckPlaces "dates(s)"
    CheckPlaces "group([{t: 1}, {t: 1}], 't')[0].items.length"
    CheckPlaces "(a + b"
    CheckPlaces "a +"
    CheckPlaces "a && b"
    CheckPlaces "!a"
    CheckPlaces "1.2.3"
    CheckPlaces "list[0"
End Sub

Private Sub CheckPlaces(expression As String)
    Dim places As Variant
    Dim place As Variant
    Dim expected As String
    Dim actual As String
    Dim differences As String

    expected = RenderPlace("{{ 式 }}", expression)
    places = Array("{{const z = 式}}{{ z }}", "{{const z = [式]}}{{ z[0] }}", "{{const z = {k: 式}}}{{ z.k }}", "{{ (式) }}", "{{ true ? 式 : 0 }}")
    For Each place In places
        actual = RenderPlace(CStr(place), expression)
        If actual <> expected Then differences = differences & place & " は「" & actual & "」" & vbLf
    Next
    AddResult expression, (differences = ""), "{{ 式 }} は「" & expected & "」" & vbLf & differences
End Sub

' place の「式」を expression に置き換えて、結果を返す。エラーになったときは、その説明を返す
Private Function RenderPlace(place As String, expression As String) As String
    Dim actual As String
    Dim problems As String
    Dim reason As String

    TryRender Replace(place, "式", expression), "a: 1" & vbLf & "b: 5" & vbLf & "s: 佐藤" & vbLf & "flag: true" & vbLf & "off: false" & vbLf & "list:" & vbLf & "  - p" & vbLf & "  - q" & vbLf & "o:" & vbLf & "  k: v", actual, problems, reason
    RenderPlace = actual & reason
End Function

Private Sub TestText()
    m_group = "文字"
    CheckRender "記号をエスケープする", "{{v}}", "v: ""a<b&c""", "a&lt;b&amp;c"
    CheckRender "{{ }} の内側の空白は無視する", "{{ v }}", "v: 1", "1"
    CheckRender "コメントの中は埋め込まない", "a<!-- {{x}} -->b", "", "ab"
    CheckRenderProblem "値がないと空にする", "{{x}}", "", "", "値がないため"
    CheckRenderProblem "配列をそのまま書くと空にする", "[{{v}}]", "v:" & vbLf & "  - a", "[]", "そのままは書けません"
    CheckRenderError "}} がないとエラー", "{{ v", "v: 1", "対応する「}}」"
    CheckRenderError "対応していない # はエラー", "{{#unless v}}y{{/unless}}", "v: 1", "使えません"
    CheckRenderError "対応していない : はエラー", "{{:elseif v}}", "v: 1", "対応していない書き方"
    CheckRenderError "コンポーネントのタグを閉じないとエラー", "<my-tag>中身", "", "を閉じる</my-tag>がありません"
    CheckRenderError "中の同じタグを飛ばして、閉じるタグを探す", "<my-tag><my-tag>x</my-tag>", "", "を閉じる</my-tag>がありません"
    CheckRender "<book> の <slot /> には何も出さない", "<a><slot /></a>", "", "<a></a>"
    CheckRenderError "<slot> の中に書くとエラー", "<slot>x</slot>", "", "<slot />の形で書いてください"
    CheckEqual "<br/> は XML として読める", CanParse("<a>x<br/>y</a>"), True
    CheckEqual "<br></br> も XML として読める", CanParse("<a>x<br></br>y</a>"), True
    CheckEqual "閉じていない <br> は読めない", CanParse("<a>x<br>y</a>"), False
    CheckEqual "&nbsp; は読めない", CanParse("<a>x&nbsp;y</a>"), False
End Sub

Private Sub TestYaml()
    m_group = "YAML"
    CheckRender "# の後ろはコメント", "{{v}}", "v: a # c", "a"
    CheckRender """ で囲むと # も値になる", "{{v}}", "v: ""a # b""", "a # b"
    CheckRender "先頭の --- は読み飛ばす", "{{v}}", "# c" & vbLf & "---" & vbLf & "v: a", "a"
    CheckRenderError "2つ目の --- はエラー", "{{v}}", "v: a" & vbLf & "---", "1回だけ"
    CheckRender "値の途中の ' は引用符ではない", "{{v}}", "v: it's # c", "it&apos;s"
    CheckRender "'…' の中は書いたとおり（'' は2つのまま）", "{{v}}", "v: 'it''s'", "it&apos;&apos;s"
    CheckRender "'…' の中の "" はただの文字", "{{v}}", "v: 'a ""b"" # c' # d", "a &quot;b&quot; # c"
    CheckRender """…"" の中は書いたとおり（\n は改行にしない）", "{{v}}", "v: ""C:\new\file"" # c", "C:\new\file"
    CheckRender """…"" の中の \"" は """, "{{v}}", "v: ""a \""b\"" # c"" # d", "a &quot;b&quot; # c"
    CheckRender """…"" の中の ' はただの文字", "{{v}}", "v: ""it's # c"" # d", "it&apos;s # c"
    CheckRender "値の中のタブはそのまま値になる", "{{v}}", "v: a" & vbTab & "b", "a" & vbTab & "b"
    CheckRender "値の前後のタブは取り除き、タブの後ろの # はコメント", "[{{v}}]", "v: " & vbTab & "a" & vbTab & "# c", "[a]"
    CheckRender "引用符で囲むと、前後のタブも値になる", "[{{v}}]", "v: """ & vbTab & "a" & vbTab & """", "[" & vbTab & "a" & vbTab & "]"
    CheckRenderError "字下げのタブはエラー", "{{v}}", "c:" & vbLf & vbTab & "n: 1", "タブ"
    CheckRender "キーのない値だけの配列", "{{#each tags as t}}[{{t}}]{{/each}}", "tags:" & vbLf & "  - a" & vbLf & "  - ""b: c""", "[a][b: c]"
    CheckRender "|- で複数行の値（# は文字、最後の空行は取り除く）", "{{v}}", "v: |-" & vbLf & "  a # b" & vbLf & "" & vbLf & "  c" & vbLf & "" & vbLf & "w: x", "a # b" & vbLf & vbLf & "c"
    CheckRender "配列の項目でも |- を使える", "{{#each items as item}}{{item.memo}}/{{item.name}}{{/each}}", "items:" & vbLf & "  - memo: |-" & vbLf & "      a" & vbLf & "      b" & vbLf & "    name: A", "a" & vbLf & "b/A"
    CheckRender """|-"" と囲むと、ただの文字", "{{v}}", "v: ""|-""", "|-"
    CheckRender "配列の項目の中の配列", "{{#each items as item}}{{item.name}}({{#each item.tags as t}}[{{t}}]{{/each}}){{/each}}", "items:" & vbLf & "  - name: A" & vbLf & "    tags:" & vbLf & "      - 赤" & vbLf & "      - 青" & vbLf & "  - name: B" & vbLf & "    tags:" & vbLf & "      - 緑", "A([赤][青])B([緑])"
    CheckRender "字下げしたキーはまとまりになる", "{{customer.name}}/{{customer.tel}}/{{v}}", "customer:" & vbLf & "  name: A社" & vbLf & "  tel: 03" & vbLf & "v: x", "A社/03/x"
    CheckRender "配列の項目の中のまとまり", "{{#each items as item}}{{item.size.w}}x{{item.size.h}};{{/each}}", "items:" & vbLf & "  - name: A" & vbLf & "    size:" & vbLf & "      w: 10" & vbLf & "      h: 20", "10x20;"
    CheckRenderError "配列の項目のキーの字下げがずれるとエラー", "{{v}}", "items:" & vbLf & "  - name: A" & vbLf & "   price: 1", "3行目"
    CheckRender "配列は、キーと同じ深さから書ける", "{{#each tags as t}}[{{t}}]{{/each}}", "tags:" & vbLf & "- a" & vbLf & "- b" & vbLf & "v: x", "[a][b]"
    CheckRenderError "キーの字下げがずれるとエラー", "{{v}}", "a: 1" & vbLf & "  b: 2", "2行目: 字下げ"
    CheckRenderError "同じキーが2つあるとエラー", "{{v}}", "v: 1" & vbLf & "v: 2", "「v」が2回"
    CheckRenderError "「:」がないとエラー", "{{v}}", "v 1", "「キー: 値」の形"
    CheckRenderError "「:」の後ろにスペースがないとエラー", "{{v}}", "v:1", "「キー: 値」の形"
    CheckRenderError "「-」の後ろにスペースがないとエラー", "{{v}}", "items:" & vbLf & "  -a", "半角スペースが必要"
    CheckRenderError "キーのない配列はエラー", "{{v}}", "- a", "配列の上に"
    CheckRender "TRUE は true と同じ", "{{ v }}{{#if v == true}}y{{:else}}n{{/if}}", "v: TRUE", "truey"
    CheckRender "False は false と同じ", "{{ v }}{{#if v == false}}y{{:else}}n{{/if}}", "v: False # c", "falsey"
    CheckRender "配列の項目の TRUE も true と同じ", "{{#each items as item}}{{ item }},{{/each}}", "items:" & vbLf & "  - TRUE" & vbLf & "  - 'TRUE'", "true,TRUE,"
    CheckRender "引用符で囲んだ TRUE は文字", "{{ v }}{{#if v == true}}y{{:else}}n{{/if}}", "v: 'TRUE'", "TRUEn"
    CheckRender "TRUE で始まる値は文字", "{{ v }}", "v: TRUE COLOR", "TRUE COLOR"
End Sub

Private Sub TestColor()
    Dim reason As String

    m_group = "色"
    CheckEqual "#FF0000 は赤", XmlToBook.ConvertColor("[#FF0000]"), RGB(255, 0, 0)
    CheckEqual "小文字も読める", XmlToBook.ConvertColor("[#ddebf7]"), RGB(&HDD, &HEB, &HF7)

    On Error Resume Next
    XmlToBook.ConvertColor "[#F00]"
    reason = Err.Description
    On Error GoTo 0
    CheckError "3桁はエラー", reason, "不正な値です"
End Sub

Private Sub TestFontSize()
    Dim reason As String

    m_group = "文字の大きさ"
    CheckEqual "12 は 12 ポイント", XmlToBook.ConvertFontSize("12"), 12
    CheckEqual "10.5 は 10.5 ポイント", XmlToBook.ConvertFontSize("10.5"), 10.5

    On Error Resume Next
    XmlToBook.ConvertFontSize "0.5"
    reason = Err.Description
    On Error GoTo 0
    CheckError "0.5 は小さすぎてエラー", reason, "文字の大きさは1から409までにしてください"
End Sub

Private Sub TestSizeText()
    m_group = "大きさのクラス"
    CheckEqual "text-12 は 12", XmlToBook.ReadSizeText("text-12", "text-"), "12"
    CheckEqual "h-22.5 は 22.5", XmlToBook.ReadSizeText("h-22.5", "h-"), "22.5"
    CheckEqual "w-0 は 0", XmlToBook.ReadSizeText("w-0", "w-"), "0"
    CheckEqual "変数を置き換えた後の h-[45] は 45", XmlToBook.ReadSizeText("h-[45]", "h-"), "45"
    CheckEqual "単位を書いた text-12pt は数ではない", XmlToBook.ReadSizeText("text-12pt", "text-"), ""
    CheckEqual "前の書き方の text-[12pt] は数ではない", XmlToBook.ReadSizeText("text-[12pt]", "text-"), ""
    CheckEqual "色の text-[#C00000] は数ではない", XmlToBook.ReadSizeText("text-[#C00000]", "text-"), ""
    CheckEqual "マイナスの h--5 は数ではない", XmlToBook.ReadSizeText("h--5", "h-"), ""
    CheckEqual "数のない h- は数ではない", XmlToBook.ReadSizeText("h-", "h-"), ""
    CheckEqual "1.2.3 は数ではない", XmlToBook.ReadSizeText("w-1.2.3", "w-"), ""
End Sub

Private Sub TestRule()
    Dim rule As Variant

    m_group = "入力規則"
    rule = ReadRuleText("<rule name='a' type='list'><option>未着手</option><option>対応 中</option></rule>")
    CheckEqual "<option>をカンマでつなぐ（スペースはそのまま）", rule(2), "未着手,対応 中"
    rule = ReadRuleText("<rule name='a' type='number' min='0' max='100'/>")
    CheckEqual "min と max で、その間", rule(1) & " " & rule(2) & " " & rule(3), xlBetween & " 0 100"
    rule = ReadRuleText("<rule name='a' type='number' min='0.5'/>")
    CheckEqual "min だけで、それ以上", rule(1) & " " & rule(2), xlGreaterEqual & " 0.5"
    rule = ReadRuleText("<rule name='a' type='number' max='10'/>")
    CheckEqual "max だけで、それ以下", rule(1) & " " & rule(2), xlLessEqual & " 10"
    rule = ReadRuleText("<rule name='a' type='date' min='2026-01-01'/>")
    CheckEqual "日付はシリアル値にする", rule(0) & " " & rule(2), xlValidateDate & " " & CDbl(DateSerial(2026, 1, 1))
    rule = ReadRuleText("<rule name='a' type='number' min='0'/>")
    CheckEqual "alert を書かないと停止", rule(4) & " " & rule(5), xlValidAlertStop & " " & True
    rule = ReadRuleText("<rule name='a' type='number' min='0' alert='warn'/>")
    CheckEqual "alert=""warn"" は注意", rule(4) & " " & rule(5), xlValidAlertWarning & " " & True
    rule = ReadRuleText("<rule name='a' type='number' min='0' alert='info'/>")
    CheckEqual "alert=""info"" は情報", rule(4) & " " & rule(5), xlValidAlertInformation & " " & True
    rule = ReadRuleText("<rule name='a' type='number' min='0' alert='none'/>")
    CheckEqual "alert=""none"" はエラー メッセージを出さない", rule(5), False

    CheckRuleError "type がないとエラー", "<rule name='a'/>", "typeを書いて"
    CheckRuleError "対応していない type はエラー", "<rule name='a' type='text'/>", "対応していないtype"
    CheckRuleError "<option> がないとエラー", "<rule name='a' type='list'/>", "<option>を書いて"
    CheckRuleError "空の <option> はエラー", "<rule name='a' type='list'><option/></rule>", "<option>が空"
    CheckRuleError "<option> のカンマはエラー", "<rule name='a' type='list'><option>a,b</option></rule>", "カンマは使えません"
    CheckRuleError "255文字を超えるとエラー", "<rule name='a' type='list'><option>" & String(200, "a") & "</option><option>" & String(55, "b") & "</option></rule>", "255文字"
    CheckRuleError "number に min も max もないとエラー", "<rule name='a' type='number'/>", "minかmax"
    CheckRuleError "数値でない min はエラー", "<rule name='a' type='number' min='x'/>", "minは数値"
    CheckRuleError "日付でない max はエラー", "<rule name='a' type='date' max='x'/>", "maxは日付"
    CheckRuleError "対応していない alert はエラー", "<rule name='a' type='number' min='0' alert='error'/>", "対応していないalert"
    CheckRuleError "min が max より大きいとエラー", "<rule name='a' type='number' min='10' max='1'/>", "max以下"
End Sub

Private Sub TestHighlight()
    m_group = "条件付き書式"
    CheckEqual "match に * がなければ、等しい", JoinHighlightText("<highlight match='OK'/>"), xlCellValue & "|" & xlEqual & "|=""OK""|||"
    CheckEqual "数の match は、数として比べる", JoinHighlightText("<highlight match='-1.5'/>"), xlCellValue & "|" & xlEqual & "|-1.5|||"
    CheckEqual "1,000 は、文字として比べる", JoinHighlightText("<highlight match='1,000'/>"), xlCellValue & "|" & xlEqual & "|=""1,000""|||"
    CheckEqual "match の "" は、2つにして渡す", JoinHighlightText("<highlight match='a""b'/>"), xlCellValue & "|" & xlEqual & "|=""a""""b""|||"
    CheckEqual "*OK* は、含む", JoinHighlightText("<highlight match='*OK*'/>"), xlTextString & "||||OK|" & xlContains
    CheckEqual "OK* は、で始まる", JoinHighlightText("<highlight match='OK*'/>"), xlTextString & "||||OK|" & xlBeginsWith
    CheckEqual "*OK は、で終わる", JoinHighlightText("<highlight match='*OK'/>"), xlTextString & "||||OK|" & xlEndsWith
    CheckEqual "min だけで、それ以上", JoinHighlightText("<highlight min='0.9'/>"), xlCellValue & "|" & xlGreaterEqual & "|0.9|||"
    CheckEqual "max だけで、それ以下", JoinHighlightText("<highlight max='20'/>"), xlCellValue & "|" & xlLessEqual & "|20|||"
    CheckEqual "min と max で、その間", JoinHighlightText("<highlight min='0' max='100'/>"), xlCellValue & "|" & xlBetween & "|0|100||"
    CheckEqual "formula-r1c1 は、式をそのまま渡す", JoinHighlightText("<highlight formula-r1c1='=TODAY()&gt;RC'/>"), xlExpression & "||=TODAY()>RC|||"

    CheckHighlightError "空の formula-r1c1 はエラー", "<highlight formula-r1c1=''/>", "式を書いて"
    CheckHighlightError "条件がないとエラー", "<highlight class='font-bold'/>", "matchかminかmax"
    CheckHighlightError "空の match はエラー", "<highlight match=''/>", "比べる文字を書いて"
    CheckHighlightError "* だけの match はエラー", "<highlight match='*'/>", "比べる文字を書いて"
    CheckHighlightError "** の match はエラー", "<highlight match='**'/>", "比べる文字を書いて"
    CheckHighlightError "真ん中の * はエラー", "<highlight match='A*B'/>", "前と後ろだけ"
    CheckHighlightError "数値でない min はエラー", "<highlight min='x'/>", "minは数値"
    CheckHighlightError "min が max より大きいとエラー", "<highlight min='10' max='1'/>", "max以下"
End Sub

' 同じ名前の定義が2つあるときに、後に書いたほうを使うか。テストフォルダーに一時的なフォルダーを作り、実際にブックを作って確かめる
Private Sub TestDefinitionOrder()
    Dim fso As Object
    Dim folder As String
    Dim xmlText As String
    Dim book As Workbook

    m_group = "同じ名前の定義"
    xmlText = "<book><head>" & _
        "<class name=""a"" value=""bg-[#FF0000]""/><class name=""a"" value=""bg-[#0000FF]""/>" & _
        "<var name=""--b"" value=""#FF0000""/><var name=""--b"" value=""#0000FF""/>" & _
        "<rule name=""c"" type=""number"" min=""1""/><rule name=""c"" type=""number"" min=""2""/>" & _
        "<condition name=""d""><highlight min=""1"" class=""font-bold""/></condition>" & _
        "<condition name=""d""><highlight min=""2"" class=""font-bold""/></condition>" & _
        "</head><sheet name=""a"">" & _
        "<cell address=""A1"" class=""a"">1</cell><cell address=""A2"" class=""bg-[--b]"">1</cell>" & _
        "<cell address=""A3"" rule=""c"">2</cell><cell address=""A4"" condition=""d"">2</cell>" & _
        "</sheet></book>"

    Set fso = CreateObject("Scripting.FileSystemObject")
    folder = TestRunner.GetTestFolder() & "\" & fso.GetTempName & "\"
    fso.CreateFolder folder
    Set book = XmlToBook.BuildBook(xmlText, folder & "excellent定義テスト.xlsx", folder)
    With book.Worksheets(1)
        CheckEqual "<class>は後に書いたほうを使う", .Range("A1").Interior.Color, RGB(0, 0, 255)
        CheckEqual "<var>は後に書いたほうを使う", .Range("A2").Interior.Color, RGB(0, 0, 255)
        CheckEqual "<rule>は後に書いたほうを使う", .Range("A3").Validation.Formula1, "2"
        CheckEqual "<condition>は後に書いたほうだけを使う", .Range("A4").FormatConditions.Count, 1
        CheckEqual "<condition>は後に書いたほうの条件になる", Replace(.Range("A4").FormatConditions(1).Formula1, "=", ""), "2"
    End With
    book.Close SaveChanges:=False
    fso.DeleteFolder Left(folder, Len(folder) - 1)
End Sub

' ---------------------------------------------------------------- 確かめる道具

Private Sub CheckEqual(testName As String, actual As Variant, expected As Variant)
    If actual = expected Then
        AddResult testName, True, ""
    Else
        AddResult testName, False, "結果: " & actual & vbLf & "期待: " & expected
    End If
End Sub

Private Sub CheckRender(testName As String, template As String, yamlText As String, expected As String)
    Dim actual As String
    Dim problems As String
    Dim reason As String

    If Not TryRender(template, yamlText, actual, problems, reason) Then
        AddResult testName, False, "エラーになりました: " & reason
    ElseIf actual <> expected Then
        AddResult testName, False, "結果: " & actual & vbLf & "期待: " & expected
    ElseIf problems <> "" Then
        AddResult testName, False, "ログに問題が出ました: " & problems
    Else
        AddResult testName, True, ""
    End If
End Sub

Private Sub CheckRenderProblem(testName As String, template As String, yamlText As String, expected As String, problemPart As String)
    Dim actual As String
    Dim problems As String
    Dim reason As String

    If Not TryRender(template, yamlText, actual, problems, reason) Then
        AddResult testName, False, "エラーになりました: " & reason
    ElseIf actual <> expected Then
        AddResult testName, False, "結果: " & actual & vbLf & "期待: " & expected
    ElseIf InStr(problems, problemPart) = 0 Then
        AddResult testName, False, "ログに「" & problemPart & "」が出ませんでした。出た問題: " & problems
    Else
        AddResult testName, True, ""
    End If
End Sub

Private Sub CheckRenderError(testName As String, template As String, yamlText As String, reasonPart As String)
    Dim actual As String
    Dim problems As String
    Dim reason As String

    If TryRender(template, yamlText, actual, problems, reason) Then
        AddResult testName, False, "エラーになりませんでした。結果: " & actual
    Else
        CheckError testName, reason, reasonPart
    End If
End Sub

Private Sub CheckError(testName As String, reason As String, reasonPart As String)
    If reason = "" Then
        AddResult testName, False, "エラーになりませんでした。"
    ElseIf InStr(reason, reasonPart) = 0 Then
        AddResult testName, False, "エラーの説明に「" & reasonPart & "」がありません: " & reason
    Else
        AddResult testName, True, ""
    End If
End Sub

Private Sub TestPrint()
    m_group = "印刷の設定"
    CheckEqual "書いていない属性は設定しない", JoinPrintText("<print/>"), ""
    CheckEqual "印刷範囲と向きと用紙", JoinPrintText("<print area='A1:F40' orientation='landscape' paper='a4'/>"), _
               "PrintArea=$A$1:$F$40|Orientation=" & xlLandscape & "|PaperSize=" & xlPaperA4
    CheckEqual "scale は拡大/縮小", JoinPrintText("<print scale='80'/>"), "Zoom=80"
    CheckEqual "fit-width だけなら縦は自動", JoinPrintText("<print fit-width='1'/>"), "Zoom=False|FitToPagesWide=1|FitToPagesTall=False"
    CheckEqual "fit-width と fit-height", JoinPrintText("<print fit-width='2' fit-height='3'/>"), "Zoom=False|FitToPagesWide=2|FitToPagesTall=3"
    CheckEqual "タイトル行とタイトル列", JoinPrintText("<print title-rows='1:3' title-columns='A:B'/>"), "PrintTitleRows=$1:$3|PrintTitleColumns=$A:$B"
    CheckEqual "center はスペース区切り", JoinPrintText("<print center='horizontal  vertical'/>"), "CenterHorizontally=True|CenterVertically=True"
    CheckEqual "余白は cm をポイントにする", JoinPrintText("<print margin-top='2.5' margin-footer='0'/>"), _
               "TopMargin=" & Application.CentimetersToPoints(2.5) & "|FooterMargin=0"
    CheckEqual "6つの余白", JoinPrintText("<print margin-top='1' margin-bottom='1' margin-left='1' margin-right='1' margin-header='1' margin-footer='1'/>"), _
               Replace("TopMargin=#|BottomMargin=#|LeftMargin=#|RightMargin=#|HeaderMargin=#|FooterMargin=#", "#", Application.CentimetersToPoints(1))

    CheckEqual "ヘッダーとフッターの左・中央・右", JoinPrintText("<print><header><left>A</left><center>B</center><right>C</right></header><footer><left>D</left><center>E</center><right>F</right></footer></print>"), _
               "LeftHeader=A|CenterHeader=B|RightHeader=C|LeftFooter=D|CenterFooter=E|RightFooter=F"
    CheckEqual "ページ番号などを Excel の記号にする", JoinPrintText("<print><footer><center><pagenumber/> / <pagecount/> ページ</center></footer></print>"), _
               "CenterFooter=&P / &N ページ"
    CheckEqual "7つの記号", JoinPrintText("<print><header><left><pagenumber/><pagecount/><printdate/><printtime/><filename/><filepath/><sheetname/></left></header></print>"), _
               "LeftHeader=&P&N&D&T&F&Z&A"
    CheckEqual "タグの間は &#160; で空ける", JoinPrintText("<print><header><right><printdate/>&#160;<printtime/></right></header></print>"), "RightHeader=&D" & ChrW(160) & "&T"
    CheckEqual "文字の & は && にする", JoinPrintText("<print><header><left>A&amp;B</left></header></print>"), "LeftHeader=A&&B"

    CheckPrintError "対応していない orientation はエラー", "<print orientation='wide'/>", "対応していないorientation"
    CheckPrintError "対応していない paper はエラー", "<print paper='A4'/>", "対応していないpaper"
    CheckPrintError "scale と fit-width はどちらか一方", "<print scale='80' fit-width='1'/>", "どちらか一方"
    CheckPrintError "範囲の外の scale はエラー", "<print scale='500'/>", "10から400"
    CheckPrintError "整数でない fit-height はエラー", "<print fit-height='1.5'/>", "1から32767"
    CheckPrintError "0 の fit-width はエラー", "<print fit-width='0'/>", "1から32767"
    CheckPrintError "対応していない center はエラー", "<print center='middle'/>", "対応していないcenter"
    CheckPrintError "数値でない余白はエラー", "<print margin-left='1cm'/>", "margin-leftは0以上の数値"
    CheckPrintError "負の余白はエラー", "<print margin-right='-1'/>", "margin-rightは0以上の数値"
    CheckPrintError "<print> の中の <header> と <footer> 以外はエラー", "<print><left>A</left></print>", "<header>と<footer>だけ"
    CheckPrintError "<header> の中の <left> などの外の文字はエラー", "<print><header>A</header></print>", "<left>、<center>、<right>だけ"
    CheckPrintError "対応していない記号のタグはエラー", "<print><header><left><page/></left></header></print>", "書けないタグです: <page>"
End Sub

Private Sub TestAddresses()
    m_group = "番地をつなぐ"
    CheckEqual "1つのセル", JoinBlockText("2,3,1,1"), "C2"
    CheckEqual "縦に続くセルは1つの範囲にする", JoinBlockText("2,3,1,1 3,3,1,1 4,3,1,1"), "C2:C4"
    CheckEqual "離れたセルはカンマでつなぐ", JoinBlockText("2,3,1,1 4,3,1,1 6,3,1,1"), "C2,C4,C6"
    CheckEqual "列ごとに縦につなぐ", JoinBlockText("1,1,1,1 1,2,1,1 2,1,1,1 2,2,1,1"), "A1:A2,B1:B2"
    CheckEqual "幅の違うブロックはつながない", JoinBlockText("1,1,1,2 2,1,1,1"), "A1:B1,A2"
    CheckEqual "結合するブロックも、縦に続けばつなぐ", JoinBlockText("1,1,2,2 3,1,1,2"), "A1:B3"
    CheckLongAddresses
End Sub

' 1行おきの200セルが、255文字以下に分かれて、全部残るか
Private Sub CheckLongAddresses()
    Dim blockText As String
    Dim areaText As Variant
    Dim cellCount As Long
    Dim maxLength As Long
    Dim index As Long

    For index = 1 To 200
        blockText = blockText & " " & index * 2 & ",1,1,1"
    Next
    For Each areaText In Split(JoinBlockText(Mid(blockText, 2)), "|")
        If Len(areaText) > maxLength Then maxLength = Len(areaText)
        cellCount = cellCount + UBound(Split(areaText, ",")) + 1
    Next
    CheckEqual "長い番地は255文字以下に分ける", maxLength <= 255, True
    CheckEqual "分けてもセルは減らない", cellCount, 200
End Sub

' <span>のある文字の読み取り。期待する値は "セルの文字|何文字目からか,文字数"。改行は / で書く
Private Sub TestSpans()
    m_group = "span"
    CheckSpans "文字の途中", "締切は<span class=""italic"">12月25日</span>です", "締切は12月25日です|4,6"
    CheckSpans "<span>の外側の空白", "Due <span class=""italic"">Dec</span> 25", "Due Dec 25|5,3"
    CheckSpans "<span>の間の空白", "<span class=""italic"">Due</span> <span class=""italic"">Dec</span>", "Due Dec|1,3|5,3"
    CheckSpans "空白がなければ、つなげる", "<span class=""italic"">Due</span><span class=""italic"">Dec</span>", "DueDec|1,3|4,3"
    CheckSpans "改行と字下げは、スペース1つ", vbLf & "  a" & vbLf & "  <span class=""italic"">b</span>" & vbLf & "  <span class=""italic"">c</span>" & vbLf, "a b c|3,1|5,1"
    CheckSpans "<span>の中の<br/>", "a<span class=""italic"">b<br/>c</span>", "ab/c|2,3"
    CheckSpans "入れ子は内側が先", "<span class=""italic"">a<span class=""underline"">b</span>c</span>", "abc|2,1|1,3"
    CheckSpans "classがなければ、文字だけを読む", "a <span>b</span>", "a b"
    CheckSpans "空の<span>", "a<span class=""italic""></span>b", "ab"
    CheckSpans "<span>がないときは、前後の空白を取り除く", " a <br/> b ", "a/b"
    CheckSpans "文字の後ろの<img>は、文字に入れない", "AAA<img src=""a.png""/>", "AAA"
    CheckSpans "文字の前の<img>は、文字に入れない", "<img src=""a.png""/>AAA", "AAA"
    CheckSpans "文字の間の<img>は、文字に入れない", "AAA<img src=""a.png""/>BBB", "AAABBB"
    CheckSpans "<chart>の中の文字は、文字に入れない", "AAA<chart data=""A1:B2""><title>題名</title><axis>円</axis></chart>", "AAA"
End Sub

Private Sub CheckSpans(testName As String, content As String, expected As String)
    Dim spans As Collection
    Dim span As Variant
    Dim actual As String

    Set spans = New Collection
    actual = Replace(XmlToBook.ReadCellText(Common.ParseXml(XmlToBook.MarkSpanSpaces("<cell>" & content & "</cell>")).documentElement, spans), vbLf, "/")
    For Each span In spans
        actual = actual & "|" & span(1) & "," & span(2)
    Next
    CheckEqual testName, actual, expected
End Sub

' 値をまとめて書き込んでも、1つずつ書き込んだときと同じになるか。新しいブックに書き込み、保存せずに閉じる
Private Sub TestValues()
    Dim book As Workbook

    m_group = "値をまとめて書き込む"
    Set book = Workbooks.Add
    CheckSameValues book.Worksheets(1), 1, "@", "Value", Array("001", "=A1", "2026-01-02", "1/2", "10%", "TRUE", "")
    CheckSameValues book.Worksheets(1), 4, "General", "Value", Array("あ", "001", "1200", "1,200", "￥1,200", "10%", "1/2", "2026-01-02", "2026年1月2日", "3月", "10:30", "1E5", "TRUE", "#N/A", "-5", "(5)", " a ", "a" & vbLf & "b", "'=A1", "'千円", "", Empty, 1200.5, DateSerial(2026, 1, 2), DateSerial(2026, 1, 2) + TimeSerial(10, 30, 0))
    CheckSameValues book.Worksheets(1), 7, "#,##0", "Formula", Array("=1+2", "=SUM($A$1:$A$3)", "=""a""&""b""")
    CheckSameValues book.Worksheets(1), 10, "General", "Value", Array("a", String(9000, "x"), "b")
    ' R1C1の式は、左の列と右の列で結果が同じになるように、決まった番地か同じ列だけを指す
    CheckSameValues book.Worksheets(1), 13, "#,##0", "FormulaR1C1", Array("=R1C1+1", "=R[-1]C*2", "=SUM(R[-2]C:R[-1]C)")
    book.Close SaveChanges:=False
End Sub

' 左の列に1つずつ、右の列にまとめて書き込み、セルの中身と表示形式を比べる
Private Sub CheckSameValues(sheet As Worksheet, columnIndex As Long, formatText As String, kind As String, values As Variant)
    Dim blocks As Collection
    Dim allBlocks As New Collection
    Dim index As Long

    sheet.Columns(columnIndex).Resize(, 2).NumberFormat = formatText
    For index = 0 To UBound(values)
        Set blocks = New Collection
        blocks.Add Array(sheet.Cells(index + 1, columnIndex), Nothing, index + 1, columnIndex, 1, 1, values(index))
        XmlToBook.WriteValues blocks, kind
        allBlocks.Add Array(sheet.Cells(index + 1, columnIndex + 1), Nothing, index + 1, columnIndex + 1, 1, 1, values(index))
    Next
    XmlToBook.WriteValues allBlocks, kind

    For index = 0 To UBound(values)
        CheckEqual "「" & Left(values(index), 20) & "」（" & TypeName(values(index)) & "、" & formatText & "）", _
                   DescribeCell(sheet.Cells(index + 1, columnIndex + 1)), DescribeCell(sheet.Cells(index + 1, columnIndex))
    Next
End Sub

Private Function DescribeCell(cell As Range) As String
    Dim content As String

    ' 長い文字列は、Formulaでは読めない。数式は、隣の列と比べられるようにR1C1形式で読む
    If cell.HasFormula Then content = cell.FormulaR1C1 Else content = CStr(cell.Value2)
    DescribeCell = TypeName(cell.Value) & " | " & content & " | " & cell.NumberFormat & " | " & cell.PrefixCharacter
End Function

' 罫線をまとめて引いても、1つずつ引いたときと同じになるか。新しいブックに引き、保存せずに閉じる
Private Sub TestBorders()
    Dim book As Workbook
    Dim sheet As Worksheet
    Dim lineText As Variant
    Dim side As Variant

    m_group = "罫線をまとめて引く"
    Set book = Workbooks.Add
    Set sheet = book.Worksheets(1)
    For Each lineText In Array(xlContinuous & "|" & xlThin & "|", xlDash & "|" & xlMedium & "|255", xlDouble & "|" & xlThin & "|", xlLineStyleNone & "||")
        For Each side In Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight)
            CheckSameBorders sheet, CStr(lineText), CLng(side), 1
            CheckSameBorders sheet, CStr(lineText), CLng(side), 1, True
        Next
        CheckSameBorders sheet, CStr(lineText), xlEdgeBottom, 3
        CheckSameBorders sheet, CStr(lineText), xlInsideVertical, 3
    Next
    CheckSharedBorder sheet, "上下のセルで共有する線は、後に引いたほうだけになる", 1, 0, xlEdgeBottom, xlEdgeTop
    CheckSharedBorder sheet, "左右のセルで共有する線は、後に引いたほうだけになる", 0, 1, xlEdgeRight, xlEdgeLeft
    book.Close SaveChanges:=False
End Sub

' 前のブックを残すか入れ替えるかを、テストフォルダーに一時的なフォルダーを作り、実際に保存して確かめる
Private Sub TestSave()
    Const XML_TEXT As String = "<book><sheet name=""a""><cell address=""A1"">1</cell></sheet></book>"
    Dim fso As Object
    Dim folder As String
    Dim savePath As String
    Dim renamedPath As String
    Dim book As Workbook
    Dim i As Long

    m_group = "保存"
    Set fso = CreateObject("Scripting.FileSystemObject")
    folder = TestRunner.GetTestFolder() & "\" & fso.GetTempName & "\"
    fso.CreateFolder folder
    savePath = folder & "excellent保存テスト.xlsx"

    XmlToBook.BuildBook XML_TEXT, savePath, folder, False, renamedPath
    CheckEqual "前のブックがなければ、名前を変えない", renamedPath, ""

    XmlToBook.BuildBook XML_TEXT, savePath, folder, False, renamedPath
    CheckEqual "開いている前のブックに、番号を付けて残す", Mid(renamedPath, Len(folder) + 1), "excellent保存テスト (1).xlsx"
    CheckEqual "番号を付けたブックがある", fso.FileExists(folder & "excellent保存テスト (1).xlsx"), True

    Set book = Workbooks("excellent保存テスト.xlsx")
    book.Worksheets(1).Range("A1").Value = 2
    XmlToBook.BuildBook XML_TEXT, savePath, folder, False, renamedPath
    CheckEqual "保存していない変更も、番号を付けたほうに残る", Workbooks("excellent保存テスト (2).xlsx").Worksheets(1).Range("A1").Value, 2

    Set book = Workbooks("excellent保存テスト.xlsx")
    book.Worksheets(1).Range("A1").Value = 2
    book.Windows(1).ScrollRow = 5
    Set book = XmlToBook.BuildBook(XML_TEXT, savePath, folder, True, renamedPath)
    CheckEqual "入れ替えるときは、手で変えていても残さない", renamedPath, ""
    CheckEqual "入れ替えると、新しい中身になる", book.Worksheets(1).Range("A1").Value, 1
    CheckEqual "入れ替えても、表示している位置は変わらない", book.Windows(1).ScrollRow, 5

    book.Close SaveChanges:=False
    XmlToBook.BuildBook XML_TEXT, savePath, folder, False, renamedPath
    CheckEqual "閉じている前のブックにも、番号を付けて残す", Mid(renamedPath, Len(folder) + 1), "excellent保存テスト (3).xlsx"

    For i = Workbooks.Count To 1 Step -1
        If Workbooks(i).Name Like "excellent保存テスト*" Then Workbooks(i).Close SaveChanges:=False
    Next
    fso.DeleteFolder Left(folder, Len(folder) - 1)
End Sub

Private Sub TestCellValues()
    Dim sheet As Worksheet

    m_group = "セルと値"
    Set sheet = BuildSheet( _
        "<cell address='A1'>普通の文字</cell>" & _
        "<cell address='A2'>1行目<br/>2行目</cell>" & _
        "<cell address='A3'>1行目<br></br>2行目</cell>" & _
        "<cell address='A4'>前&#160;後</cell>" & _
        "<cell address='A5'>42</cell>" & _
        "<cell address='A6'>=これは文字</cell>" & _
        "<cell address='A7' type='text'>00123</cell>" & _
        "<cell address='A8' type='number'>1234.5</cell>" & _
        "<cell address='A9' type='date'>2026/12/19</cell>" & _
        "<cell address='A10' type='formula'>=A8*2</cell>" & _
        "<cell address='A11' type='formula-r1c1'>=R[-3]C*2</cell>")
    With sheet
        CheckEqual "文字をそのまま書く", .Range("A1").Value, "普通の文字"
        CheckEqual "<br/> で改行する", .Range("A2").Value, "1行目" & vbLf & "2行目"
        CheckEqual "<br></br> と書いても改行する", .Range("A3").Value, "1行目" & vbLf & "2行目"
        CheckEqual "&#160; で空白を書く", .Range("A4").Value, "前" & ChrW(160) & "後"
        CheckEqual "type なしの数字は数値", .Range("A5").Value, 42
        CheckEqual "type なしの = で始まる文字は文字", .Range("A6").Value, "=これは文字"
        CheckEqual "type なしの = で始まる文字は数式にしない", .Range("A6").HasFormula, False
        CheckEqual "type=text は先頭の0を残す", .Range("A7").Value, "00123"
        CheckEqual "type=number は数値", .Range("A8").Value, 1234.5
        CheckEqual "type=date は日付", .Range("A9").Value, DateSerial(2026, 12, 19)
        CheckEqual "type=formula は数式", .Range("A10").Formula, "=A8*2"
        CheckEqual "type=formula の結果", .Range("A10").Value, 2469
        CheckEqual "type=formula-r1c1 は、自分のセルから数えた数式", .Range("A11").Formula, "=A8*2"
        CheckEqual "type=formula-r1c1 の結果", .Range("A11").Value, 2469
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

' 画面の拡大率によって 45.1 のようになるので、行の高さと列の幅は四捨五入して比べる
Private Sub TestSizes()
    Dim sheet As Worksheet

    m_group = "行の高さと列の幅"
    Set sheet = BuildSheet( _
        "<cell address='C1'>見えない</cell>" & _
        "<cell address='A3' class='h-45'>高い行</cell>" & _
        "<cell address='A4' class='h-40'>40</cell>" & _
        "<cell address='E1' class='w-30'>E列</cell>", _
        "<column address='B' width='18'/><column address='C' width='0'/>" & _
        "<row address='2' height='45'/><row address='4' height='20'/>")
    With sheet
        CheckEqual "<column> で列の幅を決める", Round(.Columns("B").ColumnWidth), 18
        CheckEqual "列の幅を0にすると、列が見えなくなる", .Columns("C").Hidden, True
        CheckEqual "<row> で行の高さを決める", Round(.Rows(2).RowHeight), 45
        CheckEqual "h- で行の高さを決める", Round(.Rows(3).RowHeight), 45
        CheckEqual "同じ行に高さが2つあるときは、高いほう", Round(.Rows(4).RowHeight), 40
        CheckEqual "w- で列の幅を決める", Round(.Columns("E").ColumnWidth), 30
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestImages()
    Dim sheet As Worksheet
    Dim imageWidth As Double

    m_group = "画像"
    Set sheet = BuildSheet( _
        "<img address='B2' src='images/logo.png'/>" & _
        "<img address='B10' src='images/logo.png' width='2' height='2'/>")
    With sheet.Shapes(1)
        CheckEqual "address のセルに置く", .TopLeftCell.Address, "$B$2"
        imageWidth = .Width
        .ScaleWidth 1, msoTrue
        CheckEqual "大きさを書かなければ、元の大きさ", Round(imageWidth, 1), Round(.Width, 1)
    End With
    With sheet.Shapes(2)
        CheckEqual "2つ目の画像も、address のセルに置く", .TopLeftCell.Address, "$B$10"
        CheckEqual "width は cm", Round(.Width / Application.CentimetersToPoints(1), 1), 2
        CheckEqual "height は cm。縦横の比は変わる", Round(.Height / Application.CentimetersToPoints(1), 1), 2
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestAlign()
    Dim sheet As Worksheet

    m_group = "配置"
    Set sheet = BuildSheet( _
        "<cell address='A1' type='number' class='text-left'>42</cell>" & _
        "<cell address='A2' class='text-center'>a</cell>" & _
        "<cell address='A3' class='text-right'>a</cell>" & _
        "<cell address='A4' class='wrap'>a</cell>" & _
        "<cell address='A5' class='align-top'>a</cell>" & _
        "<cell address='A6' class='align-middle'>a</cell>" & _
        "<cell address='A7' class='align-bottom'>a</cell>" & _
        "<cell address='A8' class='shrink'>a</cell>" & _
        "<cell address='A9' class='wrap shrink'>a</cell>")
    With sheet
        CheckEqual "text-left は、数値でも左", .Range("A1").HorizontalAlignment, xlLeft
        CheckEqual "text-center は中央", .Range("A2").HorizontalAlignment, xlCenter
        CheckEqual "text-right は右", .Range("A3").HorizontalAlignment, xlRight
        CheckEqual "wrap は折り返す", .Range("A4").WrapText, True
        CheckEqual "align-top は上", .Range("A5").VerticalAlignment, xlTop
        CheckEqual "align-middle は縦の中央", .Range("A6").VerticalAlignment, xlCenter
        CheckEqual "align-bottom は下", .Range("A7").VerticalAlignment, xlBottom
        CheckEqual "shrink は縮小して全体を表示する", .Range("A8").ShrinkToFit, True
        CheckEqual "wrap と shrink を両方書いても、折り返す", .Range("A9").WrapText, True
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestFormat()
    Dim sheet As Worksheet

    ' CP932にない円記号（U+00A5）は、ChrWで書く
    m_group = "表示形式"
    Set sheet = BuildSheet( _
        "<cell address='A1' type='number' format='#,##0'>1234500</cell>" & _
        "<cell address='A2' type='number' format='" & ChrW(165) & "#,##0'>1234500</cell>" & _
        "<cell address='A3' type='number' format='#,##0""円""'>1234500</cell>" & _
        "<cell address='A4' type='number' format='0.0%'>0.125</cell>" & _
        "<cell address='A5' type='date' format='yyyy年m月d日'>2026/12/19</cell>" & _
        "<cell address='A6' type='date' format='ggge年m月d日'>2026/12/19</cell>", _
        "<column address='A' width='30'/>")
    With sheet
        CheckEqual "3桁ごとのカンマ", .Range("A1").Text, "1,234,500"
        CheckEqual "円記号", .Range("A2").Text, ChrW(165) & "1,234,500"
        CheckEqual "属性を ' で囲むと、"" を含む形式を書ける", .Range("A3").Text, "1,234,500円"
        CheckEqual "パーセント", .Range("A4").Text, "12.5%"
        CheckEqual "日付", .Range("A5").Text, "2026年12月19日"
        CheckEqual "和暦", .Range("A6").Text, "令和8年12月19日"
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestFontClasses()
    Dim sheet As Worksheet

    m_group = "文字と背景のクラス"
    Set sheet = BuildSheet( _
        "<cell address='A1' class='font-bold'>a</cell>" & _
        "<cell address='A2' class='bg-[#FFF2CC]'>a</cell>" & _
        "<cell address='A3' class='text-[#C00000]'>a</cell>" & _
        "<cell address='A4' class='text-18'>a</cell>" & _
        "<cell address='A5' class='bg-[#FFF2CC] bg-[#DDEBF7]'>a</cell>" & _
        "<cell address='A6' class='italic'>a</cell>" & _
        "<cell address='A7' class='underline'>a</cell>" & _
        "<cell address='A8' class='line-through'>a</cell>" & _
        "<cell address='A9' class='font-[メイリオ]'>a</cell>" & _
        "<cell address='A10' class='font-[Yu_Gothic_UI]'>a</cell>" & _
        "<table address='A11'><tr class='font-bold'><td class='font-normal'>a</td><td>a</td></tr></table>" & _
        "<table address='A12'><tr class='italic'><td class='not-italic'>a</td><td>a</td></tr></table>" & _
        "<table address='A13'><tr class='underline'><td class='no-underline'>a</td><td>a</td></tr></table>")
    With sheet
        CheckEqual "font-bold は太字", .Range("A1").Font.Bold, True
        CheckEqual "bg-[…] は背景色", .Range("A2").Interior.Color, RGB(&HFF, &HF2, &HCC)
        CheckEqual "text-[…] は文字の色", .Range("A3").Font.Color, RGB(&HC0, 0, 0)
        CheckEqual "text-18 は18ポイント", .Range("A4").Font.Size, 18
        CheckEqual "同じ種類のクラスは、後に書いたほう", .Range("A5").Interior.Color, RGB(&HDD, &HEB, &HF7)
        CheckEqual "italic は斜体", .Range("A6").Font.Italic, True
        CheckEqual "underline は一重の下線", .Range("A7").Font.Underline, xlUnderlineStyleSingle
        CheckEqual "line-through は取り消し線", .Range("A8").Font.Strikethrough, True
        CheckEqual "font-[…] はフォント", .Range("A9").Font.Name, "メイリオ"
        CheckEqual "フォント名のスペースは _ で書く", .Range("A10").Font.Name, "Yu Gothic UI"
        CheckEqual "font-normal は、行の太字を打ち消す", .Range("A11").Font.Bold, False
        CheckEqual "font-normal のない隣のセルは太字のまま", .Range("B11").Font.Bold, True
        CheckEqual "not-italic は、行の斜体を打ち消す", .Range("A12").Font.Italic, False
        CheckEqual "not-italic のない隣のセルは斜体のまま", .Range("B12").Font.Italic, True
        CheckEqual "no-underline は、行の下線を打ち消す", .Range("A13").Font.Underline, xlUnderlineStyleNone
        CheckEqual "no-underline のない隣のセルは下線のまま", .Range("B13").Font.Underline, xlUnderlineStyleSingle
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestClassAndVar()
    Dim sheet As Worksheet
    Dim green As Long
    Dim blue As Long
    Dim lightBlue As Long

    green = RGB(0, &H61, 0)
    blue = RGB(&H1F, &H4E, &H79)
    lightBlue = RGB(&HDD, &HEB, &HF7)

    m_group = "<class> と <var>"
    Set sheet = BuildSheet( _
        "<cell address='A1' class='ok'>a</cell>" & _
        "<cell address='A2' class='ok font-bold'>a</cell>" & _
        "<cell address='A3' class='bg-[--light]'>a</cell>" & _
        "<cell address='A4' class='text-[--brand]'>a</cell>" & _
        "<cell address='A5' class='text-[--big]'>a</cell>" & _
        "<cell address='A6' class='border-b border-thick border-[--brand]'>a</cell>" & _
        "<cell address='A8' class='head'>a</cell>", , _
        "<var name='--brand' value='#1F4E79'/><var name='--light' value='#DDEBF7'/><var name='--big' value='18'/>" & _
        "<class name='ok' value='bg-[#C6EFCE] text-[#006100]'/>" & _
        "<class name='head' value='font-bold bg-[--light] text-[--brand]'/>")
    With sheet
        CheckEqual "別名の背景色", .Range("A1").Interior.Color, RGB(&HC6, &HEF, &HCE)
        CheckEqual "別名の文字の色", .Range("A1").Font.Color, green
        CheckEqual "別名と、元からあるクラスを並べる", .Range("A2").Font.Bold, True
        CheckEqual "クラスを並べても、別名が効く", .Range("A2").Font.Color, green
        CheckEqual "背景色に変数を使う", .Range("A3").Interior.Color, lightBlue
        CheckEqual "文字の色に変数を使う", .Range("A4").Font.Color, blue
        CheckEqual "文字の大きさに変数を使う", .Range("A5").Font.Size, 18
        CheckLines "罫線の色に変数を使う", .Range("A6"), "", LineText(xlContinuous, xlThick, blue), "", ""
        CheckEqual "別名の中の太字", .Range("A8").Font.Bold, True
        CheckEqual "別名の中の背景色の変数", .Range("A8").Interior.Color, lightBlue
        CheckEqual "別名の中の文字の色の変数", .Range("A8").Font.Color, blue
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestSpanFont()
    Dim sheet As Worksheet
    Dim red As Long
    Dim blue As Long

    red = RGB(&HC0, 0, 0)
    blue = RGB(&H1F, &H4E, &H79)

    m_group = "span の書式"
    Set sheet = BuildSheet( _
        "<cell address='A1'>締切は<span class='text-[#C00000]'>12月25日</span>です</cell>" & _
        "<cell address='A2'><span class='font-bold text-14'>大</span>小</cell>" & _
        "<cell address='A3'><span class='italic'>斜体</span><span class='underline'>下線</span><span class='line-through'>取り消し</span></cell>" & _
        "<cell address='A4'><span class='text-[#C00000]'>Due</span> <span class='font-bold'>Dec 25</span></cell>" & _
        "<cell address='A5'>1行目<br/><span class='text-[--brand] font-bold'>2行目</span></cell>" & _
        "<cell address='A6' class='font-bold text-[#1F4E79]'>全体と<span class='font-normal text-[#C00000]'>一部</span></cell>" & _
        "<cell address='A7' type='text'><span class='text-[#C00000]'>00</span>123</cell>", , _
        "<var name='--brand' value='#1F4E79'/>")
    With sheet
        CheckEqual "一部の色", .Range("A1").Characters(4, 6).Font.Color, red
        CheckEqual "前の文字は変わらない", .Range("A1").Characters(1, 3).Font.Color, 0
        CheckEqual "後ろの文字は変わらない", .Range("A1").Characters(10, 2).Font.Color, 0
        CheckEqual "一部の太字", .Range("A2").Characters(1, 1).Font.Bold, True
        CheckEqual "一部の大きさ", .Range("A2").Characters(1, 1).Font.Size, 14
        CheckEqual "隣の文字は太字にならない", .Range("A2").Characters(2, 1).Font.Bold, False
        CheckEqual "続けて書いた1つ目は斜体", .Range("A3").Characters(1, 2).Font.Italic, True
        CheckEqual "2つ目は下線", .Range("A3").Characters(3, 2).Font.Underline, xlUnderlineStyleSingle
        CheckEqual "2つ目は斜体にならない", .Range("A3").Characters(3, 2).Font.Italic, False
        CheckEqual "3つ目は取り消し線", .Range("A3").Characters(5, 4).Font.Strikethrough, True
        CheckEqual "<span> の間の空白を残す", .Range("A4").Value, "Due Dec 25"
        CheckEqual "空白の前の色", .Range("A4").Characters(1, 3).Font.Color, red
        CheckEqual "空白の後ろの太字", .Range("A4").Characters(5, 6).Font.Bold, True
        CheckEqual "<br/> の後ろに、変数の色", .Range("A5").Characters(5, 3).Font.Color, blue
        CheckEqual "<br/> の前は太字にならない", .Range("A5").Characters(1, 3).Font.Bold, False
        CheckEqual "セルのクラスは、<span> の外に効く", .Range("A6").Characters(1, 3).Font.Color, blue
        CheckEqual "色は、セルより <span> を優先する", .Range("A6").Characters(4, 2).Font.Color, red
        CheckEqual "太字も、セルより <span> を優先する", .Range("A6").Characters(4, 2).Font.Bold, False
        CheckEqual "type=text の数字の一部の色", .Range("A7").Characters(1, 2).Font.Color, red
        CheckEqual "type=text の残りの数字は変わらない", .Range("A7").Characters(3, 3).Font.Color, 0
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

' 隣の線と混ざらないように、1つおきのセルか表に引く
Private Sub TestBorderClasses()
    Const ROWS_XML As String = "<tr><td/><td/><td/></tr><tr><td/><td/><td/></tr><tr><td/><td/><td/></tr></table>"
    Dim sheet As Worksheet
    Dim thin As String
    Dim medium As String
    Dim thick As String
    Dim doubleLine As String
    Dim colored As String

    thin = LineText(xlContinuous, xlThin, 0)
    medium = LineText(xlContinuous, xlMedium, 0)
    thick = LineText(xlContinuous, xlThick, 0)
    doubleLine = LineText(xlDouble, 0, 0)

    m_group = "罫線のクラス"
    Set sheet = BuildSheet( _
        "<cell address='B2' class='border-t'/><cell address='D2' class='border-b'/>" & _
        "<cell address='F2' class='border-l'/><cell address='H2' class='border-r'/>" & _
        "<cell address='B4' class='border-b border-dashed'/><cell address='D4' class='border-b border-dotted'/>" & _
        "<cell address='F4' class='border-b border-double'/>" & _
        "<table address='B6' class='border'>" & ROWS_XML & _
        "<table address='F6' class='border-outer'>" & ROWS_XML & _
        "<table address='B10' class='border-outer border-medium'>" & ROWS_XML & _
        "<table address='F10' class='border-outer border-thick'>" & ROWS_XML & _
        "<table address='B14' class='border border-[#C00000]'>" & ROWS_XML & _
        "<table address='F14' class='border border-outer border-thick'>" & ROWS_XML & _
        "<table address='B18' class='border-outer border-medium border-dashed border-[#2F5597]'>" & ROWS_XML & _
        "<table address='F18' class='border border-none border-b'>" & ROWS_XML & _
        "<table address='B22' class='border'><tr><td/><td/><td/></tr><tr><td/><td class='border-none'/><td/></tr><tr><td/><td/><td/></tr></table>" & _
        "<table address='F22' class='border border-outer border-medium'><tr class='border-b border-medium'><td/><td/><td/></tr>" & _
        "<tr><td/><td/><td/></tr><tr class='border-t border-double'><td/><td/><td/></tr></table>")
    With sheet
        CheckLines "border-t は上だけ", .Range("B2"), thin, "", "", ""
        CheckLines "border-b は下だけ", .Range("D2"), "", thin, "", ""
        CheckLines "border-l は左だけ", .Range("F2"), "", "", thin, ""
        CheckLines "border-r は右だけ", .Range("H2"), "", "", "", thin
        CheckLines "border-dashed は破線", .Range("B4"), "", LineText(xlDash, xlThin, 0), "", ""
        CheckLines "border-dotted は点線", .Range("D4"), "", LineText(xlDot, xlThin, 0), "", ""
        CheckLines "border-double は二重線", .Range("F4"), "", doubleLine, "", ""
        CheckLines "border は格子", .Range("B6:D8"), thin, thin, thin, thin, thin
        CheckLines "border-outer は外枠だけ", .Range("F6:H8"), thin, thin, thin, thin
        CheckLines "border-medium は中くらいの太さ", .Range("B10:D12"), medium, medium, medium, medium
        CheckLines "border-thick は太線", .Range("F10:H12"), thick, thick, thick, thick
        colored = LineText(xlContinuous, xlThin, RGB(&HC0, 0, 0))
        CheckLines "border-[…] は線の色", .Range("B14:D16"), colored, colored, colored, colored, colored
        CheckLines "格子を引いてから、外枠だけを太くする", .Range("F14:H16"), thick, thick, thick, thick, thin
        colored = LineText(xlDash, xlMedium, RGB(&H2F, &H55, &H97))
        CheckLines "太さ、種類、色をまとめて付ける", .Range("B18:D20"), colored, colored, colored, colored
        CheckLines "border-none で消してから、下にだけ引く", .Range("F18:H20"), "", thin, "", ""
        CheckLines "border-none は、そのセルの4辺を消す", .Range("C23"), "", "", "", ""
        CheckLines "border-none の隣のセルは、ほかの3辺が残る", .Range("C22"), thin, "", thin, thin
        CheckLines "見出しの行の下に線を引く", .Range("F22:H22"), medium, medium, medium, medium, thin
        CheckLines "合計の行の上に線を引く", .Range("F24:H24"), doubleLine, medium, medium, medium, thin
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestLinks()
    Dim sheet As Worksheet

    m_group = "リンク"
    Set sheet = BuildSheet( _
        "<cell address='A1' link='https://example.com/a'>開く</cell>" & _
        "<cell address='A2' link='mailto:info@example.com'>送る</cell>" & _
        "<cell address='A3' link=""#'b c'!D42"">移る</cell>" & _
        "<cell address='A4' class='text-[#C00000]' link='https://example.com/a'>赤</cell>" & _
        "<cell address='A5' link=''>なし</cell>")
    With sheet
        CheckEqual "URL を開く", .Range("A1").Hyperlinks(1).Address, "https://example.com/a"
        CheckEqual "表示する文字は、書いた文字", .Range("A1").Value, "開く"
        CheckEqual "下線が付く", .Range("A1").Font.Underline, xlUnderlineStyleSingle
        CheckEqual "メールの作成画面を開く", .Range("A2").Hyperlinks(1).Address, "mailto:info@example.com"
        CheckEqual "# の後ろは、ブックの中の場所", .Range("A3").Hyperlinks(1).SubAddress, "'b c'!D42"
        CheckEqual "リンクの色をクラスで変える", .Range("A4").Font.Color, RGB(&HC0, 0, 0)
        CheckEqual "色を変えても、下線は残る", .Range("A4").Font.Underline, xlUnderlineStyleSingle
        CheckEqual "link が空なら、リンクにしない", .Range("A5").Hyperlinks.Count, 0
        CheckEqual "link が空なら、ふつうの文字", .Range("A5").Font.Underline, xlUnderlineStyleNone
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestFreeze()
    m_group = "ウィンドウ枠の固定"
    CheckFreeze "上の行と、左の列を固定する", "C5", "4,2,True"
    CheckFreeze "A列の番地なら、行だけを固定する", "A5", "4,0,True"
    CheckFreeze "1行目の番地なら、列だけを固定する", "C1", "0,2,True"
End Sub

' 期待する値は "固定する行の数,固定する列の数,固定したか"
Private Sub CheckFreeze(testName As String, address As String, expected As String)
    Dim sheet As Worksheet

    Set sheet = BuildSheet("<cell address='A1'>a</cell>", "<freeze address='" & address & "'/>")
    With sheet.Parent.Windows(1)
        CheckEqual testName, .SplitRow & "," & .SplitColumn & "," & .FreezePanes, expected
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestTables()
    Dim sheet As Worksheet
    Dim blue As Long
    Dim yellow As Long

    blue = RGB(&HDD, &HEB, &HF7)
    yellow = RGB(&HFF, &HF2, &HCC)

    m_group = "表と結合"
    Set sheet = BuildSheet( _
        "<cell address='A1' colspan='2' rowspan='2'>結合</cell>" & _
        "<table address='A4'><tr><th rowspan='2'>品名</th><th colspan='2'>金額</th></tr><tr><th>税抜</th><th>税込</th></tr>" & _
        "<tr><td>部品A</td><td>1000</td><td>1100</td></tr><tr><td rowspan='2'>部品B</td><td>500</td><td>550</td></tr><tr><td>300</td><td>330</td></tr></table>" & _
        "<table address='A10' class='border'><tr class='font-bold bg-[#DDEBF7]'><td>品</td><td class='bg-[#FFF2CC]'>計</td></tr><tr><td>A</td><td>10</td></tr></table>" & _
        "<table address='A13'><tr class='bg-[#DDEBF7]'><td>A</td><td type='number' format='#,##0'>1000</td><td rule='status'>完了</td></tr>" & _
        "<tr class='bg-[#FFF2CC]'><td>B</td><td type='number' format='#,##0'>2000</td><td rule='status'>完了</td></tr>" & _
        "<tr class='bg-[#DDEBF7]'><td>C</td><td type='number' format='#,##0'>3000</td><td rule='status'>完了</td></tr></table>" & _
        "<cell address='A17' class='bg-[#FFF2CC] font-bold'>前</cell><cell address='A17' class='font-normal'>後</cell>" & _
        "<table address='A18'><tr class='text-[#C00000]'><td>赤</td><td link='https://example.com/a'>青</td></tr></table>", , _
        "<rule name='status' type='list'><option>未着手</option><option>完了</option></rule>")
    With sheet
        CheckEqual "colspan と rowspan で、右と下に結合する", .Range("A1").MergeArea.Address, "$A$1:$B$2"
        CheckEqual "表の見出しを縦に結合する", .Range("A4").MergeArea.Address, "$A$4:$A$5"
        CheckEqual "表の見出しを横に結合する", .Range("B4").MergeArea.Address, "$B$4:$C$4"
        CheckEqual "上から広がった分だけ、次の行のセルがずれる", .Range("B5").Value & " " & .Range("C5").Value, "税抜 税込"
        CheckEqual "列の途中を縦に結合する", .Range("A7").MergeArea.Address, "$A$7:$A$8"
        CheckEqual "途中の結合でも、次の行のセルがずれる", .Range("B8").Value & " " & .Range("C8").Value, "300 330"

        CheckEqual "表の border は、行にクラスがあっても残る", .Range("A10").Borders(xlEdgeLeft).LineStyle, xlContinuous
        CheckEqual "行のクラスは、行の全部のセルに付く", .Range("A10").Interior.Color, blue
        CheckEqual "行よりセルを優先する", .Range("B10").Interior.Color, yellow
        CheckEqual "ぶつからないクラスは、行のものも残る", .Range("B10").Font.Bold, True
        CheckEqual "行のクラスは、次の行に付かない", .Range("A11").Font.Bold, False

        CheckEqual "離れた行に、同じ背景色", .Range("A13").Interior.Color & " " & .Range("C15").Interior.Color, blue & " " & blue
        CheckEqual "間の行は、別の背景色", .Range("A14:C14").Interior.Color, yellow
        CheckEqual "同じ列に、同じ表示形式", .Range("B13:B15").NumberFormat, "#,##0"
        CheckEqual "同じ列に、同じ入力規則", .Range("C13:C15").Validation.Formula1, "未着手,完了"

        CheckEqual "同じセルに2回書くと、後の値", .Range("A17").Value, "後"
        CheckEqual "同じセルに2回書くと、後の太字", .Range("A17").Font.Bold, False
        CheckEqual "後に書いていない背景色は、前のまま", .Range("A17").Interior.Color, yellow

        CheckEqual "行の文字の色", .Range("A18").Font.Color, RGB(&HC0, 0, 0)
        CheckEqual "リンクのセルは、行の文字の色にならない", (.Range("B18").Font.Color = RGB(&HC0, 0, 0)), False
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestRuleCells()
    Const OPTIONS_XML As String = "<option>未着手</option><option>対応中</option><option>完了</option></rule>"
    Dim sheet As Worksheet

    m_group = "入力規則のセル"
    Set sheet = BuildSheet( _
        "<cell address='A1' rule='status'>未着手</cell><cell address='A2' rule='percent'>50</cell>" & _
        "<cell address='A3' rule='positive'>0</cell><cell address='A4' rule='due' type='date'>2026-04-01</cell>" & _
        "<table address='A5'><tr><td rule='status'>完了</td></tr></table>" & _
        "<cell address='A6' rule='warn'>50</cell><cell address='A7' rule='info'>50</cell><cell address='A8' rule='free'>未着手</cell>", , _
        "<rule name='status' type='list'>" & OPTIONS_XML & "<rule name='free' type='list' alert='none'>" & OPTIONS_XML & _
        "<rule name='percent' type='number' min='0' max='100'/><rule name='positive' type='number' min='0'/>" & _
        "<rule name='due' type='date' min='2026-01-01' max='2026-12-31'/>" & _
        "<rule name='warn' type='number' min='0' max='100' alert='warn'/><rule name='info' type='number' min='0' max='100' alert='info'/>")
    With sheet
        CheckEqual "list は、一覧から選ぶ", .Range("A1").Validation.Type, xlValidateList
        CheckEqual "list の中身", .Range("A1").Validation.Formula1, "未着手,対応中,完了"
        CheckEqual "list は、▼を出す", .Range("A1").Validation.InCellDropdown, True
        CheckEqual "合わない値は止める", .Range("A1").Validation.AlertStyle & " " & .Range("A1").Validation.ShowError, xlValidAlertStop & " True"
        CheckEqual "min と max の間の数値", DescribeRule(.Range("A2")), xlValidateDecimal & " " & xlBetween & " 0 100"
        CheckEqual "min だけなら、それ以上の数値", .Range("A3").Validation.Operator & " " & .Range("A3").Validation.Formula1, xlGreaterEqual & " 0"
        CheckEqual "min と max の間の日付", .Range("A4").Validation.Type & " " & .Range("A4").Validation.Operator, xlValidateDate & " " & xlBetween
        CheckEqual "表のセルに付ける", .Range("A5").Validation.Formula1, "未着手,対応中,完了"
        CheckEqual "alert=warn は注意", .Range("A6").Validation.AlertStyle, xlValidAlertWarning
        CheckEqual "alert=info は情報", .Range("A7").Validation.AlertStyle, xlValidAlertInformation
        CheckEqual "alert=none は、エラー メッセージを出さない", .Range("A8").Validation.ShowError, False
        CheckEqual "alert=none でも、一覧から選べる", .Range("A8").Validation.InCellDropdown, True
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Function DescribeRule(cell As Range) As String
    With cell.Validation
        DescribeRule = .Type & " " & .Operator & " " & .Formula1 & " " & .Formula2
    End With
End Function

' 設定の読み取りは「印刷の設定」で確かめる。ここでは、Excelのページ設定に入ったかを確かめる
Private Sub TestPageSetup()
    Dim sheet As Worksheet

    m_group = "ページ設定"
    Set sheet = BuildSheet("<cell address='A1'>a</cell>", _
        "<print area='A1:E20' orientation='landscape' paper='a4' fit-width='1' title-rows='1:4' title-columns='A:A' center='horizontal'" & _
        " margin-top='2.5' margin-bottom='2' margin-left='1' margin-right='1.5' margin-header='1' margin-footer='0.5'>" & _
        "<header><left>excellent &amp; テスト</left><center><sheetname/></center><right><printdate/>&#160;<printtime/></right></header>" & _
        "<footer><left><filename/></left><center><pagenumber/> / <pagecount/> ページ</center><right><filepath/></right></footer></print>")
    With sheet.PageSetup
        CheckEqual "印刷の向き", .Orientation, xlLandscape
        CheckEqual "用紙サイズ", .PaperSize, xlPaperA4
        CheckEqual "横1ページ、縦は自動", .Zoom & " " & .FitToPagesWide & " " & .FitToPagesTall, "False 1 False"
        CheckEqual "上と下の余白", ToCentimeters(.TopMargin) & " " & ToCentimeters(.BottomMargin), "2.5 2"
        CheckEqual "左と右の余白", ToCentimeters(.LeftMargin) & " " & ToCentimeters(.RightMargin), "1 1.5"
        CheckEqual "ヘッダーとフッターの位置", ToCentimeters(.HeaderMargin) & " " & ToCentimeters(.FooterMargin), "1 0.5"
        CheckEqual "ページ中央は、水平だけ", .CenterHorizontally & " " & .CenterVertically, "True False"
        CheckEqual "ヘッダーの左。& は && にする", .LeftHeader, "excellent && テスト"
        CheckEqual "ヘッダーの中央はシート名", .CenterHeader, "&A"
        CheckEqual "ヘッダーの右は日付と時刻", .RightHeader, "&D" & ChrW(160) & "&T"
        CheckEqual "フッターの左はファイル名", .LeftFooter, "&F"
        CheckEqual "フッターの中央はページ番号と総ページ数", .CenterFooter, "&P / &N ページ"
        CheckEqual "フッターの右はファイルの場所", .RightFooter, "&Z"
        CheckEqual "印刷範囲", .PrintArea, "$A$1:$E$20"
        CheckEqual "タイトル行", .PrintTitleRows, "$1:$4"
        CheckEqual "タイトル列", .PrintTitleColumns, "$A:$A"
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Function ToCentimeters(points As Double) As Double
    ToCentimeters = Round(points / Application.CentimetersToPoints(1), 1)
End Function

' address="A+1" で置いたセルに、書いた文字があるかで、置かれた場所を確かめる
Private Sub TestBelow()
    Dim sheet As Worksheet

    m_group = "下に置く"
    Set sheet = BuildSheet( _
        "<cell address='A1'>上</cell><cell address='A+1'>すぐ下</cell><cell address='A+2'>1行空ける</cell>" & _
        "<table address='A+1'><tr><td>表</td><td>2</td><td>3</td></tr><tr><td rowspan='2'>縦に結合</td><td>5</td></tr></table>" & _
        "<cell address='C+1'>表の下</cell><cell address='A+1' colspan='3'>結合</cell>" & _
        "<cell address='B10'>先に書いたセル</cell><table address='A+1'><tr><td>2列の表</td><td>2</td></tr></table>" & _
        "<cell address='E+1'>1行目</cell>")
    With sheet
        CheckEqual "すぐ下", .Range("A2").Value, "すぐ下"
        CheckEqual "1行空ける", .Range("A4").Value, "1行空ける"
        CheckEqual "表も同じように置ける", .Range("A5").Value, "表"
        CheckEqual "表は、セルが足りない所も含めた四角全体を数える", .Range("C8").Value, "表の下"
        CheckEqual "結合するときは、広げる列の全部を見る", .Range("A9").MergeArea.Address & " " & .Range("A9").Value, "$A$9:$C$9 結合"
        CheckEqual "表も、広がる列の全部を見る", .Range("A11").Value, "2列の表"
        CheckEqual "何も書いていない列では、1行目から数える", .Range("E1").Value, "1行目"
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

' 条件付き書式で付いた色は、DisplayFormat で読む。値を変えて、色が変わることも確かめる
Private Sub TestConditions()
    Dim sheet As Worksheet
    Dim green As Long
    Dim red As Long
    Dim yellow As Long

    green = RGB(&HC6, &HEF, &HCE)
    red = RGB(&HFF, &HC7, &HCE)
    yellow = RGB(&HFF, &HEB, &H9C)

    m_group = "条件付き書式のセル"
    Set sheet = BuildSheet( _
        "<cell address='A1' condition='result'>OK</cell><cell address='A2' condition='result'>NG（再試験）</cell><cell address='A3' condition='result'>ok</cell>" & _
        "<cell address='A4' condition='error'>通信エラーあり</cell><cell address='A5' condition='done'>確認済</cell><cell address='A6' condition='full'>100</cell>" & _
        "<cell address='A7' condition='rate'>0.95</cell><cell address='A8' condition='rate'>0.7</cell>" & _
        "<cell address='A9' condition='rate'>0.3</cell><cell address='A10' condition='rate'>0.9</cell>" & _
        "<table address='A12'><tr><td condition='result'>NG</td></tr></table><cell address='A13' condition='overlap'>OK</cell>" & _
        "<cell address='A14' condition='overdue' type='formula'>=TODAY()-1</cell><cell address='A15' condition='overdue' type='formula'>=TODAY()+1</cell>" & _
        "<cell address='A16' condition='title'>a</cell><cell address='A17' condition='not-done'>対応中</cell>", , _
        "<var name='--warn' value='#FFEB9C'/><class name='warn' value='bg-[--warn]'/>" & _
        "<condition name='result'><highlight match='OK' class='bg-[#C6EFCE] text-[#006100]'/><highlight match='NG*' class='bg-[#FFC7CE] text-[#9C0006]'/></condition>" & _
        "<condition name='error'><highlight match='*エラー*' class='warn'/></condition>" & _
        "<condition name='done'><highlight match='*済' class='text-[#7F7F7F] line-through'/></condition>" & _
        "<condition name='full'><highlight match='100' class='font-bold'/></condition>" & _
        "<condition name='rate'><highlight min='0.9' class='bg-[#C6EFCE]'/><highlight min='0.5' max='0.9' class='bg-[#FFEB9C]'/><highlight max='0.5' class='bg-[#FFC7CE]'/></condition>" & _
        "<condition name='overdue'><highlight formula-r1c1='=TODAY()&gt;RC' class='bg-[#FFC7CE]'/></condition>" & _
        "<condition name='title'><highlight formula-r1c1='=R1C1=""OK""' class='font-bold'/></condition>" & _
        "<condition name='not-done'><highlight formula-r1c1='=NOT(RC=""完了"")' class='bg-[#FFEB9C]'/></condition>" & _
        "<condition name='overlap'><highlight match='OK' class='font-bold text-[#006100]'/><highlight match='O*' class='bg-[#FFEB9C] text-[#9C0006]'/></condition>")
    With sheet
        CheckEqual "同じ condition のセルは、1つのルールにまとめる", .Range("A1").FormatConditions(1).AppliesTo.Address, "$A$1:$A$3,$A$12"
        CheckEqual "ルールの数は、<highlight> の数", .Range("A1").FormatConditions.Count, 2
        CheckEqual "match に等しい", .Range("A1").DisplayFormat.Interior.Color, green
        CheckEqual "文字の色も変わる", .Range("A1").DisplayFormat.Font.Color, RGB(0, &H61, 0)
        CheckEqual "NG* は、で始まる", .Range("A2").DisplayFormat.Interior.Color, red
        CheckEqual "大文字と小文字は区別しない", .Range("A3").DisplayFormat.Interior.Color, green
        CheckEqual "*エラー* は、含む。<class> と <var> も使える", .Range("A4").DisplayFormat.Interior.Color, yellow
        CheckEqual "*済 は、で終わる", .Range("A5").DisplayFormat.Font.Strikethrough, True
        CheckEqual "数の match は、数として比べる", .Range("A6").DisplayFormat.Font.Bold, True
        CheckEqual "min 以上", .Range("A7").DisplayFormat.Interior.Color, green
        CheckEqual "min と max の間", .Range("A8").DisplayFormat.Interior.Color, yellow
        CheckEqual "max 以下", .Range("A9").DisplayFormat.Interior.Color, red
        CheckEqual "境目の値は、上に書いた <highlight> を優先する", .Range("A10").DisplayFormat.Interior.Color, green
        CheckEqual "表のセルに付ける", .Range("A12").DisplayFormat.Interior.Color, red
        CheckEqual "2つ当てはまると、書式を重ねる", .Range("A13").DisplayFormat.Font.Bold & " " & .Range("A13").DisplayFormat.Interior.Color, "True " & yellow
        CheckEqual "ぶつかる所は、上を優先する", .Range("A13").DisplayFormat.Font.Color, RGB(0, &H61, 0)
        CheckEqual "RC は、色を付けるセル自身", .Range("A14").DisplayFormat.Interior.Color, red
        CheckEqual "同じ condition でも、それぞれ自分の値と比べる", .Range("A15").DisplayFormat.Interior.ColorIndex, xlColorIndexNone
        CheckEqual "R1C1 は、決まったセル", .Range("A16").DisplayFormat.Font.Bold, True
        CheckEqual "式の中に文字を書ける", .Range("A17").DisplayFormat.Interior.Color, yellow

        .Range("A1").Value = "NG"
        .Range("A6").Value = 99
        .Range("A17").Value = "完了"
        CheckEqual "値を変えると、色も変わる", .Range("A1").DisplayFormat.Interior.Color, red
        CheckEqual "決まったセルを変えると、当てはまらなくなる", .Range("A16").DisplayFormat.Font.Bold, False
        CheckEqual "数を変えると、当てはまらなくなる", .Range("A6").DisplayFormat.Font.Bold, False
        CheckEqual "式に当てはまらない値にすると、色が消える", .Range("A17").DisplayFormat.Interior.ColorIndex, xlColorIndexNone
        .Range("A1").ClearContents
        CheckEqual "空にすると、色が消える", .Range("A1").DisplayFormat.Interior.ColorIndex, xlColorIndexNone
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

' BuildSheet に渡すXMLで</sheet>を書いて、2枚目のシートを足す
Private Sub TestNames()
    Dim sheet As Worksheet

    m_group = "名前"
    Set sheet = BuildSheet( _
        "<cell address='A1' name='unit_price'>1200</cell><cell address='A2' type='formula'>=unit_price*2</cell>" & _
        "<cell address='A3' type='formula'>=later+1</cell><cell address='A4' name='later'>100</cell>" & _
        "<cell address='A5' rowspan='2' name='merged'>50</cell><cell address='A7' type='formula'>=merged*2</cell>" & _
        "<cell address='A8' type='formula'>='a'!unit_price</cell>" & _
        "</sheet><sheet name='b'><cell address='A1' name='unit_price'>7</cell>" & _
        "<cell address='A2' type='formula'>='a'!later</cell><cell address='A3' type='formula'>=unit_price</cell>")
    With sheet
        CheckEqual "セルに名前を付ける", .Names("unit_price").RefersToRange.Address, "$A$1"
        CheckEqual "名前で指す", .Range("A2").Value, 2400
        ' 名前の前に @ が付くかは、Excelが決める
        CheckEqual "数式は、名前のまま", Replace(.Range("A2").Formula, "@", ""), "=unit_price*2"
        CheckEqual "下にあるセルも、名前で指せる", .Range("A3").Value, 101
        CheckEqual "結合したセルの名前は、左上のセルに付ける", .Names("merged").RefersToRange.Address, "$A$5"
        CheckEqual "結合したセルを、名前で指す", .Range("A7").Value, 100
        CheckEqual "シート名を付けて指す", .Range("A8").Value, 1200
    End With
    With sheet.Parent.Worksheets("b")
        CheckEqual "前のシートの名前を指す", .Range("A2").Value, 100
        CheckEqual "同じ名前は、シートごとに付けられる", .Range("A3").Value, 7
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestPageBreaks()
    m_group = "改ページ"
    CheckPageBreaks "改ページの位置", ""
    CheckPageBreaks "fit-width があっても、改ページの位置は同じ", "<print fit-width='1'/>"
End Sub

' 1行目のセル、3行目のセル、6行目の<tr>、8行目からの<table>、12行目の<td>に、break-before-page を付ける
Private Sub CheckPageBreaks(testName As String, headXml As String)
    Dim sheet As Worksheet
    Dim rowIndex As Long
    Dim actual As String

    Set sheet = BuildSheet( _
        "<cell address='A1' class='break-before-page'>1</cell><cell address='A3' class='break-before-page'>3</cell>" & _
        "<table address='A5'><tr><td>5</td></tr><tr class='break-before-page'><td>6</td></tr></table>" & _
        "<table address='A8' class='break-before-page'><tr><td>8</td></tr><tr><td>9</td></tr></table>" & _
        "<table address='A11'><tr><td>11</td></tr><tr><td class='break-before-page'>12</td></tr></table>", headXml)
    For rowIndex = 1 To 13
        If sheet.Rows(rowIndex).PageBreak = xlPageBreakManual Then actual = actual & " " & rowIndex
    Next
    CheckEqual testName, actual, " 3 6 8 12"
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestTabColor()
    Dim sheet As Worksheet

    m_group = "シート見出しの色"
    Set sheet = BuildSheet( _
        "</sheet><sheet name='b' class='tab-[#C00000]'></sheet><sheet name='c' class='gray'>", , _
        "<var name='--muted' value='#A6A6A6'/><class name='gray' value='tab-[--muted]'/>")
    With sheet.Parent
        CheckEqual "tab-[…] で色を付ける", .Worksheets("b").Tab.Color, RGB(&HC0, 0, 0)
        CheckEqual "別名と変数で書く", .Worksheets("c").Tab.Color, RGB(&HA6, &HA6, &HA6)
        CheckEqual "書かないシートは、色を付けない", .Worksheets("a").Tab.ColorIndex, xlColorIndexNone
        .Close SaveChanges:=False
    End With
End Sub

Private Sub TestFilter()
    Dim sheet As Worksheet

    m_group = "フィルター"
    Set sheet = BuildSheet( _
        "<table address='A1'><tr><th colspan='2'>作業</th><th>時間</th></tr><tr filter='true'><th>作業名</th><th>担当</th><th>時間数</th></tr>" & _
        "<tr><td>設計</td><td>佐藤</td><td>8</td></tr><tr><td>実装</td><td>鈴木</td><td>5</td></tr>" & _
        "<tr><td>試験</td><td>佐藤</td><td>3</td></tr><tr><td>配布</td><td>高橋</td><td>4</td></tr></table>" & _
        "<cell address='C+2' type='formula'>=SUBTOTAL(109,C3:C6)</cell>")
    With sheet
        CheckEqual "filter を書いた行から、表の一番下の行まで", .AutoFilter.Range.Address, "$A$2:$C$6"
        CheckEqual "絞り込む前の合計", .Range("C8").Value, 20
        .AutoFilter.Range.AutoFilter Field:=2, Criteria1:="佐藤"
        CheckEqual "絞り込むと、合わない行が隠れる", .Rows(3).Hidden & " " & .Rows(4).Hidden & " " & .Rows(5).Hidden & " " & .Rows(6).Hidden, "False True False True"
        CheckEqual "1行空けて下に置いた合計は隠れない", .Rows(8).Hidden, False
        CheckEqual "絞り込んだ後の合計", .Range("C8").Value, 11
        .Parent.Close SaveChanges:=False
    End With

    ' 表のすぐ下に書いたものを絞り込みに入れるのは、Excelの動き
    Set sheet = BuildSheet("<table address='A1'><tr filter='true'><th>担当</th></tr><tr><td>佐藤</td></tr><tr><td>鈴木</td></tr></table><cell address='A+1'>すぐ下の行</cell>")
    sheet.AutoFilter.Range.AutoFilter Field:=1, Criteria1:="佐藤"
    CheckEqual "表のすぐ下に書いた行は、絞り込みに入る", sheet.Rows(2).Hidden & " " & sheet.Rows(3).Hidden & " " & sheet.Rows(4).Hidden, "False True True"
    sheet.Parent.Close SaveChanges:=False

    Set sheet = BuildSheet("<table address='A1'><tr filter='true'><th>作業名</th><th>担当</th><th>時間数</th></tr></table>")
    CheckEqual "見出しの行だけでも付けられる", sheet.AutoFilter.Range.Address, "$A$1:$C$1"
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestCellImages()
    Dim sheet As Worksheet
    Dim image As Shape
    Dim addresses As String

    m_group = "セルの中の画像"
    Set sheet = BuildSheet( _
        "<cell address='A1'><img src='images/photo.png' width='3' height='3'/></cell>" & _
        "<cell address='A2' class='h-100'><img src='images/photo.png' width='3' height='2'/></cell>" & _
        "<cell address='A3' rowspan='2'><img src='images/photo.png' width='3' height='3'/></cell>" & _
        "<cell address='A6'>AAA<img src='images/photo.png' width='2' height='2'/></cell>" & _
        "<cell address='A7'><img src='images/photo.png' width='2' height='2'/>AAA</cell>" & _
        "<cell address='A8'>AAA<img src='images/photo.png' width='2' height='2'/>BBB</cell>" & _
        "<table address='A10'><tr><td><img src='images/photo.png' width='3' height='1'/></td><td><img src='images/photo-b.png' width='3' height='2'/></td></tr></table>" & _
        "<cell address='B+2'><img src='images/photo.png' width='3' height='2'/></cell><cell address='B+1'>画像の下</cell>" & _
        "<img address='A+2' src='images/photo.png' width='2'/>")
    With sheet
        For Each image In .Shapes
            addresses = addresses & " " & image.TopLeftCell.Address(False, False)
        Next
        CheckEqual "画像は、書いたセルの左上に置く", addresses, " A1 A2 A3 A6 A7 A8 A10 B10 B12 A12"
        CheckEqual "画像に合わせて、行の高さが広がる", .Shapes(1).BottomRightCell.Row, 1
        CheckEqual "h- のほうが大きければ、そちらを使う", Round(.Rows(2).RowHeight), 100
        CheckEqual "rowspan のセルでは、行の高さは広がらない", .Rows(3).RowHeight, .StandardHeight
        CheckEqual "文字の後ろに画像", .Range("A6").Value, "AAA"
        CheckEqual "文字の前に画像", .Range("A7").Value, "AAA"
        CheckEqual "文字の間に画像", .Range("A8").Value, "AAABBB"
        CheckEqual "同じ行に2つあるときは、高いほうに合わせる", .Shapes(8).BottomRightCell.Row, 10
        CheckEqual "低いほうの画像は、伸びない", Round(.Shapes(7).Height / Application.CentimetersToPoints(1), 1), 1
        CheckEqual "セルの中の画像の下に、続けて置ける", .Range("B13").Value, "画像の下"
        CheckEqual "行を隠すと、画像も一緒に隠れる設定にする", .Shapes(8).Placement, xlMoveAndSize
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestDateCells()
    Dim sheet As Worksheet

    m_group = "日付の配列のセル"
    Set sheet = BuildSheet(YamlTemplate.RenderText( _
        "<table address='A1'>{{#each dates('2027-01-30', '2027-02-02') as day}}<tr><td type='date'>{{ day }}</td></tr>{{/each}}</table>", ""))
    With sheet
        CheckEqual "開始日から始まる", .Range("A1").Value, DateSerial(2027, 1, 30)
        CheckEqual "月をまたぐ", .Range("A3").Value, DateSerial(2027, 2, 1)
        CheckEqual "終了日も含む", .Range("A4").Value, DateSerial(2027, 2, 2)
        CheckEqual "終了日で終わる", IsEmpty(.Range("A5").Value), True
        .Parent.Close SaveChanges:=False
    End With

    Set sheet = BuildSheet(YamlTemplate.RenderText( _
        "{{const days = dates('2027-01-28', '2027-02-09')}}" & _
        "<table address='A4'><tr><th>作業</th><th>開始</th><th>終了</th>{{#each days as day}}<th type='date' condition='period'>{{ day }}</th>{{/each}}</tr>" & _
        "<tr><td>設計</td><td type='date'>2027-01-28</td><td type='date'>2027-02-03</td>{{#each days as day}}<td condition='period'/>{{/each}}</tr>" & _
        "<tr><td>実装</td><td type='date'>2027-02-04</td><td type='date'>2027-02-08</td>{{#each days as day}}<td condition='period'/>{{/each}}</tr></table>", ""), , _
        "<condition name='period'><highlight formula-r1c1='=WEEKDAY(R4C,2)&gt;5' class='bg-[#D9D9D9]'/>" & _
        "<highlight formula-r1c1='=AND(R4C&gt;=RC2,RC3&gt;=R4C)' class='bg-[#9BC2E6]'/></condition>")
    With sheet
        CheckEqual "日付を横に並べる", .Range("D4").Value & " " & .Range("P4").Value, DateSerial(2027, 1, 28) & " " & DateSerial(2027, 2, 9)
        CheckEqual "見出しの土日を灰色にする", DescribeColors(.Range("D4:P4")), "--灰灰-----灰灰--"
        CheckEqual "期間を青にする。土日は灰色のまま", DescribeColors(.Range("D5:P5")), "青青灰灰青青青--灰灰--"
        CheckEqual "次の行は、その行の期間だけ", DescribeColors(.Range("D6:P6")), "--灰灰---青青灰灰青-"
        .Range("C6").Value = DateSerial(2027, 2, 9)
        CheckEqual "ブックで日付を直すと、色も変わる", DescribeColors(.Range("D6:P6")), "--灰灰---青青灰灰青青"
        .Parent.Close SaveChanges:=False
    End With
End Sub

Private Function DescribeColors(target As Range) As String
    Dim cell As Range

    For Each cell In target.Cells
        Select Case cell.DisplayFormat.Interior.Color
            Case RGB(&HD9, &HD9, &HD9): DescribeColors = DescribeColors & "灰"
            Case RGB(&H9B, &HC2, &HE6): DescribeColors = DescribeColors & "青"
            Case Else: DescribeColors = DescribeColors & "-"
        End Select
    Next
End Function

' グラフのテストで使う表。A1:E4 は店ごと、A6:B9 は1列目が数値、G1:J4 は横の表
Private Function ChartTables() As String
    ChartTables = _
        "<table address='A1' name='stores'><tr><th>店</th><th>売上</th><th>経費</th><th>利益</th><th>利益率</th></tr>" & _
        "<tr><td>駅前</td><td format='#,##0'>4000</td><td>3000</td><td>1000</td><td format='0%'>0.25</td></tr>" & _
        "<tr><td>中央</td><td format='#,##0'>4200</td><td>3360</td><td>840</td><td format='0%'>0.2</td></tr>" & _
        "<tr><td>港</td><td format='#,##0'>4500</td><td>3150</td><td>1350</td><td format='0%'>0.3</td></tr></table>" & _
        "<table address='A6'><tr><th>年</th><th>件数</th></tr><tr><td>2024</td><td>12</td></tr><tr><td>2025</td><td>18</td></tr><tr><td>2026</td><td>25</td></tr></table>" & _
        "<table address='G1'><tr><th>項目</th><th>駅前</th><th>中央</th><th>港</th></tr><tr><th>売上</th><td>4000</td><td>4200</td><td>4500</td></tr>" & _
        "<tr><th>経費</th><td>3000</td><td>3360</td><td>3150</td></tr><tr><th>利益率</th><td>0.25</td><td>0.2</td><td>0.3</td></tr></table>"
End Function

' 店ごとの表のグラフのXML
Private Function StoreChart(contentXml As String, Optional attributesXml As String) As String
    StoreChart = "<chart address='L1' data='A1:E4' " & attributesXml & ">" & contentXml & "</chart>"
End Function

' 系列が使う範囲を、"見出し,項目の名前,値" の形で返す（例: B1,A2:A4,B2:B4）。シート a の名前は省く
Private Function DescribeSeries(target As Series) As String
    Dim formulaText As String

    formulaText = Replace(Replace(Replace(target.Formula, "=SERIES(", ""), "$", ""), "a!", "")
    DescribeSeries = Left(formulaText, InStrRev(formulaText, ",") - 1)
End Function

Private Sub TestCallouts()
    Dim sheet As Worksheet

    m_group = "吹き出し"
    CheckEqual "左のセルを指す", XmlToBook.MeasureTail(200, 100, 20, 80), -1.5
    CheckEqual "右のセルを指す", XmlToBook.MeasureTail(0, 100, 150, 80), 1
    CheckEqual "並んでいる向きには、まっすぐ伸ばす", XmlToBook.MeasureTail(0, 100, 0, 300), 0

    Set sheet = BuildSheet( _
        "<cell address='B2'>1</cell><cell address='B6' colspan='2'>1</cell>" & _
        "<callout to='B2' class='bg-[#FFF2CC] border-[#C00000] text-[#000000] text-left font-bold text-10'>a<br/>b</callout>" & _
        "<callout to='B2' address='E5' width='5' height='2'>a</callout>" & _
        "<callout to='B6'>a</callout>" & _
        "<callout to='B2' address='B+3'>a</callout>" & _
        "<callout to='E12' gap='2' height='1'>a</callout>" & _
        "<callout to='E12' gap='2' height='1' position='left' width='2'>a</callout>" & _
        "<callout to='E12' gap='2' height='1' position='top'>a</callout>" & _
        "<callout to='E12' gap='2' height='1' position='bottom'>a</callout>" & _
        "<callout to='E12' max-width='4'>あいうえおかきくけこさしすせそたちつてとなにぬねの</callout>" & _
        "<callout to='E12' width='2'>あいうえおかきくけこさしすせそたちつてとなにぬねの</callout>" & _
        "<callout to='E12'>あいうえおかきくけこさしすせそたちつてとなにぬねの</callout>" & _
        "<callout to='E12' max-width='4'>a</callout>")
    With sheet.Shapes(1)
        CheckEqual "吹き出しになる", .AutoShapeType, msoShapeRectangularCallout
        CheckEqual "address がなければ、指すセルの右に置く", Round(.Left, 1) & " " & Round(.Top, 1), Round(sheet.Range("C2").Left + 0.4 * 72 / 2.54, 1) & " " & Round(sheet.Range("B2").Top, 1)
        CheckEqual "しっぽの先が、指すセルの右の縁", Round(.Left + .Width * (0.5 + .Adjustments(1))), Round(sheet.Range("C2").Left)
        CheckEqual "文字と改行", Replace(Replace(Replace(.TextFrame2.TextRange.Text, vbCr, "|"), vbLf, "|"), vbVerticalTab, "|"), "a|b"
        CheckEqual "背景の色", .Fill.ForeColor.RGB, RGB(255, 242, 204)
        CheckEqual "線の色", .Line.ForeColor.RGB, RGB(192, 0, 0)
        CheckEqual "文字の色", .TextFrame.Characters.Font.Color, RGB(0, 0, 0)
        CheckEqual "太字と大きさ", .TextFrame.Characters.Font.Bold & " " & .TextFrame.Characters.Font.Size, "True 10"
        CheckEqual "文字を左に寄せる", .TextFrame2.TextRange.ParagraphFormat.Alignment, msoAlignLeft
    End With
    With sheet.Shapes(2)
        CheckEqual "address のセルの左上に置く", Round(.Left) & " " & Round(.Top), Round(sheet.Range("E5").Left) & " " & Round(sheet.Range("E5").Top)
        CheckEqual "幅と高さは cm", Round(.Width / 72 * 2.54, 1) & " " & Round(.Height / 72 * 2.54, 1), "5 2"
        CheckEqual "しっぽの先が、指すセルの右下の角", Round(.Left + .Width * (0.5 + .Adjustments(1))) & " " & Round(.Top + .Height * (0.5 + .Adjustments(2))), Round(sheet.Range("C3").Left) & " " & Round(sheet.Range("C3").Top)
    End With
    CheckEqual "結合したセルは、全体の右に置く", Round(sheet.Shapes(3).Left, 1), Round(sheet.Range("D6").Left + 0.4 * 72 / 2.54, 1)
    CheckEqual "address に A+2 の形も使える", Round(sheet.Shapes(4).Top), Round(sheet.Range("B9").Top)
    With sheet.Range("E12")
        CheckEqual "gap は、右のセルの縁からの cm", Round((sheet.Shapes(5).Left - .Left - .Width) / 72 * 2.54, 1), 2
        CheckEqual "position='left' は左に置く", Round((.Left - sheet.Shapes(6).Left - sheet.Shapes(6).Width) / 72 * 2.54, 1), 2
        CheckEqual "position='top' は上に置く", Round((.Top - sheet.Shapes(7).Top - sheet.Shapes(7).Height) / 72 * 2.54, 1), 2
        CheckEqual "position='bottom' は下に置く", Round((sheet.Shapes(8).Top - .Top - .Height) / 72 * 2.54, 1), 2
    End With
    CheckEqual "短い文字は、幅を文字に合わせる", sheet.Shapes(3).Width < 2 / 2.54 * 72, True
    CheckEqual "max-width がなければ、長い文字も折り返さない", (sheet.Shapes(11).Width > 4 / 2.54 * 72) & " " & (sheet.Shapes(11).Height * 1.3 < sheet.Shapes(9).Height), "True True"
    CheckEqual "max-width があっても、短い文字は、幅を文字に合わせる", Round(sheet.Shapes(12).Width - sheet.Shapes(3).Width), 0
    CheckEqual "max-width より長い文字は、その幅で折り返す", Round(sheet.Shapes(9).Width / 72 * 2.54, 1), 4
    CheckEqual "折り返した分だけ、高くなる（1行は " & Round(sheet.Shapes(3).Height) & "、折り返すと " & Round(sheet.Shapes(9).Height) & "）", sheet.Shapes(9).Height > sheet.Shapes(3).Height * 1.3, True
    CheckEqual "width を書けば、その幅で折り返す", Round(sheet.Shapes(10).Width / 72 * 2.54, 1) & " " & (sheet.Shapes(10).Height > sheet.Shapes(9).Height), "2 True"
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartData()
    Dim sheet As Worksheet

    m_group = "グラフの表"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<bar header='売上'/><bar header='経費'/>") & _
        "<chart address='L1' data='A6:B9'><bar header='件数'/></chart>" & _
        "<chart address='L1' data='stores'><pie header='売上'/></chart>" & _
        "<table address='A+2' name='late'><tr><th>店</th><th>人数</th></tr><tr><td>駅前</td><td>5</td></tr></table>" & _
        "<chart address='L1' data='late'><bar header='人数'/></chart>" & _
        "<chart address='L1' data='G1:J4' transposed='true'><bar header='売上'/><line header='利益率' axis='2'/></chart>")
    With sheet.ChartObjects(1).Chart
        CheckEqual "書いた列だけを使う", .SeriesCollection.Count, 2
        CheckEqual "見出しが系列の名前、1列目が項目の名前", DescribeSeries(.SeriesCollection("売上")), "B1,A2:A4,B2:B4"
        CheckEqual "2つ目の列", DescribeSeries(.SeriesCollection("経費")), "C1,A2:A4,C2:C4"
    End With
    With sheet.ChartObjects(2).Chart
        CheckEqual "1列目が数値でも、系列にしない", .SeriesCollection.Count, 1
        CheckEqual "1列目が数値でも、項目の名前になる", DescribeSeries(.SeriesCollection(1)), "B6,A7:A9,B7:B9"
    End With
    CheckEqual "表の名前で、表の全部を使う", DescribeSeries(sheet.ChartObjects(3).Chart.SeriesCollection(1)), "B1,A2:A4,B2:B4"
    CheckEqual "番地が分からない表も、名前で使う", DescribeSeries(sheet.ChartObjects(4).Chart.SeriesCollection(1)), "B11,A12,B12"
    With sheet.ChartObjects(5).Chart
        CheckEqual "transposed は、行を系列にする", DescribeSeries(.SeriesCollection("売上")), "G2,H1:J1,H2:J2"
        CheckEqual "transposed でも、線と2つ目の目盛りを使える", .SeriesCollection("利益率").ChartType & " " & .SeriesCollection("利益率").AxisGroup, xlLine & " " & xlSecondary
        CheckEqual "transposed でも、書いた行だけを使う", .SeriesCollection.Count, 2
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartOtherSheet()
    Dim sheet As Worksheet

    m_group = "別のシートの表のグラフ"
    Set sheet = BuildSheet( _
        "<table address='D1'><tr><th>月</th><th>数</th></tr><tr><td>a</td><td>1</td></tr></table>" & _
        "<chart address='L1' data='データ!sales'><bar header='売上'/></chart>" & _
        "<chart address='L1' data='データ!A1:B3'><bar header='売上'/></chart>" & _
        "<chart address='L1' data=""'データ 2'!visitors""><line header='人数'/></chart>" & _
        "</sheet><sheet name='データ'><table address='A1' name='sales'><tr><th>店</th><th>売上</th></tr>" & _
        "<tr><td>駅前</td><td>400</td></tr><tr><td>中央</td><td>420</td></tr><tr><td>港</td><td>450</td></tr></table>" & _
        "</sheet><sheet name='データ 2'><table address='A1' name='visitors'><tr><th>店</th><th>人数</th></tr><tr><td>駅前</td><td>120</td></tr></table>" & _
        "<chart address='L1' data='a!D1:E2'><bar header='数'/></chart><cell address='G1'><chart data='データ!sales'><bar header='売上'/></chart></cell>")
    With sheet
        CheckEqual "後ろのシートの表を、名前で使う", DescribeSeries(.ChartObjects(1).Chart.SeriesCollection(1)), "データ!B1,データ!A2:A4,データ!B2:B4"
        CheckEqual "範囲でも書ける", DescribeSeries(.ChartObjects(2).Chart.SeriesCollection(1)), "データ!B1,データ!A2:A3,データ!B2:B3"
        CheckEqual "空白のあるシートの名前は、' で囲む", DescribeSeries(.ChartObjects(3).Chart.SeriesCollection(1)), "'データ 2'!B1,'データ 2'!A2,'データ 2'!B2"
    End With
    ' セルの中のグラフを、先に置く
    With sheet.Parent.Worksheets("データ 2")
        CheckEqual "セルの中のグラフでも使える", DescribeSeries(.ChartObjects(1).Chart.SeriesCollection(1)), "データ!B1,データ!A2:A4,データ!B2:B4"
        CheckEqual "前のシートの表も使える", DescribeSeries(.ChartObjects(2).Chart.SeriesCollection(1)), "E1,D2,E2"
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartKinds()
    Dim sheet As Worksheet

    m_group = "グラフの種類"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<bar header='売上'/><bar header='経費'/>") & _
        StoreChart("<line header='売上'/>") & _
        StoreChart("<pie header='売上'/>") & _
        StoreChart("<bar header='売上'/>", "horizontal='true'") & _
        StoreChart("<bar header='売上'/><bar header='経費'/>", "stacked='true'") & _
        StoreChart("<bar header='売上'/><bar header='経費'/>", "stacked='true' horizontal='true'") & _
        StoreChart("<bar header='売上'/><bar header='経費'/><line header='利益率' axis='2'/>") & _
        StoreChart("<line header='利益率' axis='2'/><bar header='売上'/>") & _
        StoreChart("<line header='売上'/><line header='利益率' axis='2'/>") & _
        StoreChart("<legend hidden='false'/><bar header='売上'/><bar header='経費'/>", "horizontal='false' stacked='false' reversed='false' transposed='false'"))
    CheckEqual "bar は縦棒", sheet.ChartObjects(1).Chart.SeriesCollection(1).ChartType, xlColumnClustered
    CheckEqual "line は折れ線", sheet.ChartObjects(2).Chart.SeriesCollection(1).ChartType, xlLine
    CheckEqual "pie は円", sheet.ChartObjects(3).Chart.SeriesCollection(1).ChartType, xlPie
    CheckEqual "horizontal は横棒", sheet.ChartObjects(4).Chart.SeriesCollection(1).ChartType, xlBarClustered
    CheckEqual "stacked は積み上げ", sheet.ChartObjects(5).Chart.SeriesCollection("経費").ChartType, xlColumnStacked
    CheckEqual "積み上げた棒は、ずれずに重なる", sheet.ChartObjects(5).Chart.ChartGroups(1).Overlap, 100
    CheckEqual "横棒の積み上げ", sheet.ChartObjects(6).Chart.SeriesCollection("経費").ChartType, xlBarStacked
    CheckEqual "横棒の積み上げも、ずれずに重なる", sheet.ChartObjects(6).Chart.ChartGroups(1).Overlap, 100
    With sheet.ChartObjects(7).Chart
        CheckEqual "棒と折れ線を重ねる", .SeriesCollection("売上").ChartType & " " & .SeriesCollection("経費").ChartType & " " & .SeriesCollection("利益率").ChartType, xlColumnClustered & " " & xlColumnClustered & " " & xlLine
        CheckEqual "axis=2 の列だけが、2つ目の目盛り", .SeriesCollection("売上").AxisGroup & " " & .SeriesCollection("経費").AxisGroup & " " & .SeriesCollection("利益率").AxisGroup, "1 1 2"
    End With
    With sheet.ChartObjects(8).Chart
        CheckEqual "line を先に書いても重ねられる", .SeriesCollection("利益率").ChartType & " " & .SeriesCollection("売上").ChartType, xlLine & " " & xlColumnClustered
        CheckEqual "line を先に書いても、目盛りは同じ", .SeriesCollection("利益率").AxisGroup & " " & .SeriesCollection("売上").AxisGroup, "2 1"
    End With
    With sheet.ChartObjects(9).Chart
        CheckEqual "折れ線の片方だけを、2つ目の目盛りにする", .SeriesCollection("売上").AxisGroup & " " & .SeriesCollection("利益率").AxisGroup, "1 2"
    End With
    With sheet.ChartObjects(10).Chart
        CheckEqual "false は、書かないときと同じ（種類）", .SeriesCollection(1).ChartType, xlColumnClustered
        CheckEqual "false は、書かないときと同じ（表の向き）", DescribeSeries(.SeriesCollection("売上")), "B1,A2:A4,B2:B4"
        CheckEqual "false は、書かないときと同じ（並び）", .Axes(xlCategory).ReversePlotOrder, False
        CheckEqual "false は、書かないときと同じ（凡例）", .HasLegend, True
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartTitleAndLegend()
    Dim sheet As Worksheet

    m_group = "グラフの題名・凡例・大きさ"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<bar header='売上'/>") & _
        StoreChart("<title class='text-20 font-bold text-[#C00000]'>店の売上</title><legend position='right' class='text-14 font-bold'/><pie header='売上'/>", "width='14' height='10'") & _
        StoreChart("<title></title><legend position='left'/><bar header='売上'/>", "width='18'") & _
        StoreChart("<legend position='top'/><bar header='売上'/>") & _
        StoreChart("<legend hidden='true'/><bar header='売上'/>") & _
        StoreChart("<legend hidden='true'/><pie header='売上'/>") & _
        StoreChart("<pie header='売上'/>"))
    With sheet.ChartObjects(1).Chart
        CheckEqual "title がなければ、題名は出ない", .HasTitle, False
        CheckEqual "legend がなければ、凡例は下", .HasLegend & " " & .Legend.Position, "True " & xlLegendPositionBottom
    End With
    With sheet.ChartObjects(2).Chart
        CheckEqual "題名の文字", .ChartTitle.Text, "店の売上"
        CheckEqual "題名の大きさと太字", .ChartTitle.Font.Size & " " & .ChartTitle.Font.Bold, "20 True"
        CheckEqual "題名の色", .ChartTitle.Font.Color, RGB(&HC0, 0, 0)
        CheckEqual "凡例を右に出す", .Legend.Position, xlLegendPositionRight
        CheckEqual "凡例の大きさと太字", .Legend.Font.Size & " " & .Legend.Font.Bold, "14 True"
    End With
    CheckEqual "width と height は cm", ToCentimeters(sheet.ChartObjects(2).Width) & " " & ToCentimeters(sheet.ChartObjects(2).Height), "14 10"
    CheckEqual "width だけなら、高さは Excel の初めのまま", ToCentimeters(sheet.ChartObjects(3).Width) & " " & ToCentimeters(sheet.ChartObjects(3).Height), "18 " & ToCentimeters(sheet.ChartObjects(1).Height)
    CheckEqual "空の title では、題名は出ない", sheet.ChartObjects(3).Chart.HasTitle, False
    CheckEqual "凡例を左に出す", sheet.ChartObjects(3).Chart.Legend.Position, xlLegendPositionLeft
    CheckEqual "凡例を上に出す", sheet.ChartObjects(4).Chart.Legend.Position, xlLegendPositionTop
    CheckEqual "hidden で、凡例を消す", sheet.ChartObjects(5).Chart.HasLegend, False
    CheckEqual "hidden で、円の凡例も消す", sheet.ChartObjects(6).Chart.HasLegend, False
    CheckEqual "円でも、凡例は下", sheet.ChartObjects(7).Chart.Legend.Position, xlLegendPositionBottom
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartLabels()
    Dim sheet As Worksheet

    m_group = "グラフの数字"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<bar header='売上'><label/></bar><bar header='経費'/><line header='利益率' axis='2' class='border-[#C00000]'><label class='text-[#C00000]'/></line>") & _
        StoreChart("<pie header='売上'><label type='percent' position='outside' class='text-14 font-bold'/></pie>") & _
        StoreChart("<pie header='売上'><label/></pie>") & _
        StoreChart("<bar header='売上'><label position='inside'/></bar>") & _
        StoreChart("<bar header='売上'><label position='outside'/></bar><bar header='経費'><label/></bar>", "stacked='true'") & _
        StoreChart("<bar header='売上' class='text-[#C00000]'/>"))
    With sheet.ChartObjects(1).Chart
        CheckEqual "label で値を出す", .SeriesCollection("売上").HasDataLabels, True
        CheckEqual "値は、表と同じ表示形式", .SeriesCollection("売上").Points(1).DataLabel.Text, "4,000"
        CheckEqual "label を書かない列には、出ない", .SeriesCollection("経費").HasDataLabels, False
        CheckEqual "折れ線の値も、表と同じ表示形式", .SeriesCollection("利益率").Points(1).DataLabel.Text, "25%"
        CheckEqual "数字の色", .SeriesCollection("利益率").DataLabels.Font.Color, RGB(&HC0, 0, 0)
        CheckEqual "ほかの列の数字の色は、変わらない", (.SeriesCollection("売上").DataLabels.Font.Color = RGB(&HC0, 0, 0)), False
    End With
    With sheet.ChartObjects(2).Chart.SeriesCollection(1).DataLabels
        CheckEqual "percent は、割合だけを出す", .ShowPercentage & " " & .ShowValue, "True False"
        CheckEqual "円の外に出す", .Position, xlLabelPositionOutsideEnd
        CheckEqual "数字の大きさと太字", .Font.Size & " " & .Font.Bold, "14 True"
    End With
    With sheet.ChartObjects(3).Chart.SeriesCollection(1).DataLabels
        CheckEqual "円でも、type がなければ値を出す", .ShowPercentage & " " & .ShowValue, "False True"
    End With
    CheckEqual "棒の中に出す", sheet.ChartObjects(4).Chart.SeriesCollection(1).DataLabels.Position, xlLabelPositionInsideEnd
    With sheet.ChartObjects(5).Chart
        CheckEqual "積み上げにも値を出す", .SeriesCollection("売上").HasDataLabels & " " & .SeriesCollection("経費").HasDataLabels, "True True"
        CheckEqual "置けない場所の position は、無視する", (.SeriesCollection("売上").DataLabels.Position = xlLabelPositionOutsideEnd), False
    End With
    CheckEqual "bar に文字のクラスを書いても、数字は出ない", sheet.ChartObjects(6).Chart.SeriesCollection(1).HasDataLabels, False
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartColors()
    Dim sheet As Worksheet
    Dim navy As Long
    Dim red As Long

    navy = RGB(&H1F, &H4E, &H79)
    red = RGB(&HC0, 0, 0)

    m_group = "グラフの色"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<bar header='売上' class='bg-[--main]'/><bar header='経費' class='bg-[#DDEBF7] border-[#1F4E79]'/><line header='利益率' axis='2' class='border-[#C00000]'/>") & _
        StoreChart("<line header='売上' class='bg-[#C00000]'/><line header='経費' class='border-[#C00000]'/>"), , "<var name='--main' value='#1F4E79'/>")
    With sheet.ChartObjects(1).Chart
        CheckEqual "棒の色を、変数で書く", .SeriesCollection("売上").Format.Fill.ForeColor.RGB, navy
        CheckEqual "棒の色を、直接書く", .SeriesCollection("経費").Format.Fill.ForeColor.RGB, RGB(&HDD, &HEB, &HF7)
        CheckEqual "棒の枠の色", .SeriesCollection("経費").Format.Line.ForeColor.RGB, navy
        CheckEqual "折れ線の色", .SeriesCollection("利益率").Format.Line.ForeColor.RGB, red
    End With
    With sheet.ChartObjects(2).Chart
        CheckEqual "折れ線には、bg- が効かない", (.SeriesCollection("売上").Format.Line.ForeColor.RGB = red), False
        CheckEqual "もう1本の折れ線だけに、色が付く", .SeriesCollection("経費").Format.Line.ForeColor.RGB, red
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartAxes()
    Dim sheet As Worksheet
    Dim red As Long

    red = RGB(&HC0, 0, 0)

    m_group = "グラフの軸"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<axis>万円</axis><axis type='category' class='font-bold'>店</axis><axis class='text-[#C00000] font-bold'>利益率</axis><bar header='売上'/><line header='利益率' axis='2'/>") & _
        StoreChart("<axis class='text-14'/><axis>利益率</axis><bar header='売上'/>") & _
        StoreChart("<axis/><axis class='text-[#C00000]'>利益率</axis><bar header='売上'/><line header='利益率' axis='2'/>") & _
        StoreChart("<axis>万円</axis><axis type='category' class='text-20'>店</axis><pie header='売上'/>") & _
        StoreChart("<axis>万円</axis><axis type='category' class='font-bold'>店</axis><bar header='売上'/>", "horizontal='true'") & _
        StoreChart("<axis type='category' class='text-8 text-[#C00000]'/><bar header='売上'/>"))
    With sheet.ChartObjects(1).Chart
        CheckEqual "1つ目の axis は、1つ目の目盛りの単位", .Axes(xlValue, xlPrimary).AxisTitle.Text, "万円"
        CheckEqual "項目の軸を間に書いても、2つ目の目盛りの単位は変わらない", .Axes(xlValue, xlSecondary).AxisTitle.Text, "利益率"
        CheckEqual "目盛りの数字の見た目", .Axes(xlValue, xlSecondary).TickLabels.Font.Color & " " & .Axes(xlValue, xlSecondary).TickLabels.Font.Bold, red & " True"
        CheckEqual "単位の見た目も同じ", .Axes(xlValue, xlSecondary).AxisTitle.Font.Color & " " & .Axes(xlValue, xlSecondary).AxisTitle.Font.Bold, red & " True"
        CheckEqual "もう片方の目盛りは、変わらない", .Axes(xlValue, xlPrimary).TickLabels.Font.Bold, False
        CheckEqual "項目の軸の題名", .Axes(xlCategory).AxisTitle.Text, "店"
        CheckEqual "項目の名前の見た目", .Axes(xlCategory).TickLabels.Font.Bold, True
    End With
    With sheet.ChartObjects(2).Chart
        CheckEqual "単位を書かずに、class だけを書く", .Axes(xlValue).TickLabels.Font.Size & " " & .Axes(xlValue).HasTitle, "14 False"
        CheckEqual "項目の名前の大きさは、変わらない", (.Axes(xlCategory).TickLabels.Font.Size = 14), False
        CheckEqual "2つ目の目盛りを使う列がなければ、無視する", .HasAxis(xlValue, xlSecondary), False
    End With
    With sheet.ChartObjects(3).Chart
        CheckEqual "空の axis には、単位が出ない", .Axes(xlValue, xlPrimary).HasTitle, False
        CheckEqual "空の axis の後ろが、2つ目の目盛り", .Axes(xlValue, xlSecondary).AxisTitle.Text, "利益率"
    End With
    CheckEqual "円グラフでは、axis を無視する", sheet.ChartObjects(4).Chart.HasAxis(xlValue) & " " & sheet.ChartObjects(4).Chart.HasAxis(xlCategory), "False False"
    With sheet.ChartObjects(5).Chart
        CheckEqual "横棒でも、単位は数字の目盛りに付く", .Axes(xlValue).AxisTitle.Text, "万円"
        CheckEqual "横棒でも、項目の軸は名前の側", .Axes(xlCategory).AxisTitle.Text, "店"
        CheckEqual "横棒でも、項目の名前だけの見た目を変える", .Axes(xlCategory).TickLabels.Font.Bold & " " & .Axes(xlValue).TickLabels.Font.Bold, "True False"
    End With
    With sheet.ChartObjects(6).Chart
        CheckEqual "項目の名前だけを小さくする", .Axes(xlCategory).TickLabels.Font.Size & " " & .Axes(xlCategory).TickLabels.Font.Color, "8 " & red
        CheckEqual "題名を書かなければ、項目の軸の題名は出ない", .Axes(xlCategory).HasTitle, False
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

' 数字の目盛りの場所は、項目の軸の Crosses（どこで交わるか）で決まる
Private Sub TestChartAxisPosition()
    Dim sheet As Worksheet

    m_group = "グラフの軸の場所と範囲"
    Set sheet = BuildSheet(ChartTables() & _
        StoreChart("<bar header='売上'/>") & _
        StoreChart("<axis position='right'>万円</axis><line header='売上'/>") & _
        StoreChart("<axis position='top'>万円</axis><bar header='売上'/>", "horizontal='true'") & _
        StoreChart("<axis position='right'>万円</axis><bar header='売上'/><line header='利益率' axis='2'/>") & _
        StoreChart("<bar header='売上'/>", "horizontal='true' reversed='true'") & _
        StoreChart("<axis position='top'>万円</axis><bar header='売上'/>", "horizontal='true' reversed='true'") & _
        StoreChart("<bar header='売上'/><line header='利益率' axis='2'/>", "reversed='true'") & _
        StoreChart("<pie header='売上'/>", "reversed='true'") & _
        StoreChart("<axis min='0' max='6000'/><bar header='売上'/>") & _
        StoreChart("<axis max='1'/><bar header='利益率'/>") & _
        StoreChart("<axis min='0'/><line header='売上'/>") & _
        StoreChart("<axis/><axis min='0' max='1'/><bar header='売上'/><line header='利益率' axis='2'/>") & _
        StoreChart("<axis min='0' max='3000'/><bar header='売上'/>", "horizontal='true'"))
    With sheet.ChartObjects(1).Chart
        CheckEqual "書かなければ、目盛りは初めの側", .Axes(xlCategory).Crosses, xlAxisCrossesAutomatic
        CheckEqual "書かなければ、範囲は Excel が決める", .Axes(xlValue).MinimumScaleIsAuto & " " & .Axes(xlValue).MaximumScaleIsAuto, "True True"
    End With
    CheckEqual "目盛りを右に出す", sheet.ChartObjects(2).Chart.Axes(xlCategory).Crosses, xlMaximum
    CheckEqual "横棒の目盛りを上に出す", sheet.ChartObjects(3).Chart.Axes(xlCategory).Crosses, xlMaximum
    CheckEqual "目盛りが2つなら、position を無視する", sheet.ChartObjects(4).Chart.Axes(xlCategory).Crosses, xlAxisCrossesAutomatic
    With sheet.ChartObjects(5).Chart.Axes(xlCategory)
        CheckEqual "reversed は、並びを逆にする", .ReversePlotOrder, True
        CheckEqual "reversed でも、目盛りは元の側", .Crosses, xlMaximum
    End With
    With sheet.ChartObjects(6).Chart.Axes(xlCategory)
        CheckEqual "reversed と position を一緒に書く", .ReversePlotOrder & " " & .Crosses, "True " & xlAxisCrossesAutomatic
    End With
    With sheet.ChartObjects(7).Chart
        CheckEqual "目盛りが2つなら、両方の並びを逆にする", .Axes(xlCategory, xlPrimary).ReversePlotOrder & " " & .Axes(xlCategory, xlSecondary).ReversePlotOrder, "True True"
        CheckEqual "項目の名前は、片方だけに出す", .Axes(xlCategory, xlSecondary).TickLabelPosition, xlTickLabelPositionNone
    End With
    CheckEqual "円グラフでは、reversed を無視する", sheet.ChartObjects(8).Chart.SeriesCollection(1).ChartType, xlPie
    With sheet.ChartObjects(9).Chart.Axes(xlValue)
        CheckEqual "min と max", .MinimumScale & " " & .MaximumScale, "0 6000"
    End With
    With sheet.ChartObjects(10).Chart.Axes(xlValue)
        CheckEqual "max だけなら、min は Excel が決める", .MaximumScale & " " & .MinimumScaleIsAuto, "1 True"
    End With
    With sheet.ChartObjects(11).Chart.Axes(xlValue)
        CheckEqual "min だけなら、max は Excel が決める", .MinimumScale & " " & .MaximumScaleIsAuto, "0 True"
    End With
    With sheet.ChartObjects(12).Chart
        CheckEqual "2つ目の目盛りだけに書く", .Axes(xlValue, xlSecondary).MinimumScale & " " & .Axes(xlValue, xlSecondary).MaximumScale, "0 1"
        CheckEqual "1つ目の目盛りは、Excel が決める", .Axes(xlValue, xlPrimary).MaximumScaleIsAuto, True
    End With
    CheckEqual "横棒でも書ける。棒より小さい max も使う", sheet.ChartObjects(13).Chart.Axes(xlValue).MaximumScale, 3000
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartInCell()
    Dim sheet As Worksheet

    m_group = "セルの中のグラフ"
    Set sheet = BuildSheet( _
        "<table address='E10'><tr><th>店</th><th>売上</th></tr><tr><td>駅前</td><td>400</td></tr></table>" & _
        "<cell address='A1'><chart data='E10:F11'><title>店の売上</title><bar header='売上'/></chart></cell><cell address='A+1'>すぐ下</cell>" & _
        "<table address='A4'><tr><td><img src='images/photo.png' width='3' height='1'/></td><td><chart data='E10:F11'><bar header='売上'/></chart></td><td><chart data='E10:F11'><pie header='売上'/></chart></td></tr></table>" & _
        "<img address='A5' src='images/photo.png' width='2'/>")
    With sheet
        CheckEqual "書いたセルに置く", .Shapes(1).TopLeftCell.Address, "$A$1"
        ' 画面の拡大率で、高さが少し丸められるので、1ポイントまでの差は許す
        CheckEqual "行の高さが広がり、グラフが下の行にはみ出さない", (.Shapes(1).Top + .Shapes(1).Height < .Rows(2).Top + 1), True
        CheckEqual "グラフの中の文字は、セルに入らない", .Range("A1").Value & "", ""
        CheckEqual "グラフのすぐ下に置ける", .Range("A2").Value, "すぐ下"
        CheckEqual "表のセルに、グラフを並べる", .Shapes(3).TopLeftCell.Address & " " & .Shapes(4).TopLeftCell.Address, "$B$4 $C$4"
        CheckEqual "同じ行の画像は、伸びない", ToCentimeters(.Shapes(2).Height), 1
        CheckEqual "行が広がっても、下の画像はずれない", .Shapes(5).TopLeftCell.Address, "$A$5"
    End With
    sheet.Parent.Close SaveChanges:=False
End Sub

Private Sub TestChartSheets()
    Dim book As Workbook
    Dim sheet As Object
    Dim names As String
    Dim chartCount As Long

    m_group = "グラフシート"
    Set book = BuildTestBook("<book><sheet name='売上' type='chart' class='tab-[#C00000]'><chart data='データ!sales'><title class='text-20'>店の売上</title>" & _
        "<bar header='売上'/><line header='利益率' axis='2'/></chart></sheet>" & _
        "<sheet name='データ'><table address='A1' name='sales'><tr><th>店</th><th>売上</th><th>利益率</th></tr>" & _
        "<tr><td>駅前</td><td>400</td><td>0.25</td></tr><tr><td>中央</td><td>420</td><td>0.2</td></tr></table></sheet>" & _
        "<sheet name='店 比較' type='chart'><chart data='データ!sales' horizontal='true'><legend hidden='true'/><bar header='売上'/></chart></sheet></book>")
    For Each sheet In book.Sheets
        names = names & "/" & sheet.Name
    Next
    CheckEqual "書いた順に並び、余計なシートが残らない", names, "/売上/データ/店 比較"
    CheckEqual "グラフシートを2枚作る", book.Charts.Count, 2
    CheckEqual "1枚目に書くと、開いたときに出る", book.ActiveSheet.Name, "売上"
    chartCount = book.Worksheets("データ").ChartObjects.Count
    CheckEqual "ほかのシートに、グラフが残らない", chartCount, 0
    With book.Charts("売上")
        CheckEqual "シート見出しの色", .Tab.Color, RGB(&HC0, 0, 0)
        CheckEqual "後ろのシートの表を使う", DescribeSeries(.SeriesCollection("売上")), "データ!B1,データ!A2:A3,データ!B2:B3"
        CheckEqual "棒と折れ線を重ねる", .SeriesCollection("利益率").ChartType & " " & .SeriesCollection("利益率").AxisGroup, xlLine & " " & xlSecondary
        CheckEqual "題名", .ChartTitle.Text & " " & .ChartTitle.Font.Size, "店の売上 20"
        book.Worksheets("データ").Range("B2").Value = 800
        CheckEqual "表を直すと、グラフも変わる", WorksheetFunction.Index(.SeriesCollection("売上").Values, 1), 800
    End With
    With book.Charts("店 比較")
        CheckEqual "横棒のグラフシート", .SeriesCollection(1).ChartType, xlBarClustered
        CheckEqual "凡例を消す", .HasLegend, False
    End With
    book.Close SaveChanges:=False
End Sub

' <sheet>に書くXMLからブックを作り、その1枚目のシートを返す。ログに問題が出ないことも確かめる
' headXmlは<sheet>の<head>、bookHeadXmlは<book>の<head>に書くXML。使い終わったら、呼んだ側でブックを閉じる
Private Function BuildSheet(sheetXml As String, Optional headXml As String, Optional bookHeadXml As String) As Worksheet
    Set BuildSheet = BuildTestBook("<book><head>" & bookHeadXml & "</head><sheet name='a'><head>" & headXml & "</head>" & sheetXml & "</sheet></book>").Worksheets(1)
End Function

Private Function BuildTestBook(bookXml As String) As Workbook
    Dim problemCount As Long

    problemCount = Common.ProblemCount()
    Set BuildTestBook = XmlToBook.BuildBook(bookXml, Environ("TEMP") & "\excellent単体テスト.xlsx", ThisWorkbook.Path & "\test\book\", True)
    CheckEqual "ログに問題が出ない", Common.ProblemCount() - problemCount, 0
    If BuildTestBook Is Nothing Then Err.Raise vbObjectError + 1, , m_group & " のブックを作れません。"
End Function

' 範囲の上、下、左、右と、内側（縦と横）の線を比べる。線は LineText の形で、線がなければ空にする
Private Sub CheckLines(testName As String, target As Range, topLine As String, bottomLine As String, leftLine As String, rightLine As String, Optional innerLine As String)
    Dim actual As String
    Dim expected As String

    actual = "上 " & ReadLine(target, xlEdgeTop) & "、下 " & ReadLine(target, xlEdgeBottom) & "、左 " & ReadLine(target, xlEdgeLeft) & "、右 " & ReadLine(target, xlEdgeRight)
    expected = "上 " & topLine & "、下 " & bottomLine & "、左 " & leftLine & "、右 " & rightLine
    If target.Columns.Count > 1 Then
        actual = actual & "、縦 " & ReadLine(target, xlInsideVertical)
        expected = expected & "、縦 " & innerLine
    End If
    If target.Rows.Count > 1 Then
        actual = actual & "、横 " & ReadLine(target, xlInsideHorizontal)
        expected = expected & "、横 " & innerLine
    End If
    CheckEqual testName, actual, expected
End Sub

Private Function ReadLine(target As Range, side As Long) As String
    With target.Borders(side)
        If IsNull(.LineStyle) Or IsNull(.Weight) Or IsNull(.Color) Then
            ReadLine = "混在"
        ElseIf .LineStyle <> xlLineStyleNone Then
            ReadLine = LineText(.LineStyle, .Weight, .Color)
        End If
    End With
End Function

' 線を「種類,太さ,色」にする。二重線は太さを選べないので、太さを入れない
Private Function LineText(ByVal lineStyle As Long, ByVal weight As Long, ByVal color As Long) As String
    If lineStyle = xlDouble Then LineText = lineStyle & "," & color Else LineText = lineStyle & "," & weight & "," & color
End Function

' B列からの表に1つずつ、L列からの表にまとめて同じ罫線を引き、比べる。5行目は空けて、離れた範囲も作る
' まとめるのは列ごと。allColumnsがTrueのときは、隣り合う2列も一度に引く
Private Sub CheckSameBorders(sheet As Worksheet, lineText As String, side As Long, columnCount As Long, Optional allColumns As Boolean)
    Dim blocks As Collection
    Dim allBlocks As Collection
    Dim rowIndex As Variant
    Dim columnIndex As Variant

    sheet.Cells.Clear
    ' 前の線が残らないかも確かめるため、先に全部のセルに太い線を引いておく
    sheet.Range("A1:R8").Borders.LineStyle = xlContinuous
    sheet.Range("A1:R8").Borders.Weight = xlThick

    Set allBlocks = New Collection
    For Each columnIndex In Array(2, 2 + columnCount)
        For Each rowIndex In Array(2, 3, 4, 6)
            Set blocks = New Collection
            blocks.Add Array(sheet.Cells(rowIndex, columnIndex).Resize(1, columnCount), Nothing, rowIndex, columnIndex, 1, columnCount)
            XmlToBook.ApplyStyleGroup "border." & side, lineText, blocks
            allBlocks.Add Array(sheet.Cells(rowIndex, columnIndex + 10).Resize(1, columnCount), Nothing, rowIndex, columnIndex + 10, 1, columnCount)
        Next
        If Not allColumns Then
            XmlToBook.ApplyStyleGroup "border." & side, lineText, allBlocks
            Set allBlocks = New Collection
        End If
    Next
    If allColumns Then XmlToBook.ApplyStyleGroup "border." & side, lineText, allBlocks
    CheckEqual "位置 " & side & "、線 " & lineText & "、" & columnCount & "列" & IIf(allColumns, "、隣の列も一度に", ""), DescribeBorders(sheet.Range("L2:Q6")), DescribeBorders(sheet.Range("B2:G6"))
End Sub

' B2に太い線、隣のセルに細い線を順に引いたときと、隣のセルの細い線だけを引いたときを比べる
Private Sub CheckSharedBorder(sheet As Worksheet, testName As String, rowOffset As Long, columnOffset As Long, firstSide As Long, secondSide As Long)
    sheet.Cells.Clear
    sheet.Range("B2").Borders(firstSide).LineStyle = xlContinuous
    sheet.Range("B2").Borders(firstSide).Weight = xlThick
    sheet.Range("B2").Borders(firstSide).Color = 255
    DrawThinBorder sheet.Range("B2").Offset(rowOffset, columnOffset).Borders(secondSide)
    DrawThinBorder sheet.Range("L2").Offset(rowOffset, columnOffset).Borders(secondSide)
    CheckEqual testName, DescribeBorders(sheet.Range("B2:C3")), DescribeBorders(sheet.Range("L2:M3"))
End Sub

Private Sub DrawThinBorder(target As Border)
    target.LineStyle = xlContinuous
    target.Weight = xlThin
    target.ColorIndex = xlColorIndexAutomatic
End Sub

' 各セルの4辺の、線の種類、太さ、色を並べて返す
Private Function DescribeBorders(target As Range) As String
    Dim cell As Range
    Dim side As Variant

    For Each cell In target.Cells
        For Each side In Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight)
            With cell.Borders(side)
                DescribeBorders = DescribeBorders & .LineStyle & "," & .Weight & "," & .Color & " "
            End With
        Next
        DescribeBorders = DescribeBorders & "/ "
    Next
End Function

' XMLとして読めるか
Private Function CanParse(xmlText As String) As Boolean
    CanParse = (Common.ParseXml(xmlText).parseError.errorCode = 0)
End Function

' "行,列,行数,列数" をスペースで区切ったブロックの番地を、XmlToBook.JoinAddresses でつなぐ。分かれたときは | でつなぐ
Private Function JoinBlockText(blockText As String) As String
    Dim blocks As New Collection
    Dim item As Variant
    Dim parts As Variant
    Dim areaText As Variant
    Dim result As String

    For Each item In Split(blockText, " ")
        parts = Split(item, ",")
        blocks.Add Array(Nothing, Nothing, CLng(parts(0)), CLng(parts(1)), CLng(parts(2)), CLng(parts(3)))
    Next
    For Each areaText In XmlToBook.JoinAddresses(ThisWorkbook.Worksheets(1), blocks)
        result = result & "|" & areaText
    Next
    JoinBlockText = Mid(result, 2)
End Function

' <rule>のXMLを読み、XmlToBook.ReadRule の結果を返す
Private Function ReadRuleText(xmlText As String) As Variant
    Dim node As Object

    Set node = Common.ParseXml(xmlText).documentElement
    ReadRuleText = XmlToBook.ReadRule(node)
End Function

' <highlight>のXMLを読み、XmlToBook.ReadHighlight の結果を | でつないで返す
Private Function JoinHighlightText(xmlText As String) As String
    Dim settings As Variant
    Dim index As Long
    Dim result As String

    settings = XmlToBook.ReadHighlight(Common.ParseXml(xmlText).documentElement)
    For index = 0 To UBound(settings)
        result = result & "|" & settings(index)
    Next
    JoinHighlightText = Mid(result, 2)
End Function

' <highlight>のXMLを読むと、エラーの説明に reasonPart が含まれるエラーになるかを確かめる
Private Sub CheckHighlightError(testName As String, xmlText As String, reasonPart As String)
    Dim reason As String

    On Error Resume Next
    JoinHighlightText xmlText
    reason = Err.Description
    On Error GoTo 0
    CheckError testName, reason, reasonPart
End Sub

' <print>を読んだ設定を「キー=値」にして | でつなぐ。範囲は、このブックの1枚目のシートで読む
Private Function JoinPrintText(xmlText As String) As String
    Dim settings As Object
    Dim key As Variant
    Dim result As String

    Set settings = XmlToBook.ReadPrint(Common.ParseXml(xmlText).documentElement, ThisWorkbook.Worksheets(1))
    For Each key In settings.Keys
        result = result & "|" & key & "=" & settings(key)
    Next
    JoinPrintText = Mid(result, 2)
End Function

Private Sub CheckPrintError(testName As String, xmlText As String, reasonPart As String)
    Dim reason As String

    On Error Resume Next
    JoinPrintText xmlText
    reason = Err.Description
    On Error GoTo 0
    CheckError testName, reason, reasonPart
End Sub

' <rule>のXMLを読むと、エラーの説明に reasonPart が含まれるエラーになるかを確かめる
Private Sub CheckRuleError(testName As String, xmlText As String, reasonPart As String)
    Dim reason As String

    On Error Resume Next
    ReadRuleText xmlText
    reason = Err.Description
    On Error GoTo 0
    CheckError testName, reason, reasonPart
End Sub

' テンプレートに値を埋め込み、終わればTrueを返す
' この埋め込みでログに出た問題を problems に、エラーになったときはその説明を reason に入れる
Private Function TryRender(template As String, yamlText As String, actual As String, problems As String, reason As String) As Boolean
    Dim firstIndex As Long
    Dim index As Long
    Dim messages As Collection

    firstIndex = Common.ProblemCount() + 1
    On Error Resume Next
    actual = YamlTemplate.RenderText(template, yamlText)
    reason = Err.Description
    TryRender = (Err.Number = 0)
    On Error GoTo 0

    Set messages = Common.ProblemMessages()
    For index = firstIndex To messages.Count
        problems = problems & messages(index) & vbLf
    Next
End Function

Private Sub AddResult(testName As String, passed As Boolean, detail As String)
    TestRunner.AddUnitResult m_group, testName, passed, detail
End Sub
