Attribute VB_Name = "YamlTemplate"
Option Explicit

' YAMLのデータを、テンプレートに埋め込む
'
' 対応するYAML（値はすべて文字として読む。字下げは半角スペースだけで、タブを使うと中止する）
'   キー: 値          「: 」（コロンとスペース）で分ける。値の前後のスペースとタブは取り除く
'   キー:             値を書かないキーの下に「- 」を並べるとリスト
'     - キー: 値      キーと値の項目。項目の中にも、リストやまとまりを書ける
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
'   {{リスト.length}}                        リストの件数を入れる
'   {{式}}  {{#if 式}}                        + - * / % と == != > >= < <= で計算する（例: {{番号 + 1}}、{{#if type == "total"}}）
'                                            "文字"、'文字'、数字、( ) も使える。< は &lt; と書く
'                                            and と or でつなげる（例: {{#if qty >= 10 and price >= 1000}}）
'   {{名前.キー}}                            まとまりや、{{#each}}で付けた名前の項目から、キーの値を入れる（{{名前.キー.キー}} のように . はいくつでもつなげる）
'   {{#each リスト as 名前}}…{{/each}}         リストの件数だけ繰り返す
'   {{#each リスト as 名前, 番号}}…{{/each}}   番号(0から)も {{番号}} として使えるようにする
'   {{#if 名前}}…{{:else}}…{{/if}}            値があるかどうかで切り替える（{{:else}}は省略できる）
'   {{#if 式}}…{{:else if 式}}…{{:else}}…{{/if}}   上から順に調べて、最初に合ったところだけを出す
'   {{#each}}と{{#if}}は入れ子にできる（入れ子の{{#each}}には、外側と別の名前を付ける）
'   {{ と }} の内側の前後にはスペースを入れてもよい
'   <名前-名前 属性="…" />                       <head>の<import>で読み込んだコンポーネントの中身に置き換える
'   属性="['文字', 1, true]"                    コンポーネントの<param type="list">に文字で渡すと、リストにする
'   属性="{キー: '文字', キー: 1}"              コンポーネントの<param type="object">に文字で渡すと、まとまりにする
'   コンポーネントの<head>の<class>と<var>と<rule>は、そのコンポーネントの中だけで使う（中で使ったコンポーネントには届かない）
'   パスは、それを書いたファイルが基準。<img src>はその<img>を書いたファイル、<param type="path">の値はその値を書いたファイル（YAMLの値はYAMLのフォルダー）

Private Const ERROR_TEMPLATE As Long = vbObjectError + 2
Private Const TEMPLATE_KEY As String = "template"

' トークンの種類
Private Const TOKEN_TEXT As Long = 0      ' ただの文字列
Private Const TOKEN_VARIABLE As Long = 1  ' {{名前}}
Private Const TOKEN_EACH As Long = 2      ' {{#each …}}
Private Const TOKEN_IF As Long = 3        ' {{#if …}}
Private Const TOKEN_ELSE As Long = 4      ' {{:else}}
Private Const TOKEN_END As Long = 5       ' {{/each}} {{/if}}
Private Const TOKEN_COMPONENT As Long = 6 ' <名前-名前 … />

' 埋め込み中のファイルの<import>（コンポーネントの名前 → ファイルのパス）
Private m_imports As Object
' 埋め込み中のファイルのパス（コンポーネントが自分自身を使っていないかを確かめる）
Private m_renderingPaths As Object
' <book>の<head>の<class>（名前 → 値）。コンポーネントの<var>を、<book>のクラスの中にも使うため
Private m_bookClasses As Object
' <book>の<head>の<var>の名前。コンポーネントの<var default>は、ここにある名前なら<book>の値を使う
Private m_bookVariables As Object
' コンポーネントの<head>の<class>と<var>（ファイルのパス → Array(クラス, 変数)）。ログを1回にするため、読んだものを取っておく
Private m_scopedDefinitions As Object
' <head>に<class>か<var>があるコンポーネントを埋め込んでいる間、中で使ったコンポーネントの結果を取っておく
' 中のコンポーネントにはスコープのクラスを付けないように、目印に置き換えておき、最後に戻す
Private m_componentOutputs As Collection
' 埋め込み中のファイルのフォルダー（末尾は\）。コンポーネントの属性に書いたパスの基準にする
Private m_renderingFolder As String
' コンポーネントの<head>の<rule>（値を埋め込み、名前を「名前@番号」にしたもの）。最後に<book>の<head>に足す
Private m_componentRules As String
' <rule>のあるコンポーネントを使った回数。<rule>の名前を、使うたびに別の名前にするため
Private m_ruleScopeCount As Long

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

' ---------------------------------------------------------------- <param>

' <head>にある<param>と値を照らし合わせ、合わないものをログに残す
' 値がないものは、<param>のvalueを入れる。<param>が1つもなければ何もしない
'   <param name="名前" type="string|number|date|boolean|list|object|path" value="省略したときの値"/>
'   type="path" の値は、値を書いたファイル（YAMLの値はYAMLのフォルダー、valueは<param>を書いたファイル）を基準にした場所にする
'   リストの項目のキーは、<param type="list">の中に<param>で書く
' valuesFolder は値に書いたパスの基準、paramFolder は<param>のvalueに書いたパスの基準（<param>を書いたファイルのフォルダー）
' textAttributes は、コンポーネントの属性に文字で書いた（{{ 名前 }} でない）属性の名前。type="list" ならリストに、type="object" ならまとまりにする
Private Sub CheckParams(paramNodes As Object, data As Object, where As String, missingMessage As String, valuesFolder As String, paramFolder As String, textAttributes As Object)
    If paramNodes.Length > 0 Then CheckValues paramNodes, data, where, missingMessage, valuesFolder, paramFolder, textAttributes
End Sub

' paramNodesとvaluesを照らし合わせる。whereは、ログで場所を示す前置き（例: 「items」の1番目の）
Private Sub CheckValues(paramNodes As Object, values As Object, where As String, missingMessage As String, valuesFolder As String, paramFolder As String, Optional textAttributes As Object)
    Dim paramNode As Object
    Dim names As Object
    Dim paramName As String
    Dim paramType As String
    Dim key As Variant

    Set names = NewDictionary()

    For Each paramNode In paramNodes
        paramName = paramNode.getAttribute("name") & ""
        paramType = paramNode.getAttribute("type") & ""
        If paramType = "" Then paramType = "string"

        If paramName = "" Then
            Common.LogProblem "<param>にはnameを書いてください。", paramNode.xml
        ElseIf names.Exists(paramName) Then
            Common.LogProblem "<param>の「" & paramName & "」が2回あります。", paramNode.xml
        ElseIf InStr(" string number date boolean list object path ", " " & paramType & " ") = 0 Then
            names.Add paramName, True
            Common.LogProblem "<param>の対応していないtypeです: " & paramType, paramNode.xml
        ElseIf values.Exists(paramName) Then
            names.Add paramName, True
            If Not textAttributes Is Nothing Then
                If textAttributes.Exists(paramName) Then
                    If paramType = "list" Then Set values(paramName) = ReadListText(CStr(values(paramName)), where & "「" & paramName & "」")
                    If paramType = "object" Then Set values(paramName) = ReadObjectText(CStr(values(paramName)), where & "「" & paramName & "」")
                End If
            End If
            CheckValue paramNode, paramName, paramType, values(paramName), where, missingMessage, valuesFolder, paramFolder
            If paramType = "path" And Not IsObject(values(paramName)) Then values(paramName) = ResolvePathValue(valuesFolder, CStr(values(paramName)))
        ElseIf paramType <> "list" And Not IsNull(paramNode.getAttribute("value")) Then
            names.Add paramName, True
            values.Add paramName, CStr(paramNode.getAttribute("value"))
            If paramType = "path" Then values(paramName) = ResolvePathValue(paramFolder, CStr(values(paramName)))
        Else
            names.Add paramName, True
            Common.LogProblem where & "「" & paramName & "」" & missingMessage, paramNode.xml
        End If
    Next

    ' YAMLのtemplateは、<param>に書かなくてよい
    For Each key In values.Keys
        If Not names.Exists(key) And Not (where = "" And key = TEMPLATE_KEY) Then
            Common.LogProblem where & "「" & key & "」は、テンプレートの<param>にありません。", ""
        End If
    Next
End Sub

' 1つの値が<param>のtypeに合っているかを確かめる。空の値はどのtypeでもよい
Private Sub CheckValue(paramNode As Object, paramName As String, paramType As String, value As Variant, where As String, missingMessage As String, valuesFolder As String, paramFolder As String)
    Dim item As Variant
    Dim itemNumber As Long
    Dim map As Object

    If paramType = "list" Then
        If TypeName(value) <> "Collection" Then
            Common.LogProblem where & "「" & paramName & "」は、「- キー: 値」のリストで書いてください。", ""
        ElseIf paramNode.selectNodes("param").Length > 0 Then
            ' 中に<param>がないリストは、項目のキーを照らし合わせない
            ' キーのない項目（- 値）があれば、リストの書き方の誤りとしてログに残し、項目は照らし合わせない
            For Each item In value
                itemNumber = itemNumber + 1
                If TypeName(item) <> "Dictionary" Then
                    Common.LogProblem where & "「" & paramName & "」は、「- キー: 値」のリストで書いてください。", ""
                    Exit For
                End If
                Set map = item
                CheckValues paramNode.selectNodes("param"), map, where & "「" & paramName & "」の" & itemNumber & "番目の", missingMessage, valuesFolder, paramFolder
            Next
        End If
    ElseIf paramType = "object" Then
        ' 中に<param>がないまとまりは、キーを照らし合わせない
        If TypeName(value) <> "Dictionary" Then
            Common.LogProblem where & "「" & paramName & "」は、下の行に字下げして「キー: 値」で書いてください。", ""
        ElseIf paramNode.selectNodes("param").Length > 0 Then
            ' CheckValues は Object で受け取るので、Object の変数に入れて渡す
            Set map = value
            CheckValues paramNode.selectNodes("param"), map, where & "「" & paramName & "」の", missingMessage, valuesFolder, paramFolder
        End If
    ElseIf IsObject(value) Then
        Common.LogProblem where & "「" & paramName & "」はリストではなく、「" & paramName & ": 値」と書いてください。", ""
    ElseIf value <> "" Then
        Select Case paramType
            Case "number"
                If Not IsNumeric(value) Then Common.LogProblem where & "「" & paramName & "」は数値で書いてください: " & value, ""
            Case "date"
                If Not IsDate(value) Then Common.LogProblem where & "「" & paramName & "」は日付で書いてください: " & value, ""
            Case "boolean"
                If InStr(" true false ", " " & LCase(value) & " ") = 0 Then
                    Common.LogProblem where & "「" & paramName & "」は true か false で書いてください: " & value, ""
                End If
        End Select
    End If
End Sub

' コンポーネントの属性に文字で書いたリスト（例: ['未着手', 1, true]）を読む（単体テストからも使う）
' 文字は '…' で囲む。数値と true / false は囲まなくてよい。項目は、どれも文字として入れる
' 書き方が違うときは中止する。label は、エラーで場所を示す前置き（例: <status-cell>の「status」）
Public Function ReadListText(text As String, label As String) As Collection
    Dim items As Collection
    Dim body As String
    Dim position As Long
    Dim usage As String

    usage = label & "は ['文字', 1, true] の形で書いてください: " & text
    Set items = New Collection
    body = TrimWhiteSpace(text)
    If Left(body, 1) <> "[" Or Right(body, 1) <> "]" Then Err.Raise ERROR_TEMPLATE, , usage
    body = Mid(body, 2, Len(body) - 2)

    position = SkipBlank(body, 1)
    Do While position <= Len(body)
        items.Add ReadTextValue(body, position, usage)
        position = SkipSeparator(body, position, usage)
    Loop
    Set ReadListText = items
End Function

' コンポーネントの属性に文字で書いたまとまり（例: {name: '本店', floor: 3}）を読む（単体テストからも使う）
' キーは囲まずに書く。値は ReadListText の項目と同じ。値にリストやまとまりは書けない
' 同じキーが2回あるときはログに残し、前の値を使う
' 書き方が違うときは中止する。label は、エラーで場所を示す前置き（例: <shop-card>の「shop」）
Public Function ReadObjectText(text As String, label As String) As Object
    Dim map As Object
    Dim body As String
    Dim position As Long
    Dim colonPosition As Long
    Dim key As String
    Dim value As String
    Dim index As Long
    Dim usage As String

    usage = label & "は {キー: '文字', キー: 1} の形で書いてください: " & text
    Set map = NewDictionary()
    body = TrimWhiteSpace(text)
    If Left(body, 1) <> "{" Or Right(body, 1) <> "}" Then Err.Raise ERROR_TEMPLATE, , usage
    body = Mid(body, 2, Len(body) - 2)

    position = SkipBlank(body, 1)
    Do While position <= Len(body)
        colonPosition = InStr(position, body, ":")
        If colonPosition = 0 Then Err.Raise ERROR_TEMPLATE, , usage
        key = TrimWhiteSpace(Mid(body, position, colonPosition - position))
        If key = "" Then Err.Raise ERROR_TEMPLATE, , usage
        For index = 1 To Len(key)
            If InStr(" " & vbTab & "'"",{}[]", Mid(key, index, 1)) > 0 Then Err.Raise ERROR_TEMPLATE, , usage
        Next

        position = SkipBlank(body, colonPosition + 1)
        If position > Len(body) Then Err.Raise ERROR_TEMPLATE, , usage
        value = ReadTextValue(body, position, usage)
        If map.Exists(key) Then
            Common.LogProblem label & "のキー「" & key & "」が2回あります。後の値は使いません。", text
        Else
            map.Add key, value
        End If
        position = SkipSeparator(body, position, usage)
    Loop
    Set ReadObjectText = map
End Function

' body の position から値を1つ読む。'文字' は囲んだ中を、囲まないときは数値か true / false だけを読む
' position は値の後ろに進める。書き方が違うときは usage を説明にして中止する
Private Function ReadTextValue(body As String, position As Long, usage As String) As String
    Dim endPosition As Long
    Dim word As String

    If Mid(body, position, 1) = "'" Then
        ' 囲んだ中は書いたとおり。中に ' は書けない
        endPosition = InStr(position + 1, body, "'")
        If endPosition = 0 Then Err.Raise ERROR_TEMPLATE, , usage
        ReadTextValue = Mid(body, position + 1, endPosition - position - 1)
        position = endPosition + 1
    Else
        endPosition = InStr(position, body, ",")
        If endPosition = 0 Then endPosition = Len(body) + 1
        word = TrimWhiteSpace(Mid(body, position, endPosition - position))
        If Not IsNumberWord(word) And LCase(word) <> "true" And LCase(word) <> "false" Then Err.Raise ERROR_TEMPLATE, , usage
        ReadTextValue = word
        position = endPosition
    End If
End Function

' 値の後ろの「,」を読み飛ばし、次の値の位置を返す。値の後ろは「,」か終わりで、「,」の後ろには次の値が要る
Private Function SkipSeparator(body As String, ByVal position As Long, usage As String) As Long
    position = SkipBlank(body, position)
    If position <= Len(body) Then
        If Mid(body, position, 1) <> "," Then Err.Raise ERROR_TEMPLATE, , usage
        position = SkipBlank(body, position + 1)
        If position > Len(body) Then Err.Raise ERROR_TEMPLATE, , usage
    End If
    SkipSeparator = position
End Function

' position から、スペースとタブを飛ばした位置を返す
Private Function SkipBlank(text As String, ByVal position As Long) As Long
    Do While position <= Len(text)
        If Mid(text, position, 1) <> " " And Mid(text, position, 1) <> vbTab Then Exit Do
        position = position + 1
    Loop
    SkipBlank = position
End Function

' 12、-3、2.5 のような数値の言葉か
Private Function IsNumberWord(word As String) As Boolean
    Dim digits As String

    digits = word
    If Left(digits, 1) = "-" Then digits = Mid(digits, 2)
    If digits = "" Or digits Like "*[!0-9.]*" Then Exit Function
    IsNumberWord = IsNumeric(digits)
End Function

' <param type="path">の値を、baseFolder を基準にした場所にする。空の値はそのまま返す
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
' valuesFolder は、data に書いたパス（<param type="path">の値）の基準のフォルダー
Private Function RenderTemplateFile(path As String, data As Object, valuesFolder As String) As String
    Set m_renderingPaths = NewDictionary()
    Set m_imports = NewDictionary()
    Set m_bookClasses = NewDictionary()
    Set m_bookVariables = NewDictionary()
    Set m_scopedDefinitions = NewDictionary()
    Set m_componentOutputs = Nothing
    m_componentRules = ""
    m_ruleScopeCount = 0
    RenderTemplateFile = AddComponentRules(RenderFile(path, data, "book", "", "がYAMLにありません。", valuesFolder))
End Function

' コンポーネントの<rule>を、<book>のすぐ後ろに<head>として足す（XmlToBookは<book>の<head>の<rule>を読むため）
' <book>が見つからないときは足さない（XmlToBookが、最上位のタグが<book>でないことを知らせる）
Private Function AddComponentRules(text As String) As String
    Dim position As Long

    AddComponentRules = text
    If m_componentRules = "" Then Exit Function
    position = InStr(text, "<book>")
    If position = 0 Then Exit Function
    position = position + Len("<book>")
    AddComponentRules = Left(text, position - 1) & "<head>" & m_componentRules & "</head>" & Mid(text, position)
End Function

' テンプレートのファイルに値を埋め込む。rootNameは一番外側のタグ（book か component）
' where と missingMessage は、<param>と照らし合わせたときのログの書き方
' コンポーネントは、<component>の<head>を除いた中身に埋め込んで返す
' valuesFolder は、data に書いたパス（<param type="path">の値）の基準のフォルダー
Private Function RenderFile(path As String, data As Object, rootName As String, where As String, missingMessage As String, valuesFolder As String, Optional textAttributes As Object) As String
    Dim text As String
    Dim xml As Object
    Dim node As Object
    Dim savedImports As Object
    Dim savedOutputs As Collection
    Dim classes As Object
    Dim variables As Object
    Dim defaults As Object
    Dim rules As Object
    Dim ruleNodes As Object
    Dim ruleName As String
    Dim variableName As Variant
    Dim hasScope As Boolean
    Dim definitions As Variant
    Dim rendered As String
    Dim fileFolder As String
    Dim savedFolder As String
    Dim imageSource As String
    Dim errorNumber As Long
    Dim errorMessage As String

    On Error GoTo Failed
    If m_renderingPaths.Exists(LCase(path)) Then Err.Raise ERROR_TEMPLATE, , "コンポーネントが自分自身を使っています。"

    fileFolder = Left(path, InStrRev(path, "\"))
    text = Common.ReadUtf8(path)
    ' コンポーネントは中身をXMLから書き出すので、字下げや改行も残しておく
    Set xml = Common.ParseXml(text, True)

    If rootName = "component" Then
        If xml.parseError.errorCode <> 0 Then
            Err.Raise ERROR_TEMPLATE, , "コンポーネントをXMLとして読めません（" & xml.parseError.Line & "行目: " & Trim(Replace(xml.parseError.reason, vbCrLf, "")) & "）"
        End If
        If xml.documentElement.nodeName <> "component" Then Err.Raise ERROR_TEMPLATE, , "コンポーネントのファイルは<component>で囲んでください。"

        ' コンポーネントに書いた画像のパスは、コンポーネントのファイルが基準なので、ここで場所を決めておく
        ' {{ }} で始まるもの（渡されたパス）は、渡した側で場所が決まっているのでそのままにする
        For Each node In xml.selectNodes("//img[@src]")
            imageSource = Trim(node.getAttribute("src"))
            If imageSource <> "" And Left(imageSource, 2) <> "{{" Then node.setAttribute "src", Common.ResolvePath(fileFolder, imageSource)
        Next

        text = ""
        For Each node In xml.documentElement.childNodes
            If node.nodeName <> "head" Then text = text & node.xml
        Next
        ' <head>の前後の改行は要らないので、中身の前後の空白と改行を取り除く
        text = TrimWhiteSpace(RemoveComments(text))

        ' <head>の<class>と<var>は、このコンポーネントの中だけで使う
        If Not m_scopedDefinitions.Exists(LCase(path)) Then
            Set classes = NewDictionary()
            Set variables = NewDictionary()
            Set defaults = NewDictionary()
            Common.ReadHeadDefinitions xml.selectNodes("/component/head/*"), "component", classes, variables, defaults
            ' default で書いた<var>は、<book>に同じ名前があれば<book>の値を使うので、ここでは置き換えない
            For Each variableName In defaults.Keys
                If m_bookVariables.Exists(variableName) Then variables.Remove variableName
            Next
            m_scopedDefinitions.Add LCase(path), Array(classes, variables)
        End If
        definitions = m_scopedDefinitions(LCase(path))
        Set classes = definitions(0)
        Set variables = definitions(1)

        ' <head>の<rule>も、このコンポーネントの中だけで使う。使うたびに「名前@番号」の別の名前にする
        ' 名前がないものやスペースがあるものは、そのまま<book>に足し、XmlToBookでログに残す
        Set rules = NewDictionary()
        Set ruleNodes = xml.selectNodes("/component/head/rule")
        If ruleNodes.Length > 0 Then m_ruleScopeCount = m_ruleScopeCount + 1
        For Each node In ruleNodes
            ruleName = node.getAttribute("name") & ""
            If ruleName <> "" And InStr(ruleName, " ") = 0 Then
                If Not rules.Exists(ruleName) Then rules.Add ruleName, ruleName & "@" & m_ruleScopeCount
                node.setAttribute "name", rules(ruleName)
            End If
        Next
        hasScope = (classes.Count + variables.Count + rules.Count > 0)
    ElseIf xml.parseError.errorCode = 0 Then
        ReadBookClasses xml.selectNodes("/book/head/class")
        ReadBookVariables xml.selectNodes("/book/head/var")
    Else
        Common.LogProblem "テンプレートをXMLとして読めないため、<param>と<import>を読んでいません。", xml.parseError.srcText
    End If

    ' コメントの中の {{ }} を読まないように、埋め込む前にコメントを取り除く
    If rootName <> "component" Then text = RemoveComments(text)

    Set savedImports = m_imports
    Set m_imports = NewDictionary()
    If xml.parseError.errorCode = 0 Then
        CheckParams xml.selectNodes("/" & rootName & "/head/param"), data, where, missingMessage, valuesFolder, fileFolder, textAttributes
        ReadImports xml.selectNodes("/" & rootName & "/head/import"), path
    End If

    Set savedOutputs = m_componentOutputs
    If hasScope Then Set m_componentOutputs = New Collection Else Set m_componentOutputs = Nothing

    m_renderingPaths.Add LCase(path), True
    savedFolder = m_renderingFolder
    m_renderingFolder = fileFolder
    rendered = Render(text, data)
    ' <rule>の中にも値を埋め込む（<option>を{{#each}}で作れるように）
    If rootName = "component" Then
        For Each node In ruleNodes
            m_componentRules = m_componentRules & Render(node.xml & "", data)
        Next
    End If
    m_renderingFolder = savedFolder
    If hasScope Then rendered = ApplyScope(rendered, classes, variables, rules, m_componentOutputs)
    RenderFile = rendered
    m_renderingPaths.Remove LCase(path)

    Set m_componentOutputs = savedOutputs
    Set m_imports = savedImports
    Exit Function

Failed:
    ' どのファイルの誤りかが分かるように、一番内側のファイルの名前を付けて返す
    errorNumber = Err.Number
    errorMessage = Err.Description
    If InStr(errorMessage, "（ファイル: ") = 0 Then errorMessage = errorMessage & "（ファイル: " & path & "）"
    Err.Raise errorNumber, , errorMessage
End Function

' <import name="名前-名前" src="ファイル"/> を読む。srcは、<import>を書いたファイルのフォルダーが基準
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

' <book>の<head>の<var>の名前を読む
' default を書いた誤りはここでログに残す（RunTests で確かめられるように）。ほかの書き方の誤りは、ブックを作るときにログに残す
Private Sub ReadBookVariables(variableNodes As Object)
    Dim node As Object
    Dim variableName As String

    For Each node In variableNodes
        variableName = node.getAttribute("name") & ""
        If Trim(node.getAttribute("value") & "") = "" And Trim(node.getAttribute("default") & "") <> "" Then
            Common.LogProblem "<book>の<var>はvalueで書いてください。", node.xml
        End If
        If variableName <> "" And Trim(node.getAttribute("value") & node.getAttribute("default") & "") <> "" Then
            If Not m_bookVariables.Exists(variableName) Then m_bookVariables.Add variableName, True
        End If
    Next
End Sub

' <book>の<head>の<class>を読む（書き方の誤りは、ブックを作るときにログに残す）
Private Sub ReadBookClasses(classNodes As Object)
    Dim node As Object
    Dim className As String

    For Each node In classNodes
        className = node.getAttribute("name") & ""
        If className <> "" And Not m_bookClasses.Exists(className) Then m_bookClasses.Add className, Trim(node.getAttribute("value") & "")
    Next
End Sub

' コンポーネントの中のclass属性を<head>の<class>と<var>で、rule属性を<head>の<rule>の名前で置き換える
' 中で使ったコンポーネントの結果（目印に置き換えてある）は、置き換えずにそのまま戻す
Private Function ApplyScope(text As String, classes As Object, variables As Object, rules As Object, outputs As Collection) As String
    Dim fragment As Object
    Dim element As Object
    Dim node As Object
    Dim result As String
    Dim index As Long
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

    For Each node In fragment.documentElement.childNodes
        result = result & node.xml
    Next
    For index = 1 To outputs.Count
        result = Replace(result, ChrW(&HE000) & index & ChrW(&HE001), outputs(index))
    Next
    ApplyScope = result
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

Private Sub ReadImports(importNodes As Object, filePath As String)
    Dim node As Object
    Dim componentName As String
    Dim componentPath As String

    For Each node In importNodes
        componentName = node.getAttribute("name") & ""
        If componentName = "" Or node.getAttribute("src") & "" = "" Then
            Err.Raise ERROR_TEMPLATE, , "<import>にはnameとsrcを書いてください: " & node.xml
        End If
        ' ハイフンの入った名前を、組み込みのタグ（<table>など）と区別して、コンポーネントに使う
        If InStr(componentName, "-") = 0 Then Err.Raise ERROR_TEMPLATE, , "<import>のnameには、ハイフン(-)を入れてください: " & componentName
        If m_imports.Exists(componentName) Then Err.Raise ERROR_TEMPLATE, , "<import>の「" & componentName & "」が2回あります。"

        componentPath = Common.ResolvePath(Left(filePath, InStrRev(filePath, "\")), node.getAttribute("src") & "")
        If Not CreateObject("Scripting.FileSystemObject").FileExists(componentPath) Then
            Err.Raise ERROR_TEMPLATE, , "コンポーネントが見つかりません: " & componentPath
        End If
        m_imports.Add componentName, componentPath
    Next
End Sub

' コンポーネントのタグ(<名前-名前 属性="…" />)を、そのファイルの中身に置き換える
' 属性の値は、文字か {{ 名前 }} だけ。{{ 名前 }} なら、リストもそのまま渡す
' コンポーネントの中で使えるのは、属性で渡した値だけ
Private Function RenderComponent(tagText As String, data As Object, scope As Object) As String
    Dim tag As Object
    Dim componentName As String
    Dim values As Object
    Dim attributeNode As Object
    Dim attributeText As String
    Dim valueName As String
    Dim value As Variant
    Dim textAttributes As Object

    Set tag = Common.ParseXml(tagText)
    If tag.parseError.errorCode <> 0 Then Err.Raise ERROR_TEMPLATE, , "コンポーネントのタグを読めません: " & tagText
    componentName = tag.documentElement.nodeName
    If Not m_imports.Exists(componentName) Then Err.Raise ERROR_TEMPLATE, , "<" & componentName & ">の<import>がありません。"

    Set values = NewDictionary()
    Set textAttributes = NewDictionary()
    For Each attributeNode In tag.documentElement.Attributes
        attributeText = Trim(attributeNode.Value)
        If Left(attributeText, 2) = "{{" And Right(attributeText, 2) = "}}" And InStr(3, attributeText, "{{") = 0 Then
            valueName = Trim(Mid(attributeText, 3, Len(attributeText) - 4))
            If ResolveValue(valueName, data, scope, value) Then
                values.Add attributeNode.Name, value
            Else
                Common.LogProblem "「" & valueName & "」の値がないため、<" & componentName & ">の" & attributeNode.Name & "には空を渡しました。", tagText
                values.Add attributeNode.Name, ""
            End If
        ElseIf InStr(attributeText, "{{") > 0 Then
            Err.Raise ERROR_TEMPLATE, , "コンポーネントの属性には、文字か {{ 名前 }} のどちらかだけを書いてください: " & attributeNode.Name & "=""" & attributeNode.Value & """"
        Else
            values.Add attributeNode.Name, attributeNode.Value
            textAttributes.Add attributeNode.Name, True
        End If
    Next

    ' 属性に書いたパスは、このタグを書いたファイルが基準
    RenderComponent = RenderFile(m_imports(componentName), values, "component", "<" & componentName & ">の", "が渡されていません。", m_renderingFolder, textAttributes)
End Function

' 前後の空白・タブ・改行を取り除く
Private Function TrimWhiteSpace(text As String) As String
    Const WHITE_SPACE As String = " " & vbTab & vbCr & vbLf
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
' 値は、文字、リスト（Collection）、「キー: 値」のまとまり（Dictionary）のどれか。字下げの深さで入れ子にする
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
        If content = "-" Or Left(content, 2) = "- " Then RaiseYamlError keyLine, "リストの上に「キー:」がありません。"
        If Left(content, 1) = "-" Then RaiseYamlError keyLine, "リストの「-」の後ろには半角スペースが必要です。"

        If SplitKeyValue(content, key, value, keyLine) Then
            If map.Exists(key) Then RaiseYamlError keyLine, "キー「" & key & "」が2回あります。"
            If IsBlockStart(content, value) Then value = ReadBlockValue(m_yamlLines, keyLine, indent)
            m_yamlIndex = keyLine + 1
            map.Add key, value
        Else
            ' 値を書いていないキーは、下の行にリストかまとまりが続く
            If map.Exists(key) Then RaiseYamlError keyLine, "キー「" & key & "」が2回あります。"
            m_yamlIndex = keyLine + 1
            map.Add key, ReadNested(indent)
        End If
    Loop
    Set ReadMapping = map
End Function

' 値を書いていない「キー:」の下を読む。「- 」が続けばリスト、深く字下げした「キー: 値」が続けばまとまり
' 何も続かないときは、一番上のキーなら空のリスト、それより深いキーなら空の文字にする
Private Function ReadNested(indent As Long) As Variant
    Dim lineIndent As Long
    Dim content As String

    If PeekLine(lineIndent, content) Then
        If (content = "-" Or Left(content, 2) = "- ") And lineIndent >= indent Then
            ' リストは、キーと同じ深さから書いてもよい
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
            If Left(content, 1) = "-" Then RaiseYamlError itemLine, "リストの「-」の後ろには半角スペースが必要です。"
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
' 引用符の中は書いたとおりの文字にする。ただし "…" の中の \" だけは " にする（ほかの \ はそのまま）
Private Function ReadQuoted(text As String) As String
    ReadQuoted = text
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
' ファイルは使わないので、<head>の<param>、<import>、<class>、<var>は読まない。コメントは取り除く
' 書き方の誤りはエラーにし、値がないなどの問題はログに残す（ファイルから埋め込むときと同じ）
Public Function RenderText(template As String, yamlText As String) As String
    Set m_renderingPaths = NewDictionary()
    Set m_imports = NewDictionary()
    Set m_bookClasses = NewDictionary()
    Set m_bookVariables = NewDictionary()
    Set m_scopedDefinitions = NewDictionary()
    Set m_componentOutputs = Nothing
    m_renderingFolder = ""
    RenderText = Render(RemoveComments(template), ParseYaml(yamlText))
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

    ' コンポーネントのタグの属性には {{ }} が入るので、先にタグごと1つのトークンにする
    position = 1
    Do While FindComponentTag(template, position, tagStart, tagEnd)
        TokenizeText Mid(template, position, tagStart - position), kinds, texts, tokenCount
        AddToken kinds, texts, tokenCount, TOKEN_COMPONENT, Mid(template, tagStart, tagEnd - tagStart + 1)
        position = tagEnd + 1
    Loop
    TokenizeText Mid(template, position), kinds, texts, tokenCount

    Tokenize = tokenCount
End Function

' 文字列を {{…}} の前後で区切り、トークンを足していく
Private Sub TokenizeText(text As String, kinds() As Long, texts() As String, tokenCount As Long)
    Dim pieces As Variant
    Dim index As Long
    Dim closePosition As Long
    Dim kind As Long
    Dim tagText As String

    If text = "" Then Exit Sub

    ' 「{{」で区切ると、2つ目からのかけらは必ず「タグの中身}}後ろの文字列」になる
    pieces = Split(text, "{{")
    If pieces(0) <> "" Then AddToken kinds, texts, tokenCount, TOKEN_TEXT, CStr(pieces(0))

    For index = 1 To UBound(pieces)
        closePosition = InStr(pieces(index), "}}")
        If closePosition = 0 Then Err.Raise ERROR_TEMPLATE, , "テンプレートの「{{」に対応する「}}」がありません: {{" & Left(pieces(index), 30)

        ClassifyTag Trim(Left(pieces(index), closePosition - 1)), kind, tagText
        AddToken kinds, texts, tokenCount, kind, tagText
        If closePosition + 2 <= Len(pieces(index)) Then
            AddToken kinds, texts, tokenCount, TOKEN_TEXT, Mid(pieces(index), closePosition + 2)
        End If
    Next
End Sub

' startPositionから後ろで、名前にハイフンが入ったタグ(<名前-名前 … />)を探す。コメントの中は探さない
Private Function FindComponentTag(text As String, startPosition As Long, tagStart As Long, tagEnd As Long) As Boolean
    Dim position As Long
    Dim nameEnd As Long
    Dim tagName As String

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

            If tagName Like "[A-Za-z]*-*" Then
                tagEnd = InStr(nameEnd, text, ">")
                If tagEnd = 0 Then Err.Raise ERROR_TEMPLATE, , "<" & tagName & "の「>」がありません。"
                If Mid(text, tagEnd - 1, 1) <> "/" Then
                    Err.Raise ERROR_TEMPLATE, , "コンポーネントは <" & tagName & " … /> の形で書いてください（中にタグは書けません）。"
                End If
                tagStart = position
                FindComponentTag = True
                Exit Function
            End If
        End If
        position = InStr(position + 1, text, "<")
    Loop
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

    If Left(content, 1) = "#" Then
        ' {{#each …}} と {{#if …}}
        spacePosition = InStr(content, " ")
        If spacePosition = 0 Then spacePosition = Len(content) + 1
        keyword = Mid(content, 2, spacePosition - 2)
        text = Trim(Mid(content, spacePosition + 1))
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
    ElseIf Left(content, 6) = ":else " Then
        ' {{:else if …}}。text に条件を入れる
        keyword = Trim(Mid(content, 7))
        If keyword <> "if" And Left(keyword, 3) <> "if " Then
            Err.Raise ERROR_TEMPLATE, , "対応していない書き方です: {{" & content & "}}。{{:else}}か{{:else if …}}を使ってください。"
        End If
        kind = TOKEN_ELSE
        text = Trim(Mid(keyword, 3))
        If text = "" Then Err.Raise ERROR_TEMPLATE, , "{{" & content & "}}の後ろに条件を書いてください。"
    ElseIf Left(content, 1) = "/" Then
        kind = TOKEN_END
        text = Trim(Mid(content, 2))
    ElseIf content = "" Or Left(content, 1) Like "[:^>!&{]" Then
        Err.Raise ERROR_TEMPLATE, , "対応していない書き方です: {{" & content & "}}"
    Else
        kind = TOKEN_VARIABLE
        text = content
    End If
End Sub

' first番目からlast番目の手前までのトークンを埋め込む
Private Function RenderRange(kinds() As Long, texts() As String, first As Long, last As Long, data As Object, scope As Object) As String
    Dim result As String
    Dim componentText As String
    Dim position As Long
    Dim elsePosition As Long
    Dim endPosition As Long

    position = first
    Do While position < last
        Select Case kinds(position)
            Case TOKEN_TEXT
                result = result & texts(position)
                position = position + 1

            Case TOKEN_VARIABLE
                result = result & EscapeXml(LookupText(texts(position), data, scope))
                position = position + 1

            Case TOKEN_EACH
                FindBlockEnd kinds, texts, position, last, elsePosition, endPosition
                If elsePosition >= 0 Then Err.Raise ERROR_TEMPLATE, , "{{#each " & texts(position) & "}}の中に{{:else}}や{{:else if …}}は書けません。"
                result = result & RenderEach(texts(position), kinds, texts, position + 1, endPosition, data, scope)
                position = endPosition + 1

            Case TOKEN_IF
                FindBlockEnd kinds, texts, position, last, elsePosition, endPosition
                result = result & RenderIf(kinds, texts, position, endPosition, data, scope)
                position = endPosition + 1

            Case TOKEN_COMPONENT
                componentText = RenderComponent(texts(position), data, scope)
                If m_componentOutputs Is Nothing Then
                    result = result & componentText
                Else
                    ' スコープのクラスを付けないように、目印に置き換えておく（ApplyScopeで戻す）
                    m_componentOutputs.Add componentText
                    result = result & ChrW(&HE000) & m_componentOutputs.Count & ChrW(&HE001)
                End If
                position = position + 1

            Case TOKEN_ELSE
                Err.Raise ERROR_TEMPLATE, , "{{:else}}か{{:else if …}}に対応する{{#if …}}がありません。"

            Case TOKEN_END
                Err.Raise ERROR_TEMPLATE, , "{{/" & texts(position) & "}}に対応する{{#" & texts(position) & " …}}がありません。"
        End Select
    Loop

    RenderRange = result
End Function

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

' {{#each リスト as 名前, 番号の名前}} の中身を、リストの件数だけ出力する
Private Function RenderEach(header As String, kinds() As Long, texts() As String, first As Long, last As Long, data As Object, scope As Object) As String
    Dim listName As String
    Dim itemName As String
    Dim indexName As String
    Dim list As Variant
    Dim item As Variant
    Dim index As Long
    Dim result As String

    ReadEachHeader header, listName, itemName, indexName

    If Not ResolveValue(listName, data, scope, list) Then
        Common.LogProblem "「" & listName & "」の値がないため、{{#each}}の中は出力しません。", ""
        Exit Function
    End If
    If TypeName(list) <> "Collection" Then
        Common.LogProblem "「" & listName & "」はリストではないため、{{#each}}の中は出力しません。", ""
        Exit Function
    End If

    ' 外側の{{#each}}と同じ名前にすると、外側の値を戻す処理が要るので使えないことにする
    If scope.Exists(itemName) Or scope.Exists(indexName) Or itemName = indexName Then
        Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}の名前が、外側の名前と重なっています。"
    End If

    For Each item In list
        If IsObject(item) Then Set scope(itemName) = item Else scope(itemName) = item
        If indexName <> "" Then scope(indexName) = CStr(index)
        result = result & RenderRange(kinds, texts, first, last, data, scope)
        index = index + 1
    Next

    ' この{{#each}}の外では、付けた名前を使えないようにする
    If scope.Exists(itemName) Then scope.Remove itemName
    If scope.Exists(indexName) Then scope.Remove indexName
    RenderEach = result
End Function

' 「リスト as 名前」または「リスト as 名前, 番号の名前」を分ける
Private Sub ReadEachHeader(header As String, listName As String, itemName As String, indexName As String)
    Dim asPosition As Long
    Dim names As String
    Dim commaPosition As Long

    asPosition = InStr(header, " as ")
    If asPosition = 0 Then Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}は、{{#each リスト as 名前}}の形で書いてください。"

    listName = Trim(Left(header, asPosition - 1))
    names = Trim(Mid(header, asPosition + 4))
    commaPosition = InStr(names, ",")
    If commaPosition = 0 Then
        itemName = names
        indexName = ""
    Else
        itemName = Trim(Left(names, commaPosition - 1))
        indexName = Trim(Mid(names, commaPosition + 1))
        If indexName = "" Then Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}の「,」の後ろに、番号の名前を書いてください。"
    End If

    If listName = "" Or itemName = "" Or InStr(itemName, ".") > 0 Or InStr(indexName, ".") > 0 Then
        Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}は、{{#each リスト as 名前}}の形で書いてください。"
    End If
End Sub

' {{名前}} に入れる文字列を返す。見つからなければログに残して空文字を返す
Private Function LookupText(path As String, data As Object, scope As Object) As String
    Dim value As Variant

    If Not EvaluateExpression(path, data, scope, value) Then
        Common.LogProblem "「" & path & "」の値がないため、空にしました。", ""
    ElseIf IsObject(value) Then
        Common.LogProblem "「" & path & "」はリストか項目なので、そのままは書けません。", ""
    Else
        LookupText = ToText(value)
    End If
End Function

' {{#if 名前}} の条件が成り立つか。値がない・空・空のリスト・false のときは成り立たない
Private Function IsTruthy(path As String, data As Object, scope As Object) As Boolean
    Dim value As Variant

    If Not EvaluateExpression(path, data, scope, value) Then Exit Function

    If TypeName(value) = "Collection" Then
        IsTruthy = (value.Count > 0)
    ElseIf IsObject(value) Then
        IsTruthy = True
    ElseIf VarType(value) = vbBoolean Then
        IsTruthy = value
    Else
        Select Case LCase(Trim(value))
            Case "", "false"
            Case Else
                IsTruthy = True
        End Select
    End If
End Function

' 「名前」または「名前.キー」（「名前.キー.キー」のように何段でもよい）の値をvalueに入れる。見つかればTrueを返す
' 名前は、{{#each}}で付けた名前を先に探し、なければ一番上から探す
Private Function ResolveValue(path As String, data As Object, scope As Object, value As Variant) As Boolean
    Dim names As Variant

    If path = "" Then Exit Function
    names = Split(path, ".")
    If scope.Exists(names(0)) Then
        ResolveValue = FollowKeys(scope(names(0)), names, 1, value)
    ElseIf data.Exists(names(0)) Then
        ResolveValue = FollowKeys(data(names(0)), names, 1, value)
    End If
End Function

' source から、names の index 番目からのキーを1つずつたどり、値を value に入れる。最後の .length はリストの件数
' 1つ深くなるごとに呼び直すのは、値の入れ物を使い回さないため（オブジェクトが入った入れ物に文字を入れると、オブジェクトの側に入ってしまう）
Private Function FollowKeys(source As Variant, names As Variant, index As Long, value As Variant) As Boolean
    If index > UBound(names) Then
        AssignValue value, source
        FollowKeys = True
    ElseIf TypeName(source) = "Dictionary" Then
        If source.Exists(names(index)) Then FollowKeys = FollowKeys(source(names(index)), names, index + 1, value)
    ElseIf TypeName(source) = "Collection" And names(index) = "length" And index = UBound(names) Then
        value = CStr(source.Count)
        FollowKeys = True
    End If
End Function

' ---- 式 ----
' {{ }} の中と {{#if }} の後ろに書ける式を計算する
'   計算: + - * / %（% は余り。* / % を先に計算する）
'   比べる: == != > >= < <=（< は &lt; と書く。左右を入れ替えて > で書いてもよい）
'   かつ・または: and or（and を or より先に計算する。左側で結果が決まれば、右側は計算しない）
'   数字、"文字"、'文字'、名前、( )
' 名前だけのときは、これまでどおり値をそのまま返す

Private Function EvaluateExpression(expression As String, data As Object, scope As Object, value As Variant) As Boolean
    If IsPlainName(expression) Then
        EvaluateExpression = ResolveValue(expression, data, scope, value)
        Exit Function
    End If

    m_expression = expression
    m_expression = Replace(m_expression, "&lt;", "<")
    m_expression = Replace(m_expression, "&gt;", ">")
    m_expression = Replace(m_expression, "&quot;", """")
    m_expression = Replace(m_expression, "&apos;", "'")
    m_expression = Replace(m_expression, "&amp;", "&")
    m_position = 1
    m_calculationFailed = False
    m_skipDepth = 0

    value = ParseOr(data, scope)
    SkipSpaces
    If m_position <= Len(m_expression) Then RaiseExpressionError "「" & Mid(m_expression, m_position) & "」の書き方が分かりません。"
    EvaluateExpression = True
End Function

Private Function IsPlainName(expression As String) As Boolean
    Dim position As Long

    If expression = "" Then Exit Function
    If Left(expression, 1) Like "[0-9]" Then Exit Function
    For position = 1 To Len(expression)
        If Not IsNameCharacter(Mid(expression, position, 1)) Then Exit Function
    Next
    IsPlainName = True
End Function

Private Function IsNameCharacter(character As String) As Boolean
    IsNameCharacter = Not (character Like "[-+*/%()=!<> ""'&]")
End Function

' a or b: どちらかが成り立てば true
Private Function ParseOr(data As Object, scope As Object) As Variant
    Dim result As Variant

    result = ParseAnd(data, scope)
    Do While ReadLogicalWord("or")
        If IsTruthyValue(result) Then
            ' 左側で true に決まったので、右側は読むだけにする
            m_skipDepth = m_skipDepth + 1
            ParseAnd data, scope
            m_skipDepth = m_skipDepth - 1
            result = True
        Else
            result = IsTruthyValue(ParseAnd(data, scope))
        End If
    Loop
    ParseOr = result
End Function

' a and b: 両方が成り立てば true
Private Function ParseAnd(data As Object, scope As Object) As Variant
    Dim result As Variant

    result = ParseComparison(data, scope)
    Do While ReadLogicalWord("and")
        If Not IsTruthyValue(result) Then
            ' 左側で false に決まったので、右側は読むだけにする
            m_skipDepth = m_skipDepth + 1
            ParseComparison data, scope
            m_skipDepth = m_skipDepth - 1
            result = False
        Else
            result = IsTruthyValue(ParseComparison(data, scope))
        End If
    Loop
    ParseAnd = result
End Function

' 今の位置に and / or があれば読み進めて True を返す。JS や Excel の書き方は、正しい書き方を案内する
Private Function ReadLogicalWord(word As String) As Boolean
    Dim nextCharacter As String

    SkipSpaces
    Select Case Mid(m_expression, m_position, 2)
        Case "&&"
            RaiseExpressionError "「かつ」は「and」と書いてください。"
        Case "||"
            RaiseExpressionError "「または」は「or」と書いてください。"
    End Select

    nextCharacter = Mid(m_expression, m_position + Len(word), 1)
    If nextCharacter <> "" And IsNameCharacter(nextCharacter) Then Exit Function
    Select Case Mid(m_expression, m_position, Len(word))
        Case word
            m_position = m_position + Len(word)
            ReadLogicalWord = True
        Case UCase(word), StrConv(word, vbProperCase)
            RaiseExpressionError "「" & Mid(m_expression, m_position, Len(word)) & "」は小文字の「" & word & "」と書いてください。"
    End Select
End Function

' and / or で使う、成り立つかどうか。{{#if 名前}} と同じく、空・false は成り立たない
Private Function IsTruthyValue(value As Variant) As Boolean
    If VarType(value) = vbBoolean Then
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

    leftValue = ParseSum(data, scope)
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
                Case "="
                    RaiseExpressionError "等しいかどうかは「==」と書いてください。"
                Case Else
                    ParseComparison = leftValue
                    Exit Function
            End Select
    End Select
    ParseComparison = CompareValues(leftValue, sign, ParseSum(data, scope))
End Function

Private Function ParseSum(data As Object, scope As Object) As Variant
    Dim result As Variant
    Dim sign As String

    result = ParseProduct(data, scope)
    Do
        SkipSpaces
        sign = Mid(m_expression, m_position, 1)
        If sign <> "+" And sign <> "-" Then Exit Do
        m_position = m_position + 1
        result = CalculateValues(result, sign, ParseProduct(data, scope))
    Loop
    ParseSum = result
End Function

' * / % は + - より先に計算する
Private Function ParseProduct(data As Object, scope As Object) As Variant
    Dim result As Variant
    Dim sign As String

    result = ParseTerm(data, scope)
    Do
        SkipSpaces
        sign = Mid(m_expression, m_position, 1)
        If sign <> "*" And sign <> "/" And sign <> "%" Then Exit Do
        m_position = m_position + 1
        result = CalculateValues(result, sign, ParseTerm(data, scope))
    Loop
    ParseProduct = result
End Function

Private Function ParseTerm(data As Object, scope As Object) As Variant
    Dim character As String
    Dim startPosition As Long
    Dim closePosition As Long
    Dim path As String
    Dim value As Variant

    ParseTerm = ""
    SkipSpaces
    character = Mid(m_expression, m_position, 1)
    startPosition = m_position

    If character = "(" Then
        m_position = m_position + 1
        ParseTerm = ParseOr(data, scope)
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
        ParseTerm = Val(Mid(m_expression, startPosition, m_position - startPosition))
    ElseIf character <> "" And IsNameCharacter(character) Then
        Do While m_position <= Len(m_expression)
            If Not IsNameCharacter(Mid(m_expression, m_position, 1)) Then Exit Do
            m_position = m_position + 1
        Loop
        path = Mid(m_expression, startPosition, m_position - startPosition)
        ' 値がない名前は空として扱う
        If ResolveValue(path, data, scope, value) Then
            If IsObject(value) Then
                If m_skipDepth = 0 Then Common.LogProblem "式「" & m_expression & "」: 「" & path & "」はリストか項目なので、空として扱いました。", ""
            Else
                ParseTerm = value
            End If
        Else
            ParseTerm = ""
        End If
    ElseIf character = "" Then
        RaiseExpressionError "最後に値が足りません。"
    Else
        RaiseExpressionError "「" & Mid(m_expression, m_position) & "」の書き方が分かりません。"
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

    If IsNumber(leftValue) And IsNumber(rightValue) Then
        difference = CDbl(leftValue) - CDbl(rightValue)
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

Private Function IsNumber(value As Variant) As Boolean
    If VarType(value) = vbBoolean Then Exit Function
    IsNumber = IsNumeric(value)
End Function

Private Function ToText(value As Variant) As String
    If VarType(value) = vbBoolean Then
        If value Then ToText = "true" Else ToText = "false"
    Else
        ToText = CStr(value)
    End If
End Function

Private Sub SkipSpaces()
    Do While Mid(m_expression, m_position, 1) = " "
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

' XMLで特別な意味を持つ文字をエスケープする
Private Function EscapeXml(text As String) As String
    EscapeXml = Replace(Replace(Replace(Replace(Replace(text, _
        "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), """", "&quot;"), "'", "&apos;")
End Function
