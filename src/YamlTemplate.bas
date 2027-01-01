Attribute VB_Name = "YamlTemplate"
Option Explicit

' YAMLのデータを、テンプレートに埋め込む
'
' 対応するYAML（値はすべて文字として読む。字下げは半角スペースだけで、タブを使うと中止する）
'   キー: 値          「: 」（コロンとスペース）で分ける。値の前後のスペースとタブは取り除く
'   キー:             値を書かないキーの下に「- 」を並べると配列
'     - キー: 値      キーと値の項目。項目の中にも、配列やまとまりを書ける
'       キー: 値
'     - 値            キーのない値だけの項目
'   キー:             値を書かないキーの下に、深く字下げした「キー: 値」を並べるとまとまり（{{キー.キー}}）
'     キー: 値
'   キー: |-          下の、キーより深く字下げした行を、改行でつないだ1つの値にする（中の # はコメントにしない）
'     1行目
'     2行目
'   # コメント        行頭か、スペースかタブの後ろの # から後ろ
'   "…" '…'           囲んだ中は書いたとおりの文字にする。"…" の中の \" だけは " にする
'   ---               先頭の1つは読み飛ばす（1つのファイルに書ける文書は1つだけ）
'
' 対応するテンプレートの書き方
'   {{名前}}                                 値を入れる（& < > " ' はエスケープする）
'   {{配列.length}}                          配列の件数を入れる
'   {{式}}  {{#if 式}}                        + - * / % と == != > >= < <= で計算する（例: {{番号 + 1}}、{{#if type == "total"}}）
'                                            "文字"、'文字'、数字、( ) も使える。< は &lt; と書く
'                                            and と or でつなげる（例: {{#if qty >= 10 and price >= 1000}}）
'                                            条件 ? 値 : 値 で、条件が成り立つかで値を選ぶ（例: class="{{ done ? 'gray' : '' }}"）
'   {{名前.キー}}                            まとまりや、{{#each}}で付けた名前の項目から、キーの値を入れる（{{名前.キー.キー}} のように . はいくつでもつなげる）
'   {{#each 配列 as 名前}}…{{/each}}           配列の件数だけ繰り返す
'   {{#each 配列 as 名前, 番号}}…{{/each}}     番号(0から)も {{番号}} として使えるようにする
'   {{#each 数 as 名前}}…{{/each}}             名前を1からその数まで変えながら繰り返す（数は式でもよい）
'   {{#each dates(開始日, 終了日) as 名前}}…{{/each}}   開始日から終了日まで、1日ずつ繰り返す（{{const 名前 = dates(開始日, 終了日)}} とも書ける）
'   {{#each group(配列, 'キー') as 名前}}…{{/each}}   キーの値が同じ項目をまとめて、グループごとに繰り返す。{{名前.key}} がその値、{{名前.items}} が項目の配列
'   {{const 名前 = 式}}                       式の結果に名前を付ける。書いたところから、そのブロック（{{#each}}、{{#if}}、ファイル）の終わりまで使える
'                                            値は変えられない。使ったコンポーネントには届かない
'   {{const 名前 = ['文字', 10, true]}}        配列を書く。文字は引用符で囲む。途中で改行してもよい
'   {{const 名前 = {キー: 値, キー: 値}}}      まとまりを書く。配列とまとまりは、互いの中に入れられる
'   {{#if 名前}}…{{:else}}…{{/if}}            値があるかどうかで切り替える（{{:else}}は省略できる）
'   {{#if 式}}…{{:else if 式}}…{{:else}}…{{/if}}   上から順に調べて、最初に合ったところだけを出す
'   {{#each}}と{{#if}}は入れ子にできる（入れ子の{{#each}}には、外側と別の名前を付ける）
'   {{ と }} の内側の前後にはスペースを入れてもよい
'   {{param 名前: 種類 = 値}}                 受け取る値。種類を省略すると確かめない。「= 値」は、省略したときの値の式。「名前?」は、省略すると空になる
'                                            種類は string number date boolean array object path、{名前: 種類, 名前: 種類}、後ろに [] を付けた配列
'   {{import 'ファイル'}}                     コンポーネントを読み込む。タグの名前は、ファイルの名前（{{import 名前 from 'ファイル'}} で別の名前にする）
'   {{param}}と{{import}}は、<book>か<component>のすぐ中の、一番初めに書く
'   <名前-名前 属性="…" />                       {{import}}で読み込んだコンポーネントの中身に置き換える
'   <名前-名前 属性="…">中身</名前-名前>          中身は、コンポーネントの中の<slot />に入れる（<slot />がなければ使わない）。中身には、このタグを書いたファイルの値とクラスを使う
'                                            属性には {{名前}} や {{式}} を、文字と混ぜて書ける
'   属性="{{ ['文字', 10] }}"                   属性に、配列をそのまま書いて渡す
'   コンポーネントの<head>の<class>と<var>と<rule>と<condition>は、そのコンポーネントの中だけで使う（中で使ったコンポーネントには届かない）
'                                            <class>と<var>のvalueにも、渡した値を {{名前}} や {{式}} で書ける
'   中で使ったコンポーネントの<var>が value="--名前, #E2EEDA" のように名前を書いていれば、その名前の<var>の値を渡せる（近い外側を優先し、最後に<book>を見る）
'   パスは、それを書いたファイルが基準。<img src>はその<img>を書いたファイル、種類が path の{{param}}の値はその値を書いたファイル（YAMLの値はYAMLのフォルダー）

Private Const ERROR_TEMPLATE As Long = vbObjectError + 2
Private Const TEMPLATE_KEY As String = "template"
Private Const MAX_COUNT As Long = 1048576    ' {{#each}} の回数の上限。Excelの行の数
Private Const WHITE_SPACE As String = " " & vbTab & vbCr & vbLf
' row[key] の key の値にある「.」と「[」の目印。キーをつなぐ「.」や、番号の「[」と取り違えないため。ほかの目印（&HE000から）と同じ文字にしない
Private Const KEY_DOT As Long = &HE005
Private Const KEY_BRACKET As Long = &HE006
' コンポーネントの中だけで使い、「名前@番号」の名前にして<book>に足すもの
Private Const SCOPED_NAME_PATH As String = "/component/head/rule|/component/head/condition"

' トークンの種類
Private Const TOKEN_TEXT As Long = 0      ' ただの文字列
Private Const TOKEN_VARIABLE As Long = 1  ' {{名前}}
Private Const TOKEN_EACH As Long = 2      ' {{#each …}}
Private Const TOKEN_IF As Long = 3        ' {{#if …}}
Private Const TOKEN_ELSE As Long = 4      ' {{:else}}
Private Const TOKEN_END As Long = 5       ' {{/each}} {{/if}}
Private Const TOKEN_COMPONENT As Long = 6 ' <名前-名前 … />
Private Const TOKEN_CONST As Long = 7     ' {{const 名前 = 式}}
Private Const TOKEN_SLOT As Long = 8      ' <slot />
Private Const TOKEN_DECLARATION As Long = 9 ' {{param …}} {{import …}}

' コンポーネントのタグのトークンで、タグと中身を分ける文字（<名前-名前 … />・この文字・中身）
' XmlToBookのスペースの目印（&HE002）と同じ文字にしない
Private Const SLOT_SEPARATOR As Long = &HE003
' 取っておいた出力の目印（OUTPUT_START・番号・OUTPUT_END）
Private Const OUTPUT_START As Long = &HE000
Private Const OUTPUT_END As Long = &HE001
' コンポーネントの<rule>と<condition>の名前の、@ の後ろの番号を入れる所の目印
Private Const RULE_NUMBER As Long = &HE004

' 埋め込み中のファイルの{{import}}（コンポーネントの名前 → ファイルのパス）
Private m_imports As Object
' 埋め込み中のファイルのパス（コンポーネントが自分自身を使っていないかを確かめる）
Private m_renderingPaths As Object
' <book>の<head>の<class>（名前 → 値）。コンポーネントの<var>を、<book>のクラスの中にも使うため
Private m_bookClasses As Object
' 埋め込み中のファイルと、その外側のファイルの<var>（名前 → 値）。同じ名前は、近いほうの値にする。<book>の<var>の値は、名前のままにしておく
' 中で使うコンポーネントの<var>に「--名前」と書いてあるときに、ここから値を探す
Private m_visibleVariables As Object
' コンポーネントの<head>の<class>と<var>（ファイルのパス → Array(クラス, 変数)）。ログを1回にするため、読んだものを取っておく
Private m_scopedDefinitions As Object
' 値を決めたコンポーネントの<var>（<book>からそのファイルまでのパス → Array(変数, 中のコンポーネントに見せる変数)）
' 同じコンポーネントでも、どこで使うかで値が変わるので、パスのつながりごとに取っておく
Private m_resolvedVariables As Object
' 埋め込み中のファイルか、その外側のファイルの<var>に {{ }} があるか。使うたびに値が変わるので、m_resolvedVariables を使わない
Private m_variablesChange As Boolean
' 読んだコンポーネントのファイル（ファイルのパス → Array(XML, トークンの種類, トークンの文字, トークンの数, {{param}}, {{import}})）
' 同じコンポーネントを{{#each}}の中などで何度も使うときに、ファイルを読み直さないため
Private m_componentFiles As Object
' 読んだコンポーネントのタグ（タグの文字 → Array(タグの名前, 属性の名前, 属性の値)）。同じタグを何度も使うときに、XMLとして読み直さないため
Private m_componentTags As Object
' dates(…) で作った日付の配列（「開始日 終了日」 → 配列）。{{#each}}の中などで何度も使うときに、作り直さないため
Private m_dateLists As Object
' group(…) で作ったグループの配列（「元の配列のメモリ上の場所 キー」 → Array(元の配列, グループの配列)）。何度も使うときに、作り直さないため
' 元の配列も入れておくのは、使い終わった場所が別の配列に使われて、取り違えるのを防ぐため
Private m_groupLists As Object
' <head>に<class>か<var>があるコンポーネントを埋め込んでいる間、中で使ったコンポーネントの結果を取っておく
' 中のコンポーネントにはスコープのクラスを付けないように、目印に置き換えておき、最後に戻す
Private m_componentOutputs As Collection
' 埋め込み中のファイルの<class>・<var>・<rule>・<condition>（Array(クラス, 変数, 入力規則, 条件付き書式)）。ないときはEmpty
' <slot />に入れる中身に、そのタグを書いたファイルのクラスを付けるため
Private m_fileScope As Variant
' 埋め込み中のコンポーネントの<slot />に入れる中身（値とクラスを置き換えたもの）
Private m_slotText As String
' 埋め込み中のファイルのフォルダー（末尾は\）。コンポーネントの属性に書いたパスの基準にする
Private m_renderingFolder As String
' コンポーネントの<head>の<rule>と<condition>（値を埋め込み、名前を「名前@番号」にしたもの）。最後に<book>の<head>に足す
Private m_componentRules() As String
Private m_componentRuleCount As Long
' <book>に足した、コンポーネントの<rule>と<condition>（値を入れた中身 → 名前に付けた番号）。中身が同じなら使い回す
Private m_scopedRules As Object

' 式を計算している間に使う
Private m_expression As String
Private m_position As Long
Private m_calculationFailed As Boolean
' and / or の右側を、結果が決まっているので計算せずに読み飛ばしているとき 1 以上（ログも残さない）
Private m_skipDepth As Long

' YAMLを読んでいる間に使う。m_yamlIndex は次に読む行
Private m_yamlLines As Variant
Private m_yamlIndex As Long
Private m_yamlStarted As Boolean    ' 「---」か値の行を、もう読んだか
' 「- キー: 値」の行（m_itemLine）は、「- 」の後ろの深さと中身で読む
Private m_itemLine As Long
Private m_itemIndent As Long
Private m_itemContent As String

' YAMLを読み、templateで指定したテンプレートに値を埋め込んだXMLの文字列を返す
' templateFolderには、テンプレートのフォルダー（画像の場所の基準）を入れる
' 進められないときはFalseを返し、理由をreasonに入れる
Public Function RenderYaml(yamlPath As String, xmlText As String, templateFolder As String, reason As String) As Boolean
    Dim fso As Object
    Dim data As Object
    Dim templatePath As String

    On Error GoTo Failed
    Set fso = CreateObject("Scripting.FileSystemObject")

    Set data = ParseYaml(Common.ReadUtf8(yamlPath))
    If Not data.Exists(TEMPLATE_KEY) Then Err.Raise ERROR_TEMPLATE, , "YAMLに" & TEMPLATE_KEY & "がありません。"
    If IsObject(data(TEMPLATE_KEY)) Then Err.Raise ERROR_TEMPLATE, , TEMPLATE_KEY & "にはファイル名を書いてください。"

    ' テンプレートの場所は、YAMLファイルのフォルダーが基準
    templatePath = Common.ResolvePath(fso.GetParentFolderName(yamlPath) & "\", data(TEMPLATE_KEY))
    If Not fso.FileExists(templatePath) Then Err.Raise ERROR_TEMPLATE, , "テンプレートが見つかりません: " & templatePath

    ' YAMLに書いたパスは、YAMLのフォルダーが基準
    xmlText = RenderTemplateFile(templatePath, data, fso.GetParentFolderName(yamlPath) & "\")
    templateFolder = fso.GetParentFolderName(templatePath) & "\"
    RenderYaml = True
    Exit Function

Failed:
    reason = Err.Description
End Function

' ---------------------------------------------------------------- {{param}} と {{import}}

' 一番初めに並べた{{param}}と{{import}}を読み、params（名前 → ReadParam の結果）と imports（コンポーネントの名前 → ファイルのパス）に入れる
' 読んだトークンは空の文字にする。ほかのものより後ろに書いたものは残るので、RenderRange でエラーになる
Private Sub ReadDeclarations(kinds() As Long, texts() As String, tokenCount As Long, fileFolder As String, params As Object, imports As Object)
    Dim index As Long
    Dim text As String

    For index = 0 To tokenCount - 1
        text = TrimWhiteSpace(texts(index))
        If kinds(index) = TOKEN_DECLARATION Then
            m_expression = UnescapeXml(text)
            If Left(m_expression, 5) = "param" Then
                m_position = 6
                AddParam params
                SkipSpaces
                If m_position <= Len(m_expression) Then RaiseDeclarationError
            Else
                AddImport imports, fileFolder
            End If
            kinds(index) = TOKEN_TEXT
            texts(index) = ""
            ' 空の行が残らないように、後ろの空白と改行も取り除く
            If index + 1 < tokenCount Then
                If kinds(index + 1) = TOKEN_TEXT Then texts(index + 1) = Mid(texts(index + 1), InStr(texts(index + 1) & "x", Left(TrimWhiteSpace(texts(index + 1) & "x"), 1)))
            End If
        ElseIf kinds(index) <> TOKEN_TEXT Or Not (text = "" Or text Like "*<book>") Then
            Exit For
        End If
    Next
End Sub

' {{import 'ファイル'}} か {{import 名前 from 'ファイル'}} を読む。ファイルは、{{import}}を書いたファイルのフォルダーが基準
' タグの名前は、ファイルの名前（拡張子を除く）。同じ名前のファイルを使うときなどは、別の名前にできる
Private Sub AddImport(imports As Object, fileFolder As String)
    Dim source As String
    Dim position As Long
    Dim componentName As String
    Dim componentPath As String

    source = TrimWhiteSpace(Mid(m_expression, 7))
    If Not source Like "['""]*" Then
        position = InStr(FlattenSpaces(source), " from ")
        If position = 0 Then RaiseDeclarationError
        componentName = TrimWhiteSpace(Left(source, position))
        source = TrimWhiteSpace(Mid(source, position + 6))
    End If
    If Not (source Like "'?*'" Or source Like """?*""") Then RaiseDeclarationError
    componentPath = Common.ResolvePath(fileFolder, Mid(source, 2, Len(source) - 2))

    If componentName = "" Then componentName = CreateObject("Scripting.FileSystemObject").GetBaseName(componentPath)
    ' ハイフンの入った名前を、組み込みのタグ（<table>など）と区別して、コンポーネントに使う
    If InStr(componentName, "-") = 0 Then Err.Raise ERROR_TEMPLATE, , "コンポーネントの名前には、ハイフン(-)を入れてください: " & componentName
    If imports.Exists(componentName) Then Err.Raise ERROR_TEMPLATE, , "{{import}}の「" & componentName & "」が2回あります。"

    If Not CreateObject("Scripting.FileSystemObject").FileExists(componentPath) Then
        Err.Raise ERROR_TEMPLATE, , "コンポーネントが見つかりません: " & componentPath
    End If
    imports.Add componentName, componentPath
End Sub

' m_position から「名前: 種類 = 値」を読み、params に「名前 → ReadParamType の結果」を足す
' 結果には、optional（「名前?」か）と default（省略したときの値の式。なければ空）も入れる
Private Sub AddParam(params As Object)
    Dim paramName As String
    Dim isOptional As Boolean
    Dim param As Object

    paramName = ReadWord()
    If Not IsNewName(paramName) Then RaiseDeclarationError
    If params.Exists(paramName) Then Err.Raise ERROR_TEMPLATE, , "{{" & m_expression & "}}の名前「" & paramName & "」は、もう使っています。"

    isOptional = (ReadSign("?") <> "")
    If ReadSign(":") <> "" Then Set param = ReadParamType() Else Set param = NewParam("")
    param("optional") = isOptional
    If ReadSign("=") <> "" Then
        If isOptional Then RaiseDeclarationError
        param("default") = ReadDefault()
    End If
    params.Add paramName, param
End Sub

' 種類（number、{名前: 種類, 名前: 種類}、後ろに [] を付けた配列）を読む
' 配列の項目の種類は item に、オブジェクトのキーは keys に入れる（どちらも、書いたときだけ）
Private Function ReadParamType() As Object
    Dim param As Object
    Dim keyParams As Object
    Dim itemParam As Object
    Dim paramType As String

    If ReadSign("{") <> "" Then
        Set param = NewParam("object")
        Set keyParams = NewDictionary()
        Do While ReadSign("}") = ""
            AddParam keyParams
            If ReadSign(",") = "" Then
                If ReadSign("}") = "" Then RaiseDeclarationError
                Exit Do
            End If
        Loop
        param.Add "keys", keyParams
    Else
        paramType = ReadWord()
        If paramType = "" Then RaiseDeclarationError
        If InStr(" string number date boolean array object path ", " " & paramType & " ") = 0 Then
            Common.LogProblem "{{param}}の対応していない種類です: " & paramType, "{{" & m_expression & "}}"
            paramType = ""
        End If
        Set param = NewParam(paramType)
    End If

    Do While ReadSign("[") <> ""
        If ReadSign("]") = "" Then RaiseDeclarationError
        Set itemParam = param
        Set param = NewParam("array")
        param.Add "item", itemParam
    Loop
    Set ReadParamType = param
End Function

' paramType が空なら、値を確かめない
Private Function NewParam(paramType As String) As Object
    Set NewParam = NewDictionary()
    NewParam.Add "type", paramType
    NewParam.Add "optional", False
    NewParam.Add "default", ""
    NewParam.Add "text", "{{" & m_expression & "}}"
End Function

' 名前か種類の文字を読む。なければ空を返す
Private Function ReadWord() As String
    Dim nameEnd As Long

    SkipSpaces
    nameEnd = m_position
    Do While nameEnd <= Len(m_expression)
        If Not IsNameCharacter(Mid(m_expression, nameEnd, 1)) Or InStr(",{}[]", Mid(m_expression, nameEnd, 1)) > 0 Then Exit Do
        nameEnd = nameEnd + 1
    Loop
    ReadWord = Mid(m_expression, m_position, nameEnd - m_position)
    m_position = nameEnd
End Function

' 省略したときの値の式を、「,」か、外側を閉じるカッコの前まで読む
Private Function ReadDefault() As String
    Dim startPosition As Long
    Dim depth As Long
    Dim quote As String
    Dim character As String

    startPosition = m_position
    Do While m_position <= Len(m_expression)
        character = Mid(m_expression, m_position, 1)
        If quote <> "" Then
            If character = quote Then quote = ""
        ElseIf character = "'" Or character = """" Then
            quote = character
        ElseIf InStr("([{", character) > 0 Then
            depth = depth + 1
        ElseIf depth = 0 And InStr(",)]}", character) > 0 Then
            Exit Do
        ElseIf InStr(")]}", character) > 0 Then
            depth = depth - 1
        End If
        m_position = m_position + 1
    Loop
    ReadDefault = TrimWhiteSpace(Mid(m_expression, startPosition, m_position - startPosition))
    If ReadDefault = "" Then RaiseDeclarationError
End Function

Private Sub RaiseDeclarationError()
    Err.Raise ERROR_TEMPLATE, , "{{" & m_expression & "}}は、{{param 名前: 種類 = 値}}か{{import 'ファイル'}}の形で書いてください。"
End Sub

' {{param}}と値を照らし合わせ、合わないものをログに残す。省略した値は、values に足す。{{param}}が1つもなければ何もしない
' where は、ログで場所を示す前置き（例: 「items」の1番目の）
' valuesFolder は値に書いたパスの基準、paramFolder は省略したときの値に書いたパスの基準（{{param}}を書いたファイルのフォルダー）
Private Sub CheckParams(params As Object, values As Object, where As String, missingMessage As String, valuesFolder As String, paramFolder As String)
    Dim key As Variant
    Dim paramName As String
    Dim param As Object
    Dim label As String
    Dim hasValue As Boolean

    If params.Count = 0 Then Exit Sub

    For Each key In params.Keys
        paramName = key
        Set param = params(paramName)
        label = where & "「" & paramName & "」"

        ' 「名前?」は、空の文字や空の配列を渡しても、省略したのと同じにする（省略した値を、ほかのコンポーネントにそのまま渡せるように）
        hasValue = values.Exists(paramName)
        If hasValue And param("optional") And param("type") <> "" Then hasValue = Not IsEmptyValue(values(paramName))

        If hasValue Then
            StoreValue values, paramName, CheckedValue(param, values(paramName), label, missingMessage, valuesFolder, paramFolder)
        ElseIf param("default") <> "" Then
            StoreValue values, paramName, ReadAttribute(param("default") & "", values, NewDictionary(), label, param("text") & "")
            StoreValue values, paramName, CheckedValue(param, values(paramName), label, missingMessage, paramFolder, paramFolder)
        ElseIf param("optional") Then
            If param("type") = "array" Then StoreValue values, paramName, New Collection Else StoreValue values, paramName, ""
        ElseIf param.Exists("keys") Then
            ' 省略したオブジェクトは、中の「= 値」で作る。「= 値」のないキーはログに残る
            StoreValue values, paramName, CheckedValue(param, NewDictionary(), label, missingMessage, paramFolder, paramFolder)
        Else
            Common.LogProblem label & missingMessage, param("text") & ""
        End If
    Next

    ' YAMLのtemplateは、{{param}}に書かなくてよい
    For Each key In values.Keys
        If Not params.Exists(key) And Not (where = "" And key = TEMPLATE_KEY) Then
            Common.LogProblem where & "「" & key & "」は、テンプレートの{{param}}にありません。", ""
        End If
    Next
End Sub

' オブジェクトのキーの値を、入れ直す
Private Sub StoreValue(values As Object, key As String, value As Variant)
    If values.Exists(key) Then values.Remove key
    values.Add key, value
End Sub

Private Function IsEmptyValue(value As Variant) As Boolean
    If Not IsObject(value) Then IsEmptyValue = (value = "") Else IsEmptyValue = (value.Count = 0)
End Function

' 1つの値が{{param}}の種類に合っているかを確かめ、直した値を返す。空の値はどの種類でもよい
' path の値は場所を決め、中の種類を書いた配列とオブジェクトは写しにする（渡した元の値は変えない）
' label は、ログで値を示す文字（例: 「items」の1番目の「price」）
Private Function CheckedValue(param As Object, source As Variant, label As String, missingMessage As String, valuesFolder As String, paramFolder As String) As Variant
    Dim list As Collection
    Dim map As Object
    Dim item As Variant
    Dim problem As String

    If IsObject(source) Then Set CheckedValue = source Else CheckedValue = source

    Select Case param("type")
        Case ""
        Case "array"
            If TypeName(source) <> "Collection" Then
                problem = "は、「- 」を並べた配列で書いてください。"
            ElseIf param.Exists("item") Then
                Set list = New Collection
                For Each item In source
                    list.Add CheckedValue(param("item"), item, label & "の" & list.Count + 1 & "番目", missingMessage, valuesFolder, paramFolder)
                Next
                Set CheckedValue = list
            End If
        Case "object"
            If TypeName(source) <> "Dictionary" Then
                problem = "は、「キー: 値」を並べたオブジェクトで書いてください。"
            ElseIf param.Exists("keys") Then
                Set map = NewDictionary()
                For Each item In source.Keys
                    map.Add item, source(item)
                Next
                CheckParams param("keys"), map, label & "の", missingMessage, valuesFolder, paramFolder
                Set CheckedValue = map
            End If
        Case Else
            If IsObject(source) Then
                problem = "には、配列やオブジェクトではなく、値を1つ書いてください。"
            ElseIf source <> "" Then
                If param("type") = "path" Then CheckedValue = ResolvePathValue(valuesFolder, CStr(source))
                If param("type") = "number" And Not IsNumeric(source) Then problem = "は数値で書いてください: " & source
                If param("type") = "date" And Not IsDate(source) Then problem = "は日付で書いてください: " & source
                If param("type") = "boolean" And InStr(" true false ", " " & LCase(source) & " ") = 0 Then problem = "は true か false で書いてください: " & source
            End If
    End Select
    If problem <> "" Then Common.LogProblem label & problem, ""
End Function

' 種類が path の{{param}}の値を、baseFolder を基準にした場所にする。空の値はそのまま返す
' すでに場所が決まっている値（C:\… などの絶対パス）は、そのまま使う
Private Function ResolvePathValue(baseFolder As String, value As String) As String
    If Trim(value) = "" Then
        ResolvePathValue = value
    Else
        ResolvePathValue = Common.ResolvePath(baseFolder, Trim(value))
    End If
End Function

' XMLを読み、コンポーネントを展開したXMLの文字列を返す（YAMLの値はないものとして埋め込む）
' 進められないときはFalseを返し、理由をreasonに入れる
Public Function RenderXml(xmlPath As String, xmlText As String, reason As String) As Boolean
    On Error GoTo Failed
    xmlText = RenderTemplateFile(xmlPath, NewDictionary(), Left(xmlPath, InStrRev(xmlPath, "\")))
    RenderXml = True
    Exit Function

Failed:
    reason = Err.Description
End Function

' 一番上のテンプレート(<book>)に値を埋め込む
' valuesFolder は、data に書いたパス（種類が path の{{param}}の値）の基準のフォルダー
Private Function RenderTemplateFile(path As String, data As Object, valuesFolder As String) As String
    ResetState
    RenderTemplateFile = ResolveImagePaths(AddComponentRules(RenderFile(path, data, "book", "", "がYAMLにありません。", valuesFolder)))
End Function

' ReadComponentFile で「|フォルダー|」を付けた<img>のsrcを、そのフォルダーを基準にした場所にする
' type="path" で渡されたものは、渡した側でもう場所が決まっているので変わらない
Private Function ResolveImagePaths(text As String) As String
    Dim parts() As String
    Dim index As Long
    Dim folderEnd As Long
    Dim valueEnd As Long

    parts = Split(text, "src=""|")
    For index = 1 To UBound(parts)
        folderEnd = InStr(parts(index), "|")
        valueEnd = InStr(parts(index), """")
        parts(index) = "src=""" & ResolvePathValue(Left(parts(index), folderEnd - 1), Mid(parts(index), folderEnd + 1, valueEnd - folderEnd - 1)) & Mid(parts(index), valueEnd)
    Next
    ResolveImagePaths = Join(parts, "")
End Function

' 埋め込みを始める前に、前の埋め込みで覚えたものを消す
Private Sub ResetState()
    Set m_renderingPaths = NewDictionary()
    Set m_imports = NewDictionary()
    Set m_bookClasses = NewDictionary()
    Set m_visibleVariables = NewDictionary()
    Set m_scopedDefinitions = NewDictionary()
    Set m_resolvedVariables = NewDictionary()
    m_variablesChange = False
    Set m_componentFiles = NewDictionary()
    Set m_componentTags = NewDictionary()
    Set m_dateLists = NewDictionary()
    Set m_groupLists = NewDictionary()
    Set m_componentOutputs = Nothing
    m_fileScope = Empty
    m_slotText = ""
    ReDim m_componentRules(15)
    m_componentRuleCount = 0
    Set m_scopedRules = NewDictionary()
    m_renderingFolder = ""
End Sub

' コンポーネントの<rule>と<condition>を、<book>のすぐ後ろに<head>として足す（XmlToBookは<book>の<head>のものを読むため）
' <book>が見つからないときは足さない（XmlToBookが、最上位のタグが<book>でないことを知らせる）
Private Function AddComponentRules(text As String) As String
    Dim position As Long

    AddComponentRules = text
    If m_componentRuleCount = 0 Then Exit Function
    position = InStr(text, "<book>")
    If position = 0 Then Exit Function
    position = position + Len("<book>")
    AddComponentRules = Left(text, position - 1) & "<head>" & JoinParts(m_componentRules, m_componentRuleCount) & "</head>" & Mid(text, position)
End Function

' コンポーネントのファイルを読み、Array(XML, トークンの種類, トークンの文字, トークンの数, {{param}}, {{import}}) を返す
' 中身（<head>を除く）のトークンは値によらず同じなので、ここで1回だけ分けておく
' 画像のパスは、コンポーネントのファイルが基準なので、ここで場所を決めておく
Private Function ReadComponentFile(path As String, fileFolder As String) As Variant
    Dim text As String
    Dim xml As Object
    Dim node As Object
    Dim imageSource As String
    Dim ruleName As String
    Dim kinds() As Long
    Dim texts() As String
    Dim tokenCount As Long
    Dim params As Object
    Dim imports As Object

    text = Common.ReadUtf8(path)
    ' コンポーネントは中身をXMLから書き出すので、字下げや改行も残しておく
    Set xml = Common.ParseXml(text, True)
    If xml.parseError.errorCode <> 0 Then
        Err.Raise ERROR_TEMPLATE, , "コンポーネントをXMLとして読めません（" & xml.parseError.Line & "行目: " & Trim(Replace(xml.parseError.reason, vbCrLf, "")) & "）"
    End If
    If xml.documentElement.nodeName <> "component" Then Err.Raise ERROR_TEMPLATE, , "コンポーネントのファイルは<component>で囲んでください。"

    ' {{ }} で始まるものは、値を埋め込むまでパスか分からない。「|フォルダー|」を付けておき、ResolveImagePaths で場所を決める
    For Each node In xml.selectNodes("//img[@src]")
        imageSource = Trim(node.getAttribute("src"))
        If Left(imageSource, 2) = "{{" Then
            node.setAttribute "src", "|" & fileFolder & "|" & imageSource
        ElseIf imageSource <> "" Then
            node.setAttribute "src", Common.ResolvePath(fileFolder, imageSource)
        End If
    Next

    text = ""
    For Each node In xml.documentElement.childNodes
        If node.nodeName <> "head" Then text = text & node.xml
    Next
    ' <head>の前後の改行は要らないので、中身の前後の空白と改行を取り除く
    text = TrimWhiteSpace(RemoveComments(text))

    ' 名前がないものやスペースがあるものは、そのまま<book>に足し、XmlToBookでログに残す
    For Each node In xml.selectNodes(SCOPED_NAME_PATH)
        ruleName = node.getAttribute("name") & ""
        If ruleName <> "" And InStr(ruleName, " ") = 0 Then node.setAttribute "name", ruleName & "@" & ChrW(RULE_NUMBER)
    Next

    tokenCount = Tokenize(text, kinds, texts)
    Set params = NewDictionary()
    Set imports = NewDictionary()
    ReadDeclarations kinds, texts, tokenCount, fileFolder, params, imports

    ReadComponentFile = Array(xml, kinds, texts, tokenCount, params, imports)
End Function

' テンプレートのファイルに値を埋め込む。rootNameは一番外側のタグ（book か component）
' where と missingMessage は、{{param}}と照らし合わせたときのログの書き方
' コンポーネントは、<component>の<head>を除いた中身に埋め込んで返す
' valuesFolder は、data に書いたパス（種類が path の{{param}}の値）の基準のフォルダー
Private Function RenderFile(path As String, data As Object, rootName As String, where As String, missingMessage As String, valuesFolder As String) As String
    Dim text As String
    Dim xml As Object
    Dim savedImports As Object
    Dim savedOutputs As Collection
    Dim savedScope As Variant
    Dim savedVariables As Object
    Dim savedChange As Boolean
    Dim classes As Object
    Dim variables As Object
    Dim rules As Object
    Dim conditions As Object
    Dim hasScope As Boolean
    Dim definitions As Variant
    Dim rendered As String
    Dim fileFolder As String
    Dim savedFolder As String
    Dim errorNumber As Long
    Dim errorMessage As String
    Dim componentFile As Variant
    Dim kinds() As Long
    Dim texts() As String
    Dim tokenCount As Long
    Dim params As Object

    On Error GoTo Failed
    If m_renderingPaths.Exists(LCase(path)) Then Err.Raise ERROR_TEMPLATE, , "コンポーネントが自分自身を使っています。"

    fileFolder = Left(path, InStrRev(path, "\"))
    Set savedVariables = m_visibleVariables
    savedChange = m_variablesChange
    Set savedImports = m_imports

    If rootName = "component" Then
        If Not m_componentFiles.Exists(LCase(path)) Then m_componentFiles.Add LCase(path), ReadComponentFile(path, fileFolder)
        componentFile = m_componentFiles(LCase(path))
        Set xml = componentFile(0)
        kinds = componentFile(1)
        texts = componentFile(2)
        tokenCount = componentFile(3)
        Set params = componentFile(4)
        Set m_imports = componentFile(5)

        ' <head>の<class>と<var>は、このコンポーネントの中だけで使う
        If Not m_scopedDefinitions.Exists(LCase(path)) Then
            Set classes = NewDictionary()
            Set variables = NewDictionary()
            Common.ReadHeadDefinitions xml.selectNodes("/component/head/*"), "component", classes, variables
            m_scopedDefinitions.Add LCase(path), Array(classes, variables)
        End If
        definitions = m_scopedDefinitions(LCase(path))
        Set classes = definitions(0)
        Set variables = definitions(1)
    Else
        text = Common.ReadUtf8(path)
        Set xml = Common.ParseXml(text, True)
        If xml.parseError.errorCode = 0 Then
            ReadBookClasses xml.selectNodes("/book/head/class")
            ReadBookVariables xml.selectNodes("/book/head/var")
        Else
            Common.LogProblem "テンプレートをXMLとして読めないため、コンポーネントで<book>の<class>と<var>を使えません。", xml.parseError.srcText
        End If
        ' コメントの中の {{ }} を読まないように、埋め込む前にコメントを取り除く
        tokenCount = Tokenize(RemoveComments(text), kinds, texts)
        Set params = NewDictionary()
        Set m_imports = NewDictionary()
        ReadDeclarations kinds, texts, tokenCount, fileFolder, params, m_imports
    End If

    ' 省略した値も使えるように、{{param}}を読んだ後に値を埋め込む
    CheckParams params, data, where, missingMessage, valuesFolder, fileFolder
    If rootName = "component" Then
        If HasExpression(variables) Then m_variablesChange = True
        Set classes = RenderDefinitions(classes, data)
        definitions = ResolveVariables(RenderDefinitions(variables, data), Join(m_renderingPaths.Keys, "|") & "|" & LCase(path))
        Set variables = definitions(0)
        Set m_visibleVariables = definitions(1)

        ' <head>の<rule>と<condition>も、このコンポーネントの中だけで使う
        Set rules = NewDictionary()
        Set conditions = NewDictionary()
        AddScopedRules xml.selectNodes(SCOPED_NAME_PATH), data, classes, variables, rules, conditions
        hasScope = (classes.Count + variables.Count + rules.Count + conditions.Count > 0)
    End If

    Set savedOutputs = m_componentOutputs
    If hasScope Then Set m_componentOutputs = New Collection Else Set m_componentOutputs = Nothing
    savedScope = m_fileScope
    If hasScope Then m_fileScope = Array(classes, variables, rules, conditions) Else m_fileScope = Empty

    m_renderingPaths.Add LCase(path), True
    savedFolder = m_renderingFolder
    m_renderingFolder = fileFolder
    rendered = RenderRange(kinds, texts, 0, tokenCount, data, NewDictionary())
    m_renderingFolder = savedFolder
    If hasScope Then rendered = ApplyScope(rendered, classes, variables, rules, conditions, m_componentOutputs)
    RenderFile = rendered
    m_renderingPaths.Remove LCase(path)

    Set m_componentOutputs = savedOutputs
    m_fileScope = savedScope
    Set m_visibleVariables = savedVariables
    m_variablesChange = savedChange
    Set m_imports = savedImports
    Exit Function

Failed:
    ' どのファイルの誤りかが分かるように、一番内側のファイルの名前を付けて返す
    errorNumber = Err.Number
    errorMessage = Err.Description
    If InStr(errorMessage, "（ファイル: ") = 0 Then errorMessage = errorMessage & "（ファイル: " & path & "）"
    Err.Raise errorNumber, , errorMessage
End Function

' <!-- --> のコメントを取り除く。コメントだけの行は、行ごと取り除く
' 閉じていないコメントは残す（XMLとして読むときに知らせる）
Private Function RemoveComments(text As String) As String
    Dim result As String
    Dim startPosition As Long
    Dim endPosition As Long
    Dim lineStart As Long
    Dim lineEnd As Long
    Dim atLineStart As Boolean

    result = text
    startPosition = InStr(result, "<!--")
    Do While startPosition > 0
        endPosition = InStr(startPosition + 4, result, "-->")
        If endPosition = 0 Then Exit Do
        endPosition = endPosition + 3

        ' 前と後ろが空白だけなら、その行ごと取り除く
        lineStart = startPosition
        Do While lineStart > 1
            If Not Mid(result, lineStart - 1, 1) Like "[ " & vbTab & "]" Then Exit Do
            lineStart = lineStart - 1
        Loop
        lineEnd = endPosition
        Do While Mid(result, lineEnd, 1) Like "[ " & vbTab & "]"
            lineEnd = lineEnd + 1
        Loop
        atLineStart = (lineStart = 1)
        If Not atLineStart Then atLineStart = (Mid(result, lineStart - 1, 1) = vbLf)
        If atLineStart And (Mid(result, lineEnd, 1) = vbCr Or Mid(result, lineEnd, 1) = vbLf Or lineEnd > Len(result)) Then
            If Mid(result, lineEnd, 1) = vbCr Then lineEnd = lineEnd + 1
            If Mid(result, lineEnd, 1) = vbLf Then lineEnd = lineEnd + 1
            startPosition = lineStart
            endPosition = lineEnd
        End If

        result = Left(result, startPosition - 1) & Mid(result, endPosition)
        startPosition = InStr(startPosition, result, "<!--")
    Loop
    RemoveComments = result
End Function

' <book>の<head>の<var>の名前を読む（書き方の誤りは、ブックを作るときにログに残す）
Private Sub ReadBookVariables(variableNodes As Object)
    Dim node As Object
    Dim variableName As String

    For Each node In variableNodes
        variableName = node.getAttribute("name") & ""
        If variableName <> "" And Trim(node.getAttribute("value") & "") <> "" Then
            m_visibleVariables(variableName) = variableName
        End If
    Next
End Sub

' コンポーネントの<rule>と<condition>に値を埋め込んで「名前@番号」の名前にし、<book>に足すものに入れる。rules と conditions には、元の名前 → 新しい名前 を入れる
' 中身が同じものは1つだけ作り、同じ番号を使い回す（同じ<condition>を使うセルを、XmlToBookが1つの範囲にまとめられるように）
Private Sub AddScopedRules(ruleNodes As Object, data As Object, classes As Object, variables As Object, rules As Object, conditions As Object)
    Dim node As Object
    Dim contents As Object
    Dim content As String
    Dim ruleKey As Variant
    Dim ruleName As String

    ' 同じ名前のものが2つあれば、XmlToBookでログに残すために、同じ番号にまとめる
    Set contents = NewDictionary()
    For Each node In ruleNodes
        content = Render(node.xml & "", data)
        ' <condition>は<book>に移すので、<highlight>のclassは、ここでこのコンポーネントの<class>と<var>に置き換えておく
        If node.nodeName = "condition" Then content = ApplyScope(content, classes, variables, NewDictionary(), NewDictionary(), New Collection)
        ruleKey = node.nodeName & " " & node.getAttribute("name")
        contents(ruleKey) = contents(ruleKey) & content
    Next

    For Each ruleKey In contents.Keys
        content = contents(ruleKey)
        If Not m_scopedRules.Exists(content) Then
            m_scopedRules.Add content, m_scopedRules.Count + 1
            AddPart m_componentRules, m_componentRuleCount, Replace(content, ChrW(RULE_NUMBER), m_scopedRules(content))
        End If
        If Right(ruleKey, 1) = ChrW(RULE_NUMBER) Then
            ruleName = Mid(ruleKey, InStr(ruleKey, " ") + 1)
            ruleName = Left(ruleName, Len(ruleName) - 2)
            If Left(ruleKey, 5) = "rule " Then
                rules.Add ruleName, ruleName & "@" & m_scopedRules(content)
            Else
                conditions.Add ruleName, ruleName & "@" & m_scopedRules(content)
            End If
        End If
    Next
End Sub

' コンポーネントの<class>か<var>（名前 → 値）の値に、{{ }} があるか
Private Function HasExpression(definitions As Object) As Boolean
    HasExpression = InStr(Join(definitions.Items, " "), "{{") > 0
End Function

' コンポーネントの<class>か<var>（名前 → 値）の {{ }} に、渡した値を埋め込んで返す。{{ }} がなければ、そのまま返す
Private Function RenderDefinitions(definitions As Object, data As Object) As Object
    Dim definitionName As Variant

    Set RenderDefinitions = definitions
    If Not HasExpression(definitions) Then Exit Function
    Set RenderDefinitions = NewDictionary()
    For Each definitionName In definitions.Keys
        RenderDefinitions.Add definitionName, Trim(UnescapeXml(Render(EscapeXml(CStr(definitions(definitionName))), data)))
    Next
End Function

' コンポーネントの<var>の値を決め、Array(変数, 中のコンポーネントに見せる変数) を返す
' カンマで並べた値のうち、最初に使えるものにする。--名前 は、外側のコンポーネントか<book>にあれば使える
Private Function ResolveVariables(definitions As Object, pathKey As String) As Variant
    Dim variables As Object
    Dim visible As Object
    Dim variableName As Variant
    Dim candidate As Variant
    Dim value As String

    If m_variablesChange Or Not m_resolvedVariables.Exists(pathKey) Then
        Set variables = NewDictionary()
        Set visible = NewDictionary()
        For Each variableName In m_visibleVariables.Keys
            visible(variableName) = m_visibleVariables(variableName)
        Next
        For Each variableName In definitions.Keys
            For Each candidate In Split(definitions(variableName), ",")
                value = Trim(candidate)
                If m_visibleVariables.Exists(value) Then
                    value = m_visibleVariables(value)
                    Exit For
                End If
                If Left(value, 2) <> "--" Then Exit For
            Next
            variables(variableName) = value
            visible(variableName) = value
        Next
        m_resolvedVariables(pathKey) = Array(variables, visible)
    End If
    ResolveVariables = m_resolvedVariables(pathKey)
End Function

' <book>の<head>の<class>を読む（書き方の誤りは、ブックを作るときにログに残す）
Private Sub ReadBookClasses(classNodes As Object)
    Dim node As Object
    Dim className As String

    For Each node In classNodes
        className = node.getAttribute("name") & ""
        If className <> "" And Not m_bookClasses.Exists(className) Then m_bookClasses.Add className, Trim(node.getAttribute("value") & "")
    Next
End Sub

' コンポーネントの中のclass属性を<head>の<class>と<var>で、rule属性とcondition属性を<head>の<rule>と<condition>の名前で置き換える
' 中で使ったコンポーネントの結果（目印に置き換えてある）は、置き換えずにそのまま戻す
Private Function ApplyScope(text As String, classes As Object, variables As Object, rules As Object, conditions As Object, outputs As Collection) As String
    Dim fragment As Object
    Dim element As Object
    Dim node As Object
    Dim parts() As String
    Dim partCount As Long
    Dim ruleName As String

    Set fragment = Common.ParseXml("<scope>" & text & "</scope>", True)
    If fragment.parseError.errorCode <> 0 Then
        Err.Raise ERROR_TEMPLATE, , "値を埋め込んだ後のXMLを読めません（" & Trim(Replace(fragment.parseError.reason, vbCrLf, "")) & "）"
    End If

    For Each element In fragment.selectNodes("//*[@class]")
        element.setAttribute "class", ExpandScopedClasses(element.getAttribute("class") & "", classes, variables)
    Next
    For Each element In fragment.selectNodes("//*[@rule]")
        ruleName = element.getAttribute("rule") & ""
        If rules.Exists(ruleName) Then element.setAttribute "rule", rules(ruleName)
    Next
    For Each element In fragment.selectNodes("//*[@condition]")
        ruleName = element.getAttribute("condition") & ""
        If conditions.Exists(ruleName) Then element.setAttribute "condition", conditions(ruleName)
    Next

    ReDim parts(15)
    For Each node In fragment.documentElement.childNodes
        AddPart parts, partCount, node.xml
    Next
    ApplyScope = RestoreOutputs(JoinParts(parts, partCount), outputs)
End Function

' 目印（OUTPUT_START・番号・OUTPUT_END）を、取っておいた出力に戻す
' 目印ごとにReplaceすると出力全体を何度も探すので、目印の始まりで1回だけ区切り、かけらを順につなぎ直す
Private Function RestoreOutputs(text As String, outputs As Collection) As String
    Dim outputTexts() As String
    Dim output As Variant
    Dim pieces As Variant
    Dim parts() As String
    Dim partCount As Long
    Dim index As Long
    Dim closePosition As Long

    If outputs.Count = 0 Then
        RestoreOutputs = text
        Exit Function
    End If

    ' Collectionは番号で取り出すと遅くなることがあるので、先に VBA の配列に移す
    ReDim outputTexts(1 To outputs.Count)
    index = 1
    For Each output In outputs
        outputTexts(index) = output
        index = index + 1
    Next

    ' 区切った2つ目からのかけらは、必ず「番号」「OUTPUT_END」「次の目印までの文字」になる
    pieces = Split(text, ChrW(OUTPUT_START))
    ReDim parts(UBound(pieces) * 2)
    AddPart parts, partCount, CStr(pieces(0))
    For index = 1 To UBound(pieces)
        closePosition = InStr(pieces(index), ChrW(OUTPUT_END))
        AddPart parts, partCount, outputTexts(CLng(Left(pieces(index), closePosition - 1)))
        AddPart parts, partCount, Mid(pieces(index), closePosition + 1)
    Next
    RestoreOutputs = JoinParts(parts, partCount)
End Function

' クラス名を1つずつ置き換える。コンポーネントの<class>を<book>の<class>より優先する
' コンポーネントに<var>があるときは、<book>のクラスも中身に置き換えて、その中の変数にもコンポーネントの値を使う
Private Function ExpandScopedClasses(classText As String, classes As Object, variables As Object) As String
    Dim className As Variant
    Dim expanded As String
    Dim piece As Variant
    Dim result As String

    For Each className In Split(classText, " ")
        If className <> "" Then
            If classes.Exists(className) Then
                expanded = classes(className)
            ElseIf variables.Count > 0 And m_bookClasses.Exists(className) Then
                expanded = m_bookClasses(className)
            Else
                expanded = className
            End If
            For Each piece In Split(expanded, " ")
                If piece <> "" Then result = result & " " & ReplaceScopedVariable(CStr(piece), variables)
            Next
        End If
    Next
    ExpandScopedClasses = Trim(result)
End Function

' bg-[--brand] の --brand がコンポーネントの<var>にあれば、その値にする。なければ<book>の<var>を使うので、そのまま返す
Private Function ReplaceScopedVariable(className As String, variables As Object) As String
    Dim openPosition As Long
    Dim variableName As String

    ReplaceScopedVariable = className
    openPosition = InStr(className, "[--")
    If openPosition = 0 Or Right(className, 1) <> "]" Then Exit Function

    variableName = Mid(className, openPosition + 1, Len(className) - openPosition - 1)
    If variables.Exists(variableName) Then
        ReplaceScopedVariable = Left(className, openPosition) & variables(variableName) & "]"
    End If
End Function

' コンポーネントのタグ(<名前-名前 属性="…" />)を、そのファイルの中身に置き換える
' 属性の値が {{ 式 }} だけなら、結果の配列やオブジェクトもそのまま渡す。文字と混ぜたものは、つないだ文字を渡す
' コンポーネントの中で使えるのは、属性で渡した値だけ
Private Function RenderComponent(tagText As String, data As Object, scope As Object) As String
    Dim componentTag As Variant
    Dim componentName As String
    Dim attributeNames As Variant
    Dim attributeValues As Variant
    Dim attributeName As String
    Dim attributeIndex As Long
    Dim values As Object
    Dim attributeText As String
    Dim openTag As String
    Dim separatorPosition As Long
    Dim slotText As String
    Dim savedSlot As String
    Dim componentPath As String

    ' 中身を書いたタグは「タグ・区切りの文字・中身」になっている
    separatorPosition = InStr(tagText, ChrW(SLOT_SEPARATOR))
    If separatorPosition > 0 Then
        openTag = Left(tagText, separatorPosition - 1)
    Else
        openTag = tagText
    End If

    If Not m_componentTags.Exists(openTag) Then m_componentTags.Add openTag, ReadComponentTag(openTag)
    componentTag = m_componentTags(openTag)
    componentName = componentTag(0)
    attributeNames = componentTag(1)
    attributeValues = componentTag(2)
    If Not m_imports.Exists(componentName) Then Err.Raise ERROR_TEMPLATE, , "<" & componentName & ">の{{import}}がありません。"

    Set values = NewDictionary()
    For attributeIndex = 0 To UBound(attributeNames)
        attributeName = attributeNames(attributeIndex)
        attributeText = Trim(attributeValues(attributeIndex))
        If Left(attributeText, 2) = "{{" And Right(attributeText, 2) = "}}" And InStr(3, attributeText, "{{") = 0 Then
            values.Add attributeName, ReadAttribute(Trim(Mid(attributeText, 3, Len(attributeText) - 4)), data, scope, "<" & componentName & ">の" & attributeName, openTag)
        ElseIf InStr(attributeText, "{{") > 0 Then
            values.Add attributeName, RenderAttribute(CStr(attributeValues(attributeIndex)), data, scope)
        Else
            values.Add attributeName, attributeValues(attributeIndex)
        End If
    Next

    ' 中身は、このタグを書いたファイルの値とクラスで、先に置き換えておく
    If separatorPosition > 0 Then
        If TrimWhiteSpace(Mid(tagText, separatorPosition + 1)) <> "" Then slotText = RenderSlot(Mid(tagText, separatorPosition + 1), data, scope)
    End If

    ' 属性に書いたパスは、このタグを書いたファイルが基準
    componentPath = m_imports(componentName)
    savedSlot = m_slotText
    m_slotText = slotText
    RenderComponent = RenderFile(componentPath, values, "component", "<" & componentName & ">の", "が渡されていません。", m_renderingFolder)
    m_slotText = savedSlot
End Function

' コンポーネントの属性に書いた {{ 式 }} の結果を返す。配列とオブジェクトのほかは、YAMLの値と同じように文字にする
Private Function ReadAttribute(expression As String, data As Object, scope As Object, where As String, openTag As String) As Variant
    Dim value As Variant

    If Not EvaluateExpression(expression, data, scope, value) Then
        Common.LogProblem "「" & expression & "」の値がないため、" & where & "には空を渡しました。", openTag
        ReadAttribute = ""
    ElseIf IsObject(value) Then
        Set ReadAttribute = value
    Else
        ReadAttribute = ToText(value)
    End If
End Function

' コンポーネントのタグの中身に、このタグを書いたファイルの値とクラスを埋め込む
' ファイルに<class>などがあるときは、中で使ったコンポーネントの目印も、ここで戻す（m_componentOutputsはこのファイルのもの）
Private Function RenderSlot(text As String, data As Object, scope As Object) As String
    Dim kinds() As Long
    Dim texts() As String
    Dim tokenCount As Long
    Dim rendered As String
    Dim classes As Object
    Dim variables As Object
    Dim rules As Object
    Dim conditions As Object

    tokenCount = Tokenize(text, kinds, texts)
    rendered = RenderRange(kinds, texts, 0, tokenCount, data, scope)
    If Not IsEmpty(m_fileScope) Then
        ' VBA の配列の中身はそのままでは Object の引数に渡せないので、変数に入れてから渡す
        Set classes = m_fileScope(0)
        Set variables = m_fileScope(1)
        Set rules = m_fileScope(2)
        Set conditions = m_fileScope(3)
        rendered = ApplyScope(rendered, classes, variables, rules, conditions, m_componentOutputs)
    End If
    RenderSlot = rendered
End Function

' コンポーネントの属性の {{ }} に値を埋め込む。XMLには書き出さず、値として渡すので、エスケープはしない
Private Function RenderAttribute(text As String, data As Object, scope As Object) As String
    Dim kinds() As Long
    Dim texts() As String
    Dim tokenCount As Long
    Dim index As Long
    Dim result As String

    TokenizeText text, kinds, texts, tokenCount
    For index = 0 To tokenCount - 1
        Select Case kinds(index)
            Case TOKEN_TEXT
                result = result & texts(index)
            Case TOKEN_VARIABLE
                result = result & LookupText(texts(index), data, scope)
            Case Else
                Err.Raise ERROR_TEMPLATE, , "コンポーネントの属性に{{#if}}、{{#each}}、{{const}}は書けません: " & text
        End Select
    Next
    RenderAttribute = result
End Function

' コンポーネントのタグを読み、Array(タグの名前, 属性の名前の配列, 属性の値の配列) を返す
Private Function ReadComponentTag(tagText As String) As Variant
    Dim tag As Object
    Dim attributeList As Object
    Dim attributeNames As Variant
    Dim attributeValues As Variant
    Dim index As Long

    Set tag = Common.ParseXml(tagText)
    If tag.parseError.errorCode <> 0 Then Err.Raise ERROR_TEMPLATE, , "コンポーネントのタグを読めません: " & tagText

    Set attributeList = tag.documentElement.Attributes
    attributeNames = Array()
    attributeValues = Array()
    If attributeList.Length > 0 Then
        ReDim attributeNames(attributeList.Length - 1)
        ReDim attributeValues(attributeList.Length - 1)
    End If
    For index = 0 To attributeList.Length - 1
        attributeNames(index) = attributeList.Item(index).Name
        attributeValues(index) = attributeList.Item(index).Value
    Next

    ReadComponentTag = Array(tag.documentElement.nodeName, attributeNames, attributeValues)
End Function

' 前後の空白・タブ・改行を取り除く
Private Function TrimWhiteSpace(text As String) As String
    Dim first As Long
    Dim last As Long

    first = 1
    last = Len(text)
    Do While first <= last
        If InStr(WHITE_SPACE, Mid(text, first, 1)) = 0 Then Exit Do
        first = first + 1
    Loop
    Do While last >= first
        If InStr(WHITE_SPACE, Mid(text, last, 1)) = 0 Then Exit Do
        last = last - 1
    Loop
    TrimWhiteSpace = Mid(text, first, last - first + 1)
End Function

' ---------------------------------------------------------------- YAML

' YAMLを読み、キーと値のDictionaryを返す
' 値は、文字、配列（Collection）、「キー: 値」のまとまり（Dictionary）のどれか。字下げの深さで入れ子にする
Private Function ParseYaml(text As String) As Object
    m_yamlLines = Split(Replace(text, vbCr, ""), vbLf)
    m_yamlIndex = 0
    m_yamlStarted = False
    m_itemLine = -1
    Set ParseYaml = ReadMapping(0)
End Function

' 次の値の行を探し、字下げの深さと中身を返す。なければFalseを返す
' 空行とコメントだけの行は読み飛ばす。次に読む行（m_yamlIndex）は、見つけた行にする
Private Function PeekLine(indent As Long, content As String) As Boolean
    Dim lineText As String

    Do While m_yamlIndex <= UBound(m_yamlLines)
        If m_yamlIndex = m_itemLine Then
            ' 「- キー: 値」の行は、「- 」の後ろからを読む
            indent = m_itemIndent
            content = m_itemContent
            PeekLine = True
            Exit Function
        End If
        lineText = RemoveComment(CStr(m_yamlLines(m_yamlIndex)))
        content = TrimWhiteSpace(lineText)
        If lineText = "---" Then
            ' 文書の始まりの印。読むのは1つ目の文書だけなので、2つ目の印はエラーにする
            If m_yamlStarted Then RaiseYamlError m_yamlIndex, "「---」は最初に1回だけ書けます。"
            m_yamlStarted = True
        ElseIf content <> "" Then
            m_yamlStarted = True
            indent = Len(lineText) - Len(LTrim(lineText))
            ' 字下げにはタブを使えない（値の中のタブは、そのまま値になる）
            If Mid(lineText, indent + 1, 1) = vbTab Then RaiseYamlError m_yamlIndex, "字下げにタブは使えません。"
            PeekLine = True
            Exit Function
        End If
        m_yamlIndex = m_yamlIndex + 1
    Loop
End Function

' indent の深さに並んだ「キー: 値」を読む。浅い行が来たら終わる
Private Function ReadMapping(indent As Long) As Object
    Dim map As Object
    Dim lineIndent As Long
    Dim content As String
    Dim keyLine As Long
    Dim key As String
    Dim value As String

    Set map = NewDictionary()
    Do While PeekLine(lineIndent, content)
        If lineIndent < indent Then Exit Do
        keyLine = m_yamlIndex
        If lineIndent > indent Then RaiseYamlError keyLine, "字下げが不正です。"
        If content = "-" Or Left(content, 2) = "- " Then RaiseYamlError keyLine, "配列の上に「キー:」がありません。"
        If Left(content, 1) = "-" Then RaiseYamlError keyLine, "配列の「-」の後ろには半角スペースが必要です。"

        If SplitKeyValue(content, key, value, keyLine) Then
            If map.Exists(key) Then RaiseYamlError keyLine, "キー「" & key & "」が2回あります。"
            If IsBlockStart(content, value) Then value = ReadBlockValue(m_yamlLines, keyLine, indent)
            m_yamlIndex = keyLine + 1
            map.Add key, value
        Else
            ' 値を書いていないキーは、下の行に配列かまとまりが続く
            If map.Exists(key) Then RaiseYamlError keyLine, "キー「" & key & "」が2回あります。"
            m_yamlIndex = keyLine + 1
            map.Add key, ReadNested(indent)
        End If
    Loop
    Set ReadMapping = map
End Function

' 値を書いていない「キー:」の下を読む。「- 」が続けば配列、深く字下げした「キー: 値」が続けばまとまり
' 何も続かないときは、一番上のキーなら空の配列、それより深いキーなら空の文字にする
Private Function ReadNested(indent As Long) As Variant
    Dim lineIndent As Long
    Dim content As String

    If PeekLine(lineIndent, content) Then
        If (content = "-" Or Left(content, 2) = "- ") And lineIndent >= indent Then
            ' 配列は、キーと同じ深さから書いてもよい
            Set ReadNested = ReadSequence(lineIndent)
            Exit Function
        ElseIf lineIndent > indent Then
            Set ReadNested = ReadMapping(lineIndent)
            Exit Function
        End If
    End If

    If indent = 0 Then
        Set ReadNested = New Collection
    Else
        ReadNested = ""
    End If
End Function

' indent の深さに並んだ「- 」の項目を読む。浅い行か、同じ深さの「キー: 値」（外側の続き）が来たら終わる
Private Function ReadSequence(indent As Long) As Collection
    Dim list As Collection
    Dim lineIndent As Long
    Dim content As String
    Dim itemLine As Long
    Dim itemContent As String

    Set list = New Collection
    Do While PeekLine(lineIndent, content)
        If lineIndent < indent Then Exit Do
        itemLine = m_yamlIndex
        If lineIndent > indent Then RaiseYamlError itemLine, "字下げが不正です。"
        If Not (content = "-" Or Left(content, 2) = "- ") Then
            If Left(content, 1) = "-" Then RaiseYamlError itemLine, "配列の「-」の後ろには半角スペースが必要です。"
            Exit Do
        End If

        itemContent = TrimWhiteSpace(Mid(content, 2))
        m_yamlIndex = itemLine + 1
        If itemContent = "" Then
            ' 「-」だけの行は、下に深く字下げした「キー: 値」があれば、それを項目にする
            If PeekLine(lineIndent, content) And lineIndent > indent Then
                list.Add ReadMapping(lineIndent)
            Else
                list.Add NewDictionary()
            End If
        ElseIf IsScalarItem(itemContent) Then
            ' 「- りんご」のような、キーのない項目
            list.Add ReadQuoted(itemContent)
        Else
            ' 「- キー: 値」は、「- 」の後ろからを項目のまとまりの最初の行として読む
            m_itemLine = itemLine
            m_itemIndent = lineIndent + Len(content) - Len(itemContent)
            m_itemContent = itemContent
            m_yamlIndex = itemLine
            list.Add ReadMapping(m_itemIndent)
        End If
    Loop
    Set ReadSequence = list
End Function

' 「キー: |-」の行か（引用符で囲んだ "|-" は、ただの文字）
Private Function IsBlockStart(content As String, value As String) As Boolean
    IsBlockStart = (value = "|-" And Right(content, 2) = "|-")
End Function

' 「キー: |-」の次の行から、キーより深く字下げした行を読み、改行でつないだ値を返す。lineIndex は読んだ最後の行にする
' 字下げの深さは最初の空でない行で決まり、それより浅い行で値は終わる。最後の空行は取り除く（|- の決まり）
' 値の中の # はコメントにしない
Private Function ReadBlockValue(lines As Variant, lineIndex As Long, keyIndent As Long) As String
    Dim lineText As String
    Dim indent As Long
    Dim blockIndent As Long
    Dim blankLines As String
    Dim result As String

    Do While lineIndex < UBound(lines)
        lineText = CStr(lines(lineIndex + 1))
        indent = Len(lineText) - Len(LTrim(lineText))
        If Trim(lineText) = "" Then
            ' 空行は、後ろに値の行が続いたときだけ足す
            blankLines = blankLines & vbLf
        Else
            If blockIndent = 0 Then
                If indent <= keyIndent Then Exit Do
                blockIndent = indent
            ElseIf indent < blockIndent Then
                Exit Do
            Else
                result = result & vbLf
            End If
            result = result & blankLines & Mid(lineText, blockIndent + 1)
            blankLines = ""
        End If
        lineIndex = lineIndex + 1
    Loop
    ReadBlockValue = result
End Function

' 「キー: 値」をキーと値に分ける。値の前後の引用符は外す
' 「:」の後ろに何も書いていなければFalseを返す（引用符で囲んだ空の値 "" はTrue）
Private Function SplitKeyValue(content As String, key As String, value As String, lineIndex As Long) As Boolean
    Dim colonPosition As Long

    ' 「:」の後ろは空白か行末でなければならない（10:30 のような値と区別する）
    colonPosition = InStr(content & " ", ": ")
    If colonPosition <= 1 Then RaiseYamlError lineIndex, "「キー: 値」の形になっていません。"

    ' 前後のスペースとタブは取り除く。残したいときは引用符で囲む
    key = TrimWhiteSpace(Left(content, colonPosition - 1))
    value = TrimWhiteSpace(Mid(content, colonPosition + 1))
    SplitKeyValue = (value <> "")
    value = ReadQuoted(value)
End Function

' 「- 」の後ろが、キーのない値か（「キー: 値」の形でないか、引用符で始まる）
Private Function IsScalarItem(content As String) As Boolean
    If content = "" Then Exit Function
    IsScalarItem = (InStr(content & " ", ": ") = 0 Or Left(content, 1) = """" Or Left(content, 1) = "'")
End Function

' "…" か '…' で囲んだ値の引用符を外す。囲んでいなければ、そのまま返す
' 囲んでいない TRUE や False は、Excel と同じく真偽値なので、小文字の true・false にそろえる
' 引用符の中は書いたとおりの文字にする。ただし "…" の中の \" だけは " にする（ほかの \ はそのまま）
Private Function ReadQuoted(text As String) As String
    ReadQuoted = text
    If LCase(text) = "true" Or LCase(text) = "false" Then ReadQuoted = LCase(text)
    If Len(text) >= 2 Then
        If Left(text, 1) = """" And Right(text, 1) = """" Then
            ReadQuoted = Replace(Mid(text, 2, Len(text) - 2), "\""", """")
        ElseIf Left(text, 1) = "'" And Right(text, 1) = "'" Then
            ReadQuoted = Mid(text, 2, Len(text) - 2)
        End If
    End If
End Function

' # から行末までのコメントを取り除く。引用符で囲んだ値の中の # と、直前がスペースかタブでない # は残す
' 引用符で囲んだ値は、行の先頭か「: 」「- 」の後ろの引用符から始まる（it's の ' は引用符ではない）
Private Function RemoveComment(lineText As String) As String
    Dim index As Long
    Dim char As String
    Dim quote As String

    index = 1
    Do While index <= Len(lineText)
        char = Mid(lineText, index, 1)
        If quote <> "" Then
            If char = "\" And quote = """" And Mid(lineText, index + 1, 1) = """" Then
                index = index + 1    ' "…" の中の \" は、引用符の終わりではない
            ElseIf char = quote Then
                quote = ""
            End If
        ElseIf char = """" Or char = "'" Then
            If IsValueStart(lineText, index) Then quote = char
        ElseIf char = "#" Then
            If index = 1 Then Exit Do
            If Mid(lineText, index - 1, 1) Like "[ " & vbTab & "]" Then Exit Do
        End If
        index = index + 1
    Loop
    RemoveComment = RTrim(Left(lineText, index - 1))
End Function

' index番目の文字が、キーか値の始まりか（行の先頭、または「: 」「- 」の後ろ）
Private Function IsValueStart(lineText As String, index As Long) As Boolean
    Dim before As String

    before = Left(lineText, index - 1)
    If Trim(before) = "" Then
        IsValueStart = True
    ElseIf Right(before, 1) = " " Then
        before = RTrim(before)
        IsValueStart = (Right(before, 1) = ":" Or Trim(before) = "-")
    End If
End Function

Private Sub RaiseYamlError(lineIndex As Long, message As String)
    Err.Raise ERROR_TEMPLATE, , "YAMLの" & (lineIndex + 1) & "行目: " & message
End Sub

Private Function NewDictionary() As Object
    Set NewDictionary = CreateObject("Scripting.Dictionary")
End Function

' ---------------------------------------------------------------- テンプレート

' 文字列のテンプレートに、文字列のYAMLの値を埋め込んで返す（単体テストで使う）
' ファイルは使わないので、<head>は読まない。コメントは取り除く
' 書き方の誤りはエラーにし、値がないなどの問題はログに残す（ファイルから埋め込むときと同じ）
Public Function RenderText(template As String, yamlText As String) As String
    Dim kinds() As Long
    Dim texts() As String
    Dim tokenCount As Long
    Dim data As Object
    Dim params As Object

    ResetState
    Set data = ParseYaml(yamlText)
    Set params = NewDictionary()
    tokenCount = Tokenize(RemoveComments(template), kinds, texts)
    ReadDeclarations kinds, texts, tokenCount, "", params, m_imports
    CheckParams params, data, "", "がYAMLにありません。", "", ""
    RenderText = RenderRange(kinds, texts, 0, tokenCount, data, NewDictionary())
End Function

' テンプレートを {{…}} の前後で区切り、トークンの並びにしてから埋め込む
Private Function Render(template As String, data As Object) As String
    Dim kinds() As Long
    Dim texts() As String
    Dim tokenCount As Long

    tokenCount = Tokenize(template, kinds, texts)
    Render = RenderRange(kinds, texts, 0, tokenCount, data, NewDictionary())
End Function

' テンプレートをトークンに分け、トークンの数を返す
' kinds(i)はトークンの種類、texts(i)は文字列・名前・{{#each}}や{{#if}}の後ろの部分
Private Function Tokenize(template As String, kinds() As Long, texts() As String) As Long
    Dim position As Long
    Dim tagStart As Long
    Dim tagEnd As Long
    Dim tokenCount As Long
    Dim tagKind As Long
    Dim tagText As String

    ' コンポーネントのタグの属性には {{ }} が入るので、先にタグごと1つのトークンにする（中身を書いたタグは、中身も入れる）
    position = 1
    Do While FindComponentTag(template, position, tagStart, tagEnd, tagKind, tagText)
        TokenizeText Mid(template, position, tagStart - position), kinds, texts, tokenCount
        AddToken kinds, texts, tokenCount, tagKind, tagText
        position = tagEnd + 1
    Loop
    TokenizeText Mid(template, position), kinds, texts, tokenCount

    Tokenize = tokenCount
End Function

' 文字列を {{…}} の前後で区切り、トークンを足していく
Private Sub TokenizeText(text As String, kinds() As Long, texts() As String, tokenCount As Long)
    Dim position As Long
    Dim openPosition As Long
    Dim closePosition As Long
    Dim nextOpen As Long
    Dim kind As Long
    Dim tagText As String

    position = 1
    Do
        openPosition = InStr(position, text, "{{")
        If openPosition = 0 Then openPosition = Len(text) + 1
        If openPosition > position Then AddToken kinds, texts, tokenCount, TOKEN_TEXT, Mid(text, position, openPosition - position)
        If openPosition > Len(text) Then Exit Do

        closePosition = FindBracketEnd(text, openPosition)
        If closePosition > 0 Then
            If Mid(text, closePosition - 1, 1) <> "}" Then closePosition = 0
        End If
        ' カッコや引用符を閉じていないときは、最初の }} までを読み、どこが悪いかを式の誤りとして知らせる
        If closePosition = 0 Then
            closePosition = InStr(openPosition, text, "}}") + 1
            nextOpen = InStr(openPosition + 2, text, "{{")
            If closePosition = 1 Or (nextOpen > 0 And nextOpen < closePosition) Then Err.Raise ERROR_TEMPLATE, , "テンプレートの「{{」に対応する「}}」がありません: " & Mid(text, openPosition, 32)
        End If

        ClassifyTag TrimWhiteSpace(Mid(text, openPosition + 2, closePosition - openPosition - 3)), kind, tagText
        AddToken kinds, texts, tokenCount, kind, tagText
        position = closePosition + 1
    Loop
End Sub

' startPositionから後ろで、名前にハイフンが入ったタグ(<名前-名前 … />)か<slot />を探す。コメントの中は探さない
' 見つけたものの種類を tagKind に、トークンの文字を tagText に入れる
' 中身を書いたタグ(<名前-名前 …>中身</名前-名前>)は、tagEnd を閉じるタグの最後にし、tagText を「<名前-名前 … />・区切りの文字・中身」にする
Private Function FindComponentTag(text As String, startPosition As Long, tagStart As Long, tagEnd As Long, tagKind As Long, tagText As String) As Boolean
    Dim position As Long
    Dim nameEnd As Long
    Dim tagName As String
    Dim closeStart As Long

    position = InStr(startPosition, text, "<")
    Do While position > 0
        If Mid(text, position, 4) = "<!--" Then
            position = InStr(position, text, "-->")
            If position = 0 Then Exit Function
        Else
            nameEnd = position + 1
            Do While Mid(text, nameEnd, 1) Like "[A-Za-z0-9_-]"
                nameEnd = nameEnd + 1
            Loop
            tagName = Mid(text, position + 1, nameEnd - position - 1)

            If tagName = "slot" Then
                tagEnd = FindTagEnd(text, nameEnd)
                If tagEnd = 0 Then Err.Raise ERROR_TEMPLATE, , "<slotの「>」がありません。"
                If Mid(text, tagEnd - 1, 1) <> "/" Then Err.Raise ERROR_TEMPLATE, , "<slot />の形で書いてください（中には何も書けません）。"
                tagStart = position
                tagKind = TOKEN_SLOT
                tagText = ""
                FindComponentTag = True
                Exit Function
            ElseIf tagName Like "[A-Za-z]*-*" Then
                tagEnd = FindTagEnd(text, nameEnd)
                If tagEnd = 0 Then Err.Raise ERROR_TEMPLATE, , "<" & tagName & "の「>」がありません。"
                tagStart = position
                tagKind = TOKEN_COMPONENT
                If Mid(text, tagEnd - 1, 1) = "/" Then
                    tagText = Mid(text, position, tagEnd - position + 1)
                Else
                    closeStart = FindCloseTag(text, tagName, tagEnd + 1)
                    If closeStart = 0 Then Err.Raise ERROR_TEMPLATE, , "<" & tagName & ">を閉じる</" & tagName & ">がありません。"
                    tagText = Mid(text, position, tagEnd - position) & "/>" & ChrW(SLOT_SEPARATOR) & Mid(text, tagEnd + 1, closeStart - tagEnd - 1)
                    tagEnd = closeStart + Len(tagName) + 2
                End If
                FindComponentTag = True
                Exit Function
            End If
        End If
        position = InStr(position + 1, text, "<")
    Loop
End Function

' startPositionから後ろで、<tagName …>を閉じる</tagName>の位置を返す。中の同じ名前のタグと、コメントの中は飛ばす。なければ0
Private Function FindCloseTag(text As String, tagName As String, startPosition As Long) As Long
    Dim position As Long
    Dim depth As Long
    Dim tagEnd As Long

    position = InStr(startPosition, text, "<")
    Do While position > 0
        If Mid(text, position, 4) = "<!--" Then
            position = InStr(position, text, "-->")
            If position = 0 Then Exit Function
        ElseIf Mid(text, position, Len(tagName) + 3) = "</" & tagName & ">" Then
            If depth = 0 Then
                FindCloseTag = position
                Exit Function
            End If
            depth = depth - 1
        ElseIf Mid(text, position, Len(tagName) + 1) = "<" & tagName And Not Mid(text, position + Len(tagName) + 1, 1) Like "[A-Za-z0-9_-]" Then
            tagEnd = FindTagEnd(text, position + Len(tagName) + 1)
            If tagEnd = 0 Then Exit Function
            If Mid(text, tagEnd - 1, 1) <> "/" Then depth = depth + 1
            position = tagEnd
        End If
        position = InStr(position + 1, text, "<")
    Loop
End Function

' タグを閉じる「>」の位置を返す。属性の値の中の「>」（{{ i > 3 }} など）は飛ばす。なければ0
Private Function FindTagEnd(text As String, startPosition As Long) As Long
    Dim position As Long
    Dim character As String
    Dim quote As String

    For position = startPosition To Len(text)
        character = Mid(text, position, 1)
        If quote <> "" Then
            If character = quote Then quote = ""
        ElseIf character = """" Or character = "'" Then
            quote = character
        ElseIf character = ">" Then
            FindTagEnd = position
            Exit Function
        End If
    Next
End Function

Private Sub AddToken(kinds() As Long, texts() As String, tokenCount As Long, kind As Long, text As String)
    ReDim Preserve kinds(0 To tokenCount)
    ReDim Preserve texts(0 To tokenCount)
    kinds(tokenCount) = kind
    texts(tokenCount) = text
    tokenCount = tokenCount + 1
End Sub

' {{…}} の中身から、トークンの種類を決める
Private Sub ClassifyTag(content As String, kind As Long, text As String)
    Dim keyword As String
    Dim spacePosition As Long
    Dim flatContent As String

    flatContent = FlattenSpaces(content)
    If Left(content, 1) = "#" Then
        ' {{#each …}} と {{#if …}}
        spacePosition = InStr(flatContent, " ")
        If spacePosition = 0 Then spacePosition = Len(content) + 1
        keyword = Mid(content, 2, spacePosition - 2)
        text = TrimWhiteSpace(Mid(content, spacePosition + 1))
        Select Case keyword
            Case "each"
                kind = TOKEN_EACH
            Case "if"
                kind = TOKEN_IF
            Case Else
                Err.Raise ERROR_TEMPLATE, , "{{" & content & "}}は使えません。{{#each …}}か{{#if …}}を使ってください。"
        End Select
        If text = "" Then Err.Raise ERROR_TEMPLATE, , "{{" & content & "}}の後ろに名前を書いてください。"
    ElseIf content = ":else" Then
        kind = TOKEN_ELSE
        text = ""
    ElseIf Left(flatContent, 6) = ":else " Then
        ' {{:else if …}}。text に条件を入れる
        keyword = TrimWhiteSpace(Mid(content, 7))
        If keyword <> "if" And Left(FlattenSpaces(keyword), 3) <> "if " Then
            Err.Raise ERROR_TEMPLATE, , "対応していない書き方です: {{" & content & "}}。{{:else}}か{{:else if …}}を使ってください。"
        End If
        kind = TOKEN_ELSE
        text = TrimWhiteSpace(Mid(keyword, 3))
        If text = "" Then Err.Raise ERROR_TEMPLATE, , "{{" & content & "}}の後ろに条件を書いてください。"
    ElseIf IsStatement(content, "const") Then
        kind = TOKEN_CONST
        text = TrimWhiteSpace(Mid(content, 7))
    ElseIf IsStatement(content, "param") Or IsStatement(content, "import") Then
        kind = TOKEN_DECLARATION
        text = content
    ElseIf Left(content, 1) = "/" Then
        kind = TOKEN_END
        text = TrimWhiteSpace(Mid(content, 2))
    ElseIf Left(content, 1) = ":" Then
        Err.Raise ERROR_TEMPLATE, , "対応していない書き方です: {{" & content & "}}"
    Else
        kind = TOKEN_VARIABLE
        text = content
    End If
End Sub

' word で始まる {{const 名前 …}}、{{param 名前 …}}、{{import …}} か。YAMLの const などの名前の値を使った式（{{ const == 1 }}、{{ const or a }} など）と区別する
Private Function IsStatement(content As String, word As String) As Boolean
    Dim rest As String

    rest = FlattenSpaces(content)
    If Left(rest, Len(word) + 1) <> word & " " Then Exit Function
    rest = Trim(Mid(rest, Len(word) + 1)) & " "
    If rest Like "and *" Or rest Like "or *" Then
        ' 後ろに値がなければ式ではない（{{const or = 1}} や {{param or}}）。使えない名前として中止する
        rest = Trim(Mid(rest, InStr(rest, " ")))
        IsStatement = (rest = "" Or Left(rest, 1) Like "[:?=]")
    Else
        IsStatement = IsNameCharacter(Left(rest, 1)) Or (word = "import" And Left(rest, 1) Like "['""]")
    End If
End Function

' 改行とタブを、半角スペースに置き換える。文字の数は変わらない
Private Function FlattenSpaces(text As String) As String
    FlattenSpaces = Replace(Replace(Replace(text, vbTab, " "), vbCr, " "), vbLf, " ")
End Function

' 文字を配列に足していく。& で何度もつなぐと、つなぐたびに全体を作り直して遅くなるため
' parts は ReDim parts(15) のように、先に大きさを決めておく
' 中で使ったコンポーネントの結果と<slot />の中身を足す
' 今のファイルにスコープのクラスがあるときは、それを付けないように目印に置き換えておく（ApplyScopeで戻す）
Private Sub AddOutput(parts() As String, partCount As Long, text As String)
    If m_componentOutputs Is Nothing Then
        AddPart parts, partCount, text
    Else
        m_componentOutputs.Add text
        AddPart parts, partCount, ChrW(OUTPUT_START) & m_componentOutputs.Count & ChrW(OUTPUT_END)
    End If
End Sub

Private Sub AddPart(parts() As String, partCount As Long, ByVal text As String)
    If partCount > UBound(parts) Then ReDim Preserve parts(partCount * 2)
    parts(partCount) = text
    partCount = partCount + 1
End Sub

' AddPartで足した文字を、1回でつなぐ
Private Function JoinParts(parts() As String, partCount As Long) As String
    If partCount = 0 Then Exit Function
    ReDim Preserve parts(partCount - 1)
    JoinParts = Join(parts, "")
End Function

' first番目からlast番目の手前までのトークンを埋め込む
Private Function RenderRange(kinds() As Long, texts() As String, first As Long, last As Long, data As Object, scope As Object) As String
    Dim parts() As String
    Dim partCount As Long
    Dim position As Long
    Dim elsePosition As Long
    Dim endPosition As Long
    Dim constNames As Collection
    Dim constName As Variant

    Set constNames = New Collection
    ReDim parts(15)
    position = first
    Do While position < last
        Select Case kinds(position)
            Case TOKEN_TEXT
                AddPart parts, partCount, texts(position)
                position = position + 1

            Case TOKEN_VARIABLE
                AddPart parts, partCount, EscapeXml(LookupText(texts(position), data, scope))
                position = position + 1

            Case TOKEN_CONST
                constNames.Add AddConst(texts(position), data, scope)
                position = position + 1

            Case TOKEN_EACH
                FindBlockEnd kinds, texts, position, last, elsePosition, endPosition
                If elsePosition >= 0 Then Err.Raise ERROR_TEMPLATE, , "{{#each " & texts(position) & "}}の中に{{:else}}や{{:else if …}}は書けません。"
                AddPart parts, partCount, RenderEach(texts(position), kinds, texts, position + 1, endPosition, data, scope)
                position = endPosition + 1

            Case TOKEN_IF
                FindBlockEnd kinds, texts, position, last, elsePosition, endPosition
                AddPart parts, partCount, RenderIf(kinds, texts, position, endPosition, data, scope)
                position = endPosition + 1

            Case TOKEN_COMPONENT
                AddOutput parts, partCount, RenderComponent(texts(position), data, scope)
                position = position + 1

            Case TOKEN_SLOT
                AddOutput parts, partCount, m_slotText
                position = position + 1

            Case TOKEN_DECLARATION
                Err.Raise ERROR_TEMPLATE, , "{{" & texts(position) & "}}は、<book>か<component>のすぐ中の、一番初めに書いてください。"

            Case TOKEN_ELSE
                Err.Raise ERROR_TEMPLATE, , "{{:else}}か{{:else if …}}に対応する{{#if …}}がありません。"

            Case TOKEN_END
                Err.Raise ERROR_TEMPLATE, , "{{/" & texts(position) & "}}に対応する{{#" & texts(position) & " …}}がありません。"
        End Select
    Loop

    ' {{const}}の名前は、書いたブロックの外では使えないようにする
    For Each constName In constNames
        scope.Remove constName
    Next
    RenderRange = JoinParts(parts, partCount)
End Function

' {{const 名前 = 式}} の値を計算してscopeに足し、名前を返す
Private Function AddConst(text As String, data As Object, scope As Object) As String
    Dim equalPosition As Long
    Dim constName As String
    Dim expression As String
    Dim value As Variant

    equalPosition = InStr(text & "=", "=")
    constName = TrimWhiteSpace(Left(text, equalPosition - 1))
    expression = TrimWhiteSpace(Mid(text, equalPosition + 1))
    If Not IsNewName(constName) Or expression = "" Then
        Err.Raise ERROR_TEMPLATE, , "{{const " & text & "}}は、{{const 名前 = 式}}の形で書いてください。"
    End If
    If scope.Exists(constName) Then
        Err.Raise ERROR_TEMPLATE, , "{{const " & text & "}}の名前「" & constName & "」は、もう使っています。"
    End If

    If Not ResolveValue(expression, data, scope, value) Then
        If Not EvaluateExpression(expression, data, scope, value) Then
            Common.LogProblem "「" & expression & "」の値がないため、{{const " & text & "}}は空にしました。", ""
            value = ""
        End If
    End If
    If IsObject(value) Then Set scope(constName) = value Else scope(constName) = value
    AddConst = constName
End Function

' m_position の [ か { から、閉じるカッコまでを読む。[値, 値] は配列（Collection）に、{キー: 値} はまとまり（Dictionary）にする
Private Function ParseLiteral(data As Object, scope As Object) As Object
    Dim closePosition As Long
    Dim list As Collection
    Dim map As Object
    Dim key As String

    m_position = m_position + 1
    If Mid(m_expression, m_position - 1, 1) = "[" Then
        Set list = New Collection
        Do Until IsLiteralEnd("]")
            list.Add ParseLiteralValue(data, scope)
            ReadLiteralComma "]"
        Loop
        Set ParseLiteral = list
    Else
        Set map = NewDictionary()
        Do Until IsLiteralEnd("}")
            closePosition = InStr(m_position, m_expression, ":")
            If closePosition = 0 Then RaiseLiteralError "「キー: 値」の形で書いてください。"
            key = TrimWhiteSpace(Mid(m_expression, m_position, closePosition - m_position))
            If Not IsNewName(key) Then RaiseLiteralError "「キー: 値」の形で書いてください。"
            If map.Exists(key) Then RaiseLiteralError "キー「" & key & "」が2回あります。"
            m_position = closePosition + 1
            map.Add key, ParseLiteralValue(data, scope)
            ReadLiteralComma "}"
        Loop
        Set ParseLiteral = map
    End If
End Function

' 配列かまとまりの中の値を1つ、式として計算する。計算できない値と、値がない名前は、そこだけを空にする
Private Function ParseLiteralValue(data As Object, scope As Object) As Variant
    Dim startPosition As Long
    Dim savedFailed As Boolean
    Dim text As String
    Dim value As Variant

    SkipSpaces
    If InStr(",]}", Mid(m_expression, m_position, 1)) > 0 Then RaiseLiteralError "値が足りません。"
    startPosition = m_position
    savedFailed = m_calculationFailed
    m_calculationFailed = False
    AssignValue value, ParseConditional(data, scope)
    text = TrimWhiteSpace(Mid(m_expression, startPosition, m_position - startPosition))

    If m_calculationFailed Then
        ParseLiteralValue = ""
    ElseIf IsObject(value) Then
        Set ParseLiteralValue = value
    ElseIf IsEmpty(value) Then
        ParseLiteralValue = ""
        If m_skipDepth = 0 Then Common.LogProblem "「" & text & "」の値がないため、空にしました。", ""
    ElseIf text Like "[-0-9]*" And IsNumeric(text) Then
        ' 数だけのときは、YAMLの値と同じように、007 や 1.50 を書いたとおりに残す
        ParseLiteralValue = text
    Else
        ParseLiteralValue = value
    End If
    m_calculationFailed = savedFailed
End Function

' 配列かまとまりの終わりか。終わりなら、閉じるカッコの後ろへ進む
Private Function IsLiteralEnd(closing As String) As Boolean
    SkipSpaces
    If m_position > Len(m_expression) Then RaiseLiteralError "「" & closing & "」が足りません。"
    IsLiteralEnd = (Mid(m_expression, m_position, 1) = closing)
    If IsLiteralEnd Then m_position = m_position + 1
End Function

' 値の後ろの「,」を読む。最後の値の後ろの「,」は、あってもなくてもよい
Private Sub ReadLiteralComma(closing As String)
    SkipSpaces
    Select Case Mid(m_expression, m_position, 1)
        Case ","
            m_position = m_position + 1
        Case closing, ""
        Case Else
            RaiseLiteralError "値と値の間に「,」が足りません。"
    End Select
End Sub

' 長い配列でもどこが悪いか分かるように、読んでいた所の文字を入れる
Private Sub RaiseLiteralError(message As String)
    Dim near As String

    near = Mid(m_expression, m_position, 20)
    If near = "" Then near = Right(m_expression, 20)
    Err.Raise ERROR_TEMPLATE, , "配列かオブジェクトの「" & near & "」の所: " & message
End Sub

' {{#if}} から {{/if}} までのうち、条件が最初に合ったところだけを出す
' {{:else if …}} は何個でも書ける。{{:else}} は条件なしで合う
Private Function RenderIf(kinds() As Long, texts() As String, openPosition As Long, endPosition As Long, data As Object, scope As Object) As String
    Dim branchPosition As Long
    Dim nextPosition As Long
    Dim position As Long
    Dim depth As Long
    Dim matched As Boolean

    branchPosition = openPosition
    Do While branchPosition < endPosition
        ' 次の {{:else}} か {{:else if …}} を探す（入れ子の中のものは飛ばす）
        nextPosition = endPosition
        depth = 0
        For position = branchPosition + 1 To endPosition - 1
            Select Case kinds(position)
                Case TOKEN_EACH, TOKEN_IF
                    depth = depth + 1
                Case TOKEN_END
                    depth = depth - 1
                Case TOKEN_ELSE
                    If depth = 0 Then
                        nextPosition = position
                        Exit For
                    End If
            End Select
        Next

        If kinds(branchPosition) = TOKEN_ELSE And texts(branchPosition) = "" Then
            matched = True
        Else
            matched = IsTruthy(texts(branchPosition), data, scope)
        End If
        If matched Then
            RenderIf = RenderRange(kinds, texts, branchPosition + 1, nextPosition, data, scope)
            Exit Function
        End If

        branchPosition = nextPosition
    Loop
End Function

' openPosition番目の{{#each}}か{{#if}}に対応する、{{:else}}と{{/…}}の位置を探す
' 入れ子になった{{#…}}{{/…}}は数えて読み飛ばす。{{:else}}がなければelsePositionは-1
Private Sub FindBlockEnd(kinds() As Long, texts() As String, openPosition As Long, last As Long, elsePosition As Long, endPosition As Long)
    Dim keyword As String
    Dim depth As Long
    Dim position As Long
    Dim plainElseFound As Boolean

    If kinds(openPosition) = TOKEN_EACH Then keyword = "each" Else keyword = "if"
    elsePosition = -1

    For position = openPosition + 1 To last - 1
        Select Case kinds(position)
            Case TOKEN_EACH, TOKEN_IF
                depth = depth + 1
            Case TOKEN_ELSE
                ' elsePosition は最初の {{:else}} か {{:else if …}}
                If depth = 0 Then
                    If plainElseFound Then Err.Raise ERROR_TEMPLATE, , "{{#" & keyword & " " & texts(openPosition) & "}}の中で、{{:else}}の後ろに{{:else}}か{{:else if …}}があります。{{:else}}は最後に書いてください。"
                    If elsePosition < 0 Then elsePosition = position
                    If texts(position) = "" Then plainElseFound = True
                End If
            Case TOKEN_END
                If depth = 0 Then
                    If texts(position) <> keyword Then
                        Err.Raise ERROR_TEMPLATE, , "{{#" & keyword & " " & texts(openPosition) & "}}を閉じるタグが{{/" & texts(position) & "}}になっています。"
                    End If
                    endPosition = position
                    Exit Sub
                End If
                depth = depth - 1
        End Select
    Next

    Err.Raise ERROR_TEMPLATE, , "{{#" & keyword & " " & texts(openPosition) & "}}に対応する{{/" & keyword & "}}がありません。"
End Sub

' {{#each 配列 as 名前, 番号の名前}} の中身を、配列の件数だけ出力する。配列の代わりに数を書くと、1からその数までの配列として扱う
Private Function RenderEach(header As String, kinds() As Long, texts() As String, first As Long, last As Long, data As Object, scope As Object) As String
    Dim listName As String
    Dim itemName As String
    Dim indexName As String
    Dim list As Variant
    Dim item As Variant
    Dim index As Long
    Dim parts() As String
    Dim partCount As Long

    ReadEachHeader header, listName, itemName, indexName

    ' 名前として見つからないときは、10 や 10 - items.length のような式として計算する
    If Not ResolveValue(listName, data, scope, list) Then
        If Not EvaluateExpression(listName, data, scope, list) Then
            Common.LogProblem "「" & listName & "」の値がないため、{{#each}}の中は出力しません。", ""
            Exit Function
        End If
        If m_calculationFailed Then Exit Function
    End If
    If IsWholeNumber(list) Then
        If RoundNumber(list) > MAX_COUNT Then
            Common.LogProblem "「" & listName & "」は " & RoundNumber(list) & " で、Excelの行の数を超えるため、{{#each}}の中は出力しません。", ""
            Exit Function
        End If
        Set list = CountUp(CLng(list))
    End If
    If TypeName(list) <> "Collection" Then
        Common.LogProblem "「" & listName & "」は配列でも整数でもないため、{{#each}}の中は出力しません。", ""
        Exit Function
    End If

    ' 外側の{{#each}}と同じ名前にすると、外側の値を戻す処理が要るので使えないことにする
    If scope.Exists(itemName) Or scope.Exists(indexName) Or itemName = indexName Then
        Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}の名前が、外側の名前と重なっています。"
    End If

    ReDim parts(15)
    For Each item In list
        If IsObject(item) Then Set scope(itemName) = item Else scope(itemName) = item
        If indexName <> "" Then scope(indexName) = CStr(index)
        AddPart parts, partCount, RenderRange(kinds, texts, first, last, data, scope)
        index = index + 1
    Next

    ' この{{#each}}の外では、付けた名前を使えないようにする
    If scope.Exists(itemName) Then scope.Remove itemName
    If scope.Exists(indexName) Then scope.Remove indexName
    RenderEach = JoinParts(parts, partCount)
End Function

Private Function IsWholeNumber(value As Variant) As Boolean
    If IsObject(value) Then Exit Function
    If IsNumber(value) Then IsWholeNumber = (RoundNumber(value) = Fix(RoundNumber(value)))
End Function

' 1からcountまでの番号の配列を返す。countが0以下なら空の配列
Private Function CountUp(count As Long) As Collection
    Dim numbers As Collection
    Dim number As Long

    Set numbers = New Collection
    For number = 1 To count
        numbers.Add CStr(number)
    Next
    Set CountUp = numbers
End Function

' 「配列 as 名前」または「配列 as 名前, 番号の名前」を分ける
Private Sub ReadEachHeader(header As String, listName As String, itemName As String, indexName As String)
    Dim asPosition As Long
    Dim names As String
    Dim commaPosition As Long

    asPosition = InStrRev(FlattenSpaces(header), " as ")    ' 配列の中の文字に「 as 」があってもよいように、後ろから探す
    If asPosition = 0 Then Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}は、{{#each 配列 as 名前}}の形で書いてください。"

    listName = TrimWhiteSpace(Left(header, asPosition - 1))
    names = TrimWhiteSpace(Mid(header, asPosition + 4))
    commaPosition = InStr(names, ",")
    If commaPosition = 0 Then
        itemName = names
        indexName = ""
    Else
        itemName = TrimWhiteSpace(Left(names, commaPosition - 1))
        indexName = TrimWhiteSpace(Mid(names, commaPosition + 1))
        If indexName = "" Then Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}の「,」の後ろに、番号の名前を書いてください。"
    End If

    If listName = "" Or Not IsNewName(itemName) Or (indexName <> "" And Not IsNewName(indexName)) Then
        Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}は、{{#each 配列 as 名前}}の形で書いてください。"
    End If
End Sub

' {{名前}} に入れる文字列を返す。見つからなければログに残して空文字を返す
Private Function LookupText(path As String, data As Object, scope As Object) As String
    Dim value As Variant

    If Not EvaluateExpression(path, data, scope, value) Then
        Common.LogProblem "「" & path & "」の値がないため、空にしました。", ""
    ElseIf IsObject(value) Then
        Common.LogProblem "「" & path & "」は配列かオブジェクトなので、そのままは書けません。", ""
    Else
        LookupText = ToText(value)
    End If
End Function

' {{#if 名前}} の条件が成り立つか。値がない・空・空の配列・false のときは成り立たない
Private Function IsTruthy(path As String, data As Object, scope As Object) As Boolean
    Dim value As Variant

    If Not EvaluateExpression(path, data, scope, value) Then Exit Function

    IsTruthy = IsTruthyValue(value)
End Function

' 「名前」または「名前.キー」（「名前.キー.キー」のように何段でもよい）の値をvalueに入れる。見つかればTrueを返す
' 名前は、{{#each}}で付けた名前を先に探し、なければ一番上から探す
Private Function ResolveValue(path As String, data As Object, scope As Object, value As Variant) As Boolean
    Dim names As Variant

    ' true と false は、YAML に書いた true や false と同じ値にする
    If path = "true" Or path = "false" Then
        value = path
        ResolveValue = True
        Exit Function
    End If

    names = Split(ReplaceIndexes(path, data, scope), ".")
    If UBound(names) < 0 Then Exit Function
    If scope.Exists(names(0)) Then
        ResolveValue = FollowKeys(scope(names(0)), names, 1, value)
    ElseIf data.Exists(names(0)) Then
        ResolveValue = FollowKeys(data(names(0)), names, 1, value)
    End If
End Function

' items[0] や row[key] の [ ] を、「.」と番号かキーに直す。前にタブを付けて、「.」で書いたキーと区別する。直せないときは、空の文字を返す
Private Function ReplaceIndexes(path As String, data As Object, scope As Object) As String
    Dim result As String
    Dim openPosition As Long
    Dim closePosition As Long
    Dim itemNumber As String

    result = path
    If InStr(path, "[") > 0 And Not IsPlainName(path) Then Exit Function
    openPosition = InStr(result, "[")
    Do While openPosition > 0
        closePosition = FindBracketEnd(result, openPosition)
        If closePosition = 0 Then Exit Function
        itemNumber = ReadIndex(Trim(Mid(result, openPosition + 1, closePosition - openPosition - 1)), data, scope)
        If itemNumber = "" Then Exit Function
        result = Left(result, openPosition - 1) & "." & vbTab & itemNumber & Mid(result, closePosition + 1)
        openPosition = InStr(result, "[")
    Loop
    ReplaceIndexes = result
End Function

' [ ] の中の式を計算し、番号かキーを文字で返す。値がないときは、空の文字を返す
' 式の途中で呼ばれることもあるので、読んでいる途中の式を後で戻す
Private Function ReadIndex(expression As String, data As Object, scope As Object) As String
    Dim value As Variant
    Dim savedExpression As String
    Dim savedPosition As Long
    Dim savedFailed As Boolean

    If expression = "" Then Exit Function
    savedExpression = m_expression
    savedPosition = m_position
    savedFailed = m_calculationFailed
    If EvaluateExpression(expression, data, scope, value) Then
        If Not IsObject(value) Then ReadIndex = Replace(Replace(ToText(value), ".", ChrW(KEY_DOT)), "[", ChrW(KEY_BRACKET))
    End If
    m_expression = savedExpression
    m_position = savedPosition
    m_calculationFailed = savedFailed
End Function

' openPosition の [ か { に対応する、閉じるカッコの位置を返す。'…' と "…" の中のカッコは数えない。なければ0
Private Function FindBracketEnd(text As String, openPosition As Long) As Long
    Dim position As Long
    Dim depth As Long
    Dim character As String
    Dim quote As String
    Dim opening As String
    Dim closing As String

    opening = Mid(text, openPosition, 1)
    If opening = "[" Then closing = "]" Else closing = "}"
    For position = openPosition To Len(text)
        character = Mid(text, position, 1)
        If quote <> "" Then
            If character = quote Then quote = ""
        ElseIf character = """" Or character = "'" Then
            quote = character
        ElseIf character = opening Then
            depth = depth + 1
        ElseIf character = closing Then
            depth = depth - 1
            If depth = 0 Then
                FindBracketEnd = position
                Exit Function
            End If
        End If
    Next
End Function

' source から、names の index 番目からのキーを1つずつたどり、値を value に入れる。最後の .length は配列の件数
' 1つ深くなるごとに呼び直すのは、値の入れ物を使い回さないため（オブジェクトが入った入れ物に文字を入れると、オブジェクトの側に入ってしまう）
Private Function FollowKeys(source As Variant, names As Variant, index As Long, value As Variant) As Boolean
    Dim key As String

    If index > UBound(names) Then
        AssignValue value, source
        FollowKeys = True
    ElseIf TypeName(source) = "Dictionary" Then
        key = names(index)
        If Left(key, 1) = vbTab Then key = Replace(Replace(Mid(key, 2), ChrW(KEY_DOT), "."), ChrW(KEY_BRACKET), "[")
        If source.Exists(key) Then FollowKeys = FollowKeys(source(key), names, index + 1, value)
    ElseIf TypeName(source) = "Collection" And names(index) = "length" And index = UBound(names) Then
        value = CStr(source.Count)
        FollowKeys = True
    ElseIf TypeName(source) = "Collection" And names(index) Like vbTab & "#*" And Not names(index) Like "?*[!0-9]*" Then
        ' 配列の番号は0から、Collection の番号は1から
        If Val(Mid(names(index), 2)) < source.Count Then FollowKeys = FollowKeys(source(CLng(Mid(names(index), 2)) + 1), names, index + 1, value)
    End If
End Function

' ---- 式 ----
' {{ }} の中と {{#if }} の後ろに書ける式を計算する
'   計算: + - * / %（% は余り。* / % を先に計算する）
'   比べる: == != > >= < <=（< は &lt; と書く。左右を入れ替えて > で書いてもよい）
'   かつ・または: and or（and を or より先に計算する。左側で結果が決まれば、右側は計算しない）
'   数字、"文字"、'文字'、名前、名前[番号]、名前[キー]、[配列]、{オブジェクト}、( )、dates(…)、group(…)
' 名前だけのときは、値をそのまま返す。計算できない所か、書き方の誤りがあれば、式の全体を空の文字にしてログに残す
' 値がないときは、False を返す（{{ 名前 }} のほか、{{ 条件 ? 名前 : 名前 }} で選んだ名前の値がないときも同じ）
Private Function EvaluateExpression(expression As String, data As Object, scope As Object, value As Variant) As Boolean
    Dim result As Variant

    On Error GoTo Failed
    If IsPlainName(expression) Then
        EvaluateExpression = ResolveValue(expression, data, scope, value)
        Exit Function
    End If

    m_expression = UnescapeXml(expression)
    m_position = 1
    m_calculationFailed = False
    m_skipDepth = 0

    AssignValue result, ParseConditional(data, scope)
    SkipSpaces
    If m_position <= Len(m_expression) Then RaiseExpressionError "「" & Mid(m_expression, m_position) & "」の書き方が分かりません。"

    EvaluateExpression = True
    If m_calculationFailed Then
        value = ""
    ElseIf IsObject(result) Then
        Set value = result
    Else
        value = result
        EvaluateExpression = Not IsEmpty(result)
    End If
    Exit Function

Failed:
    ' 1つの式の中の誤りでは、ブック全体を中止しない
    Common.LogProblem Err.Description, expression
    m_calculationFailed = True
    m_skipDepth = 0
    value = ""
    EvaluateExpression = True
End Function

' dates(開始日, 終了日): 開始日から終了日までの日付（2027-01-01 の形）の配列を返す。日付として読めなければ、空の配列を返す
' text は、ログに書く関数の文字
Private Function ListDates(days As Variant, text As String) As Collection
    Dim index As Long
    Dim day As Long
    Dim period As String

    Set ListDates = New Collection
    For index = 0 To 1
        If Not IsDate(days(index)) Then
            Common.LogProblem "日付として読めないため、" & text & "は空にしました: " & days(index), ""
            Exit Function
        End If
    Next

    ' 同じ期間なら、前に作った配列をそのまま返す
    period = days(0) & " " & days(1)
    If m_dateLists.Exists(period) Then
        Set ListDates = m_dateLists(period)
        Exit Function
    End If

    For day = Int(CDate(days(0))) To Int(CDate(days(1)))
        ListDates.Add Format(CDate(day), "yyyy-mm-dd")
    Next
    m_dateLists.Add period, ListDates
End Function

' group(配列, 'キー'): キーの値が同じ項目をまとめ、key（その値）と items（項目の配列）を持つグループの配列を返す
' グループも項目も、配列に出てきた順。キーのない項目は、key が空のグループにまとめる
Private Function GroupItems(list As Variant, key As String, text As String) As Collection
    Dim item As Variant
    Dim value As Variant
    Dim groups As Object
    Dim group As Object
    Dim source As Collection
    Dim cacheKey As String

    Set GroupItems = New Collection
    If TypeName(list) <> "Collection" Then
        Common.LogProblem "配列ではないため、" & text & "は空にしました。", ""
        Exit Function
    End If

    ' 同じ配列を同じキーでまとめたことがあれば、そのときの結果をそのまま返す（配列の中身は、途中で変わらない）
    Set source = list
    cacheKey = ObjPtr(source) & " " & key
    If m_groupLists.Exists(cacheKey) Then
        Set GroupItems = m_groupLists(cacheKey)(1)
        Exit Function
    End If

    Set groups = NewDictionary()
    For Each item In list
        value = ""
        FollowKeys item, Split(key, "."), 0, value
        value = ToText(value)
        If Not groups.Exists(value) Then
            Set group = NewDictionary()
            group.Add "key", value
            group.Add "items", New Collection
            groups.Add value, group
            GroupItems.Add group
        End If
        groups(value)("items").Add item
    Next
    m_groupLists.Add cacheKey, Array(source, GroupItems)
End Function

Private Function IsPlainName(expression As String) As Boolean
    If expression = "" Then Exit Function
    If Left(expression, 1) Like "[[{0-9]" Then Exit Function
    IsPlainName = (FindNameEnd(expression, 1, "") > Len(expression))
End Function

' {{const}}、{{param}}、{{#each}} で付ける名前と、オブジェクトのキーに使えるか
Private Function IsNewName(newName As String) As Boolean
    IsNewName = IsPlainName(newName) And Not newName Like "*[.,[{}]*" And InStr(" true false and or ", " " & newName & " ") = 0
End Function

' startPosition から始まる名前の、次の文字の位置を返す。items[i + 1] の [ ] は、中の計算も名前に入れる
' stopCharacters は、名前の終わりにする文字
Private Function FindNameEnd(text As String, startPosition As Long, stopCharacters As String) As Long
    Dim position As Long
    Dim closePosition As Long
    Dim character As String

    position = startPosition
    Do While position <= Len(text)
        character = Mid(text, position, 1)
        If character = "[" Then
            closePosition = FindBracketEnd(text, position)
            If closePosition = 0 Then Exit Do
            position = closePosition
        ElseIf character = "]" Or Not IsNameCharacter(character) Or InStr(stopCharacters, character) > 0 Then
            Exit Do
        End If
        position = position + 1
    Loop
    FindNameEnd = position
End Function

Private Function IsNameCharacter(character As String) As Boolean
    IsNameCharacter = Not (character Like "[-+*/%()=!<>""'&?:" & WHITE_SPACE & "]")
End Function

' 条件 ? a : b: 条件が成り立てば a、成り立たなければ b。使わない方は読むだけにする
Private Function ParseConditional(data As Object, scope As Object) As Variant
    Dim condition As Variant
    Dim firstValue As Variant
    Dim secondValue As Variant
    Dim useFirst As Boolean

    AssignValue condition, ParseOr(data, scope)
    If ReadSign("?") = "" Then
        If IsObject(condition) Then Set ParseConditional = condition Else ParseConditional = condition
        Exit Function
    End If
    useFirst = IsTruthyValue(condition)

    If Not useFirst Then m_skipDepth = m_skipDepth + 1
    AssignValue firstValue, ParseConditional(data, scope)
    If Not useFirst Then m_skipDepth = m_skipDepth - 1

    If ReadSign(":") = "" Then RaiseExpressionError "「?」の後ろに「:」が足りません。"

    If useFirst Then m_skipDepth = m_skipDepth + 1
    AssignValue secondValue, ParseConditional(data, scope)
    If useFirst Then
        m_skipDepth = m_skipDepth - 1
        If IsObject(firstValue) Then Set ParseConditional = firstValue Else ParseConditional = firstValue
    Else
        If IsObject(secondValue) Then Set ParseConditional = secondValue Else ParseConditional = secondValue
    End If
End Function

' a or b: どちらかが成り立てば true
Private Function ParseOr(data As Object, scope As Object) As Variant
    Dim value As Variant
    Dim isMet As Boolean

    AssignValue value, ParseAnd(data, scope)
    If Not ReadLogicalWord("or") Then
        If IsObject(value) Then Set ParseOr = value Else ParseOr = value
        Exit Function
    End If

    isMet = IsTruthyValue(value)
    Do
        If isMet Then
            ' 左側で true に決まったので、右側は読むだけにする
            m_skipDepth = m_skipDepth + 1
            ParseAnd data, scope
            m_skipDepth = m_skipDepth - 1
        Else
            isMet = IsTruthyValue(ParseAnd(data, scope))
        End If
    Loop While ReadLogicalWord("or")
    ParseOr = isMet
End Function

' a and b: 両方が成り立てば true
Private Function ParseAnd(data As Object, scope As Object) As Variant
    Dim value As Variant
    Dim isMet As Boolean

    AssignValue value, ParseComparison(data, scope)
    If Not ReadLogicalWord("and") Then
        If IsObject(value) Then Set ParseAnd = value Else ParseAnd = value
        Exit Function
    End If

    isMet = IsTruthyValue(value)
    Do
        If Not isMet Then
            ' 左側で false に決まったので、右側は読むだけにする
            m_skipDepth = m_skipDepth + 1
            ParseComparison data, scope
            m_skipDepth = m_skipDepth - 1
        Else
            isMet = IsTruthyValue(ParseComparison(data, scope))
        End If
    Loop While ReadLogicalWord("and")
    ParseAnd = isMet
End Function

' 今の位置に and / or があれば読み進めて True を返す
Private Function ReadLogicalWord(word As String) As Boolean
    Dim nextCharacter As String

    SkipSpaces
    nextCharacter = Mid(m_expression, m_position + Len(word), 1)
    If nextCharacter <> "" And IsNameCharacter(nextCharacter) Then Exit Function
    If Mid(m_expression, m_position, Len(word)) = word Then
        m_position = m_position + Len(word)
        ReadLogicalWord = True
    End If
End Function

' 値が成り立つか。空・空の配列・false は成り立たない。{{#if}} と and / or と ? : のどれも、これで決める
Private Function IsTruthyValue(value As Variant) As Boolean
    If TypeName(value) = "Collection" Then
        IsTruthyValue = (value.Count > 0)
    ElseIf IsObject(value) Then
        IsTruthyValue = True
    ElseIf VarType(value) = vbBoolean Then
        IsTruthyValue = value
    Else
        Select Case LCase(Trim(ToText(value)))
            Case "", "false"
            Case Else
                IsTruthyValue = True
        End Select
    End If
End Function

Private Function ParseComparison(data As Object, scope As Object) As Variant
    Dim leftValue As Variant
    Dim sign As String

    AssignValue leftValue, ParseSum(data, scope)
    SkipSpaces
    sign = Mid(m_expression, m_position, 2)
    Select Case sign
        Case "==", "!=", "<=", ">="
            m_position = m_position + 2
        Case Else
            sign = Mid(m_expression, m_position, 1)
            Select Case sign
                Case "<", ">"
                    m_position = m_position + 1
                Case Else
                    If IsObject(leftValue) Then Set ParseComparison = leftValue Else ParseComparison = leftValue
                    Exit Function
            End Select
    End Select
    ParseComparison = CompareValues(leftValue, sign, ParseSum(data, scope))
End Function

Private Function ParseSum(data As Object, scope As Object) As Variant
    Dim value As Variant
    Dim result As Variant
    Dim sign As String

    AssignValue value, ParseProduct(data, scope)
    sign = ReadSign("+-")
    If sign = "" Then
        If IsObject(value) Then Set ParseSum = value Else ParseSum = value
        Exit Function
    End If

    result = CalculateValues(value, sign, ParseProduct(data, scope))
    sign = ReadSign("+-")
    Do While sign <> ""
        result = CalculateValues(result, sign, ParseProduct(data, scope))
        sign = ReadSign("+-")
    Loop
    ParseSum = result
End Function

' * / % は + - より先に計算する
Private Function ParseProduct(data As Object, scope As Object) As Variant
    Dim value As Variant
    Dim result As Variant
    Dim sign As String

    AssignValue value, ParseTerm(data, scope)
    sign = ReadSign("*/%")
    If sign = "" Then
        If IsObject(value) Then Set ParseProduct = value Else ParseProduct = value
        Exit Function
    End If

    result = CalculateValues(value, sign, ParseTerm(data, scope))
    sign = ReadSign("*/%")
    Do While sign <> ""
        result = CalculateValues(result, sign, ParseTerm(data, scope))
        sign = ReadSign("*/%")
    Loop
    ParseProduct = result
End Function

Private Function ParseTerm(data As Object, scope As Object) As Variant
    Dim character As String
    Dim startPosition As Long
    Dim closePosition As Long
    Dim path As String
    Dim value As Variant
    Dim list As Collection

    SkipSpaces
    character = Mid(m_expression, m_position, 1)
    startPosition = m_position

    If character = "(" Then
        m_position = m_position + 1
        AssignValue value, ParseConditional(data, scope)
        If IsObject(value) Then Set ParseTerm = value Else ParseTerm = value
        SkipSpaces
        If Mid(m_expression, m_position, 1) <> ")" Then RaiseExpressionError "「)」が足りません。"
        m_position = m_position + 1
    ElseIf character = "-" Then
        m_position = m_position + 1
        ParseTerm = CalculateValues(0, "-", ParseTerm(data, scope))
    ElseIf character = """" Or character = "'" Then
        closePosition = InStr(m_position + 1, m_expression, character)
        If closePosition = 0 Then RaiseExpressionError "文字を閉じる " & character & " がありません。"
        ParseTerm = Mid(m_expression, m_position + 1, closePosition - m_position - 1)
        m_position = closePosition + 1
    ElseIf character Like "[0-9]" Then
        Do While Mid(m_expression, m_position, 1) Like "[0-9.]"
            m_position = m_position + 1
        Loop
        path = Mid(m_expression, startPosition, m_position - startPosition)
        If path Like "*.*.*" Then RaiseExpressionError "「" & path & "」は、数として読めません。文字は、'…' で囲んでください。"
        ParseTerm = Val(path)
    ElseIf character = "[" Or character = "{" Then
        Set ParseTerm = ParseLiteral(data, scope)
    ElseIf FindNameEnd(m_expression, m_position, ",{}") > m_position Then
        ' [a, b] や {c: a} の中では、「,」や「}」も名前の終わり
        m_position = FindNameEnd(m_expression, m_position, ",{}")
        path = Mid(m_expression, startPosition, m_position - startPosition)

        ' 名前のすぐ後ろに ( があれば関数。値の名前に ( は使えないので、同じ名前の値があってもぶつからない
        If (path = "dates" Or path = "group") And Mid(m_expression, m_position, 1) = "(" Then
            Set list = ParseFunction(path, data, scope)
            If Not Mid(m_expression, m_position, 1) Like "[[.]" Then
                Set ParseTerm = list
                Exit Function
            End If
            ' dates(…).length や dates(…)[0] のように続くときは、名前と同じようにたどる
            startPosition = m_position
            m_position = FindNameEnd(m_expression, m_position, ",{}")
            If m_skipDepth > 0 Then Exit Function
            path = ReplaceIndexes(path & Mid(m_expression, startPosition, m_position - startPosition), data, scope)
            If path = "" Then Exit Function
            If FollowKeys(list, Split(path, "."), 1, value) Then
                If IsObject(value) Then Set ParseTerm = value Else ParseTerm = value
            End If
            Exit Function
        End If

        ' 値がない名前は Empty を返す。計算と比べるときは、空の文字として扱う。使わない側では、[ ] の中の計算もしない
        If m_skipDepth > 0 Then Exit Function
        If ResolveValue(path, data, scope, value) Then
            If IsObject(value) Then Set ParseTerm = value Else ParseTerm = value
        End If
    ElseIf character = "" Then
        RaiseExpressionError "最後に値が足りません。"
    Else
        RaiseExpressionError "「" & Mid(m_expression, m_position) & "」の書き方が分かりません。"
    End If
End Function

' 関数の名前の後ろの ( から ) までを読み、結果の配列を返す。引数にも式を書ける
Private Function ParseFunction(functionName As String, data As Object, scope As Object) As Collection
    Dim startPosition As Long
    Dim isClosed As Boolean
    Dim firstValue As Variant
    Dim secondValue As Variant
    Dim text As String
    Dim form As String

    startPosition = m_position - Len(functionName)
    If functionName = "dates" Then form = "dates(開始日, 終了日)" Else form = "group(配列, 'キー')"

    m_position = m_position + 1
    AssignValue firstValue, ParseConditional(data, scope)
    If ReadSign(",") <> "" Then
        AssignValue secondValue, ParseConditional(data, scope)
        isClosed = (ReadSign(")") <> "")
    End If
    If Not isClosed Then RaiseExpressionError form & " の形で書いてください。"

    If m_skipDepth > 0 Or m_calculationFailed Then
        Set ParseFunction = New Collection
        Exit Function
    End If

    text = Mid(m_expression, startPosition, m_position - startPosition)
    If functionName = "dates" Then
        Set ParseFunction = ListDates(Array(ToText(firstValue), ToText(secondValue)), text)
    Else
        If ToText(secondValue) = "" Then RaiseExpressionError form & " の形で書いてください。"
        Set ParseFunction = GroupItems(firstValue, ToText(secondValue), text)
    End If
End Function

Private Function CalculateValues(leftValue As Variant, sign As String, rightValue As Variant) As Variant
    CalculateValues = ""
    If m_calculationFailed Or m_skipDepth > 0 Then Exit Function

    If Not (IsNumber(leftValue) And IsNumber(rightValue)) Then
        m_calculationFailed = True
        Common.LogProblem "式「" & m_expression & "」: 数字でない値があるため、空にしました。", ""
        Exit Function
    End If
    If (sign = "/" Or sign = "%") And CDbl(rightValue) = 0 Then
        m_calculationFailed = True
        Common.LogProblem "式「" & m_expression & "」: 0で割ろうとしたため、空にしました。", ""
        Exit Function
    End If

    Select Case sign
        Case "+"
            CalculateValues = CDbl(leftValue) + CDbl(rightValue)
        Case "-"
            CalculateValues = CDbl(leftValue) - CDbl(rightValue)
        Case "*"
            CalculateValues = CDbl(leftValue) * CDbl(rightValue)
        Case "/"
            CalculateValues = CDbl(leftValue) / CDbl(rightValue)
        Case "%"
            ' 余りの符号は、割られる数に合わせる（-7 % 3 は -1）
            CalculateValues = CDbl(leftValue) - CDbl(rightValue) * Fix(CDbl(leftValue) / CDbl(rightValue))
    End Select
End Function

Private Function CompareValues(leftValue As Variant, sign As String, rightValue As Variant) As Boolean
    Dim difference As Double

    If (IsObject(leftValue) Or IsObject(rightValue)) And m_skipDepth = 0 Then
        Common.LogProblem "式「" & m_expression & "」: 配列かオブジェクトは比べられないため、空として扱いました。", ""
    End If

    If IsNumber(leftValue) And IsNumber(rightValue) Then
        difference = RoundNumber(leftValue) - RoundNumber(rightValue)
    Else
        difference = StrComp(ToText(leftValue), ToText(rightValue), vbBinaryCompare)
    End If

    Select Case sign
        Case "=="
            CompareValues = (difference = 0)
        Case "!="
            CompareValues = (difference <> 0)
        Case "<"
            CompareValues = (difference < 0)
        Case ">"
            CompareValues = (difference > 0)
        Case "<="
            CompareValues = (difference <= 0)
        Case ">="
            CompareValues = (difference >= 0)
    End Select
End Function

' 数を、Excel と同じ15桁にそろえる。そろえないと、0.1 + 0.2 が 0.3 と等しくならない
Private Function RoundNumber(value As Variant) As Double
    RoundNumber = CDbl(CStr(CDbl(value)))
End Function

Private Function IsNumber(value As Variant) As Boolean
    If IsObject(value) Then Exit Function
    If IsEmpty(value) Or VarType(value) = vbBoolean Then Exit Function
    IsNumber = IsNumeric(value)
End Function

Private Function ToText(value As Variant) As String
    If IsObject(value) Then Exit Function
    If VarType(value) = vbBoolean Then
        If value Then ToText = "true" Else ToText = "false"
    Else
        ToText = CStr(value)
    End If
End Function

' 今の位置に、signs のどれか1文字があれば読み進めて返す。なければ空を返す
Private Function ReadSign(signs As String) As String
    Dim sign As String

    SkipSpaces
    If m_position > Len(m_expression) Then Exit Function
    sign = Mid(m_expression, m_position, 1)
    If InStr(signs, sign) = 0 Then Exit Function
    m_position = m_position + 1
    ReadSign = sign
End Function

Private Sub SkipSpaces()
    Do While Mid(m_expression, m_position, 1) Like "[" & WHITE_SPACE & "]"
        m_position = m_position + 1
    Loop
End Sub

Private Sub RaiseExpressionError(message As String)
    Err.Raise ERROR_TEMPLATE, , "式「" & m_expression & "」: " & message
End Sub

' オブジェクトにはSetが必要なので、値かどうかで代入の仕方を変える
Private Sub AssignValue(target As Variant, source As Variant)
    If IsObject(source) Then
        Set target = source
    Else
        target = source
    End If
End Sub

' エスケープした文字を元に戻す
Private Function UnescapeXml(text As String) As String
    UnescapeXml = Replace(Replace(Replace(Replace(Replace(text, _
        "&lt;", "<"), "&gt;", ">"), "&quot;", """"), "&apos;", "'"), "&amp;", "&")
End Function

' XMLで特別な意味を持つ文字をエスケープする
Private Function EscapeXml(text As String) As String
    EscapeXml = Replace(Replace(Replace(Replace(Replace(text, _
        "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), """", "&quot;"), "'", "&apos;")
End Function
