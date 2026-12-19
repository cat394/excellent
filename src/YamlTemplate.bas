Attribute VB_Name = "YamlTemplate"
Option Explicit

' YAMLのデータを、テンプレートに埋め込む
'
' 対応するYAML
'   キー: 値
'   キー:            ← この下に「- キー: 値」を並べるとリストになる
'     - キー: 値
'       キー: 値
'   # コメント、"…" または '…' で囲んだ値
'
' 対応するテンプレートの書き方
'   {{名前}}                                 値を入れる（& < > " ' はエスケープする）
'   {{名前.キー}}                            {{#each}}で付けた名前の項目から、キーの値を入れる
'   {{#each リスト as 名前}}…{{/each}}         リストの件数だけ繰り返す
'   {{#each リスト as 名前, 番号}}…{{/each}}   番号(0から)も {{番号}} として使えるようにする
'   {{#if 名前}}…{{:else}}…{{/if}}            値があるかどうかで切り替える（{{:else}}は省略できる）
'   {{#each}}と{{#if}}は入れ子にできる（入れ子の{{#each}}には、外側と別の名前を付ける）
'   {{ と }} の内側の前後にはスペースを入れてもよい

Private Const ERROR_TEMPLATE As Long = vbObjectError + 2
Private Const TEMPLATE_KEY As String = "template"

' トークンの種類
Private Const TOKEN_TEXT As Long = 0      ' ただの文字列
Private Const TOKEN_VARIABLE As Long = 1  ' {{名前}}
Private Const TOKEN_EACH As Long = 2      ' {{#each …}}
Private Const TOKEN_IF As Long = 3        ' {{#if …}}
Private Const TOKEN_ELSE As Long = 4      ' {{:else}}
Private Const TOKEN_END As Long = 5       ' {{/each}} {{/if}}

' テンプレートの確認用。選んだYAMLの値をテンプレートに埋め込み、「YAMLの名前.rendered.xml」として保存する
' ブックは作らないので、Excelへの書き込みとは別に確かめられる
Public Sub CreateXml()
    Dim yamlPath As Variant
    Dim xmlText As String
    Dim templateFolder As String
    Dim reason As String
    Dim outputPath As String

    yamlPath = Application.GetOpenFilename("YAMLファイル,*.yaml;*.yml")
    If VarType(yamlPath) = vbBoolean Then Exit Sub ' キャンセルしたとき

    XmlToBook.StartLog CStr(yamlPath)
    If Not RenderYaml(CStr(yamlPath), xmlText, templateFolder, reason) Then
        XmlToBook.Abort reason
        Exit Sub
    End If

    outputPath = Left(yamlPath, InStrRev(yamlPath, ".") - 1) & ".rendered.xml"
    On Error GoTo Failed
    WriteUtf8 outputPath, xmlText
    XmlToBook.Finish "XML", outputPath
    Exit Sub

Failed:
    XmlToBook.Abort "XMLを保存できませんでした: " & Err.Description
End Sub

' YAMLを読み、templateで指定したテンプレートに値を埋め込んだXMLの文字列を返す
' templateFolderには、テンプレートのフォルダー（画像の場所の基準）を入れる
' 進められないときはFalseを返し、理由をreasonに入れる
Public Function RenderYaml(yamlPath As String, xmlText As String, templateFolder As String, reason As String) As Boolean
    Dim fso As Object
    Dim data As Object
    Dim templatePath As String
    Dim templateText As String

    On Error GoTo Failed
    Set fso = CreateObject("Scripting.FileSystemObject")

    Set data = ParseYaml(XmlToBook.ReadUtf8(yamlPath))
    If Not data.Exists(TEMPLATE_KEY) Then Err.Raise ERROR_TEMPLATE, , "YAMLに" & TEMPLATE_KEY & "がありません。"
    If IsObject(data(TEMPLATE_KEY)) Then Err.Raise ERROR_TEMPLATE, , TEMPLATE_KEY & "にはファイル名を書いてください。"

    ' テンプレートの場所は、YAMLファイルのフォルダーが基準
    templatePath = XmlToBook.ResolvePath(fso.GetParentFolderName(yamlPath) & "\", data(TEMPLATE_KEY))
    If Not fso.FileExists(templatePath) Then Err.Raise ERROR_TEMPLATE, , "テンプレートが見つかりません: " & templatePath

    templateText = XmlToBook.ReadUtf8(templatePath)
    CheckParams templateText, data
    xmlText = Render(templateText, data)
    templateFolder = fso.GetParentFolderName(templatePath) & "\"
    RenderYaml = True
    Exit Function

Failed:
    reason = Err.Description
End Function

' ---------------------------------------------------------------- <param>

' テンプレートの<workbook><head>にある<param>と、YAMLの値を照らし合わせ、合わないものをログに残す
' YAMLにない値は、<param>のvalueを入れる。<param>が1つもないテンプレートでは何もしない
'   <param name="名前" type="string|number|date|boolean|list" value="省略したときの値"/>
'   リストの項目のキーは、<param type="list">の中に<param>で書く
Private Sub CheckParams(templateText As String, data As Object)
    Dim xml As Object
    Dim paramNodes As Object

    Set xml = XmlToBook.ParseXml(templateText)
    If xml.parseError.errorCode <> 0 Then
        XmlToBook.LogProblem "テンプレートをXMLとして読めないため、<param>とYAMLの値を照らし合わせていません。", xml.parseError.srcText
        Exit Sub
    End If

    Set paramNodes = xml.selectNodes("/workbook/head/param")
    If paramNodes.Length > 0 Then CheckValues paramNodes, data, ""
End Sub

' paramNodesとvaluesを照らし合わせる。whereは、ログで場所を示す前置き（例: 「items」の1番目の）
Private Sub CheckValues(paramNodes As Object, values As Object, where As String)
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
            XmlToBook.LogProblem "<param>にはnameを書いてください。", paramNode.xml
        ElseIf names.Exists(paramName) Then
            XmlToBook.LogProblem "<param>の「" & paramName & "」が2回あります。", paramNode.xml
        ElseIf InStr(" string number date boolean list ", " " & paramType & " ") = 0 Then
            names.Add paramName, True
            XmlToBook.LogProblem "<param>の対応していないtypeです: " & paramType, paramNode.xml
        ElseIf values.Exists(paramName) Then
            names.Add paramName, True
            CheckValue paramNode, paramName, paramType, values(paramName), where
        ElseIf paramType <> "list" And Not IsNull(paramNode.getAttribute("value")) Then
            names.Add paramName, True
            values.Add paramName, CStr(paramNode.getAttribute("value"))
        Else
            names.Add paramName, True
            XmlToBook.LogProblem where & "「" & paramName & "」がYAMLにありません。", paramNode.xml
        End If
    Next

    ' YAMLのtemplateは、<param>に書かなくてよい
    For Each key In values.Keys
        If Not names.Exists(key) And Not (where = "" And key = TEMPLATE_KEY) Then
            XmlToBook.LogProblem where & "「" & key & "」は、テンプレートの<param>にありません。", ""
        End If
    Next
End Sub

' 1つの値が<param>のtypeに合っているかを確かめる。空の値はどのtypeでもよい
Private Sub CheckValue(paramNode As Object, paramName As String, paramType As String, value As Variant, where As String)
    Dim item As Object
    Dim itemNumber As Long

    If paramType = "list" Then
        If Not IsObject(value) Then
            XmlToBook.LogProblem where & "「" & paramName & "」は、「- キー: 値」のリストで書いてください。", ""
        ElseIf paramNode.selectNodes("param").Length > 0 Then
            ' 中に<param>がないリストは、項目のキーを照らし合わせない
            For Each item In value
                itemNumber = itemNumber + 1
                CheckValues paramNode.selectNodes("param"), item, where & "「" & paramName & "」の" & itemNumber & "番目の"
            Next
        End If
    ElseIf IsObject(value) Then
        XmlToBook.LogProblem where & "「" & paramName & "」はリストではなく、「" & paramName & ": 値」と書いてください。", ""
    ElseIf value <> "" Then
        Select Case paramType
            Case "number"
                If Not IsNumeric(value) Then XmlToBook.LogProblem where & "「" & paramName & "」は数値で書いてください: " & value, ""
            Case "date"
                If Not IsDate(value) Then XmlToBook.LogProblem where & "「" & paramName & "」は日付で書いてください: " & value, ""
            Case "boolean"
                If InStr(" true false yes no ", " " & LCase(value) & " ") = 0 Then
                    XmlToBook.LogProblem where & "「" & paramName & "」は true / false / yes / no のどれかで書いてください: " & value, ""
                End If
        End Select
    End If
End Sub

' UTF-8のテキストファイルとして保存する（同じ名前のファイルは上書きする）
' ADODB.StreamはUTF-8の先頭にBOMを付けるので、BOMの3バイトを除いて保存する
Private Sub WriteUtf8(path As String, text As String)
    Dim binaryStream As Object

    Set binaryStream = CreateObject("ADODB.Stream")
    binaryStream.Type = 1 ' バイナリ
    binaryStream.Open

    With CreateObject("ADODB.Stream")
        .Type = 2 ' テキスト
        .Charset = "UTF-8"
        .Open
        .WriteText text
        .Position = 0
        .Type = 1 ' 種類を変えるときは、位置を先頭にしておく
        .Position = 3
        .CopyTo binaryStream
        .Close
    End With

    binaryStream.SaveToFile path, 2 ' 上書き
    binaryStream.Close
End Sub

' ---------------------------------------------------------------- YAML

' YAMLを読み、キーと値のDictionaryを返す。リストはDictionaryのCollectionにする
Private Function ParseYaml(text As String) As Object
    Dim data As Object
    Dim currentList As Collection
    Dim currentItem As Object
    Dim lines As Variant
    Dim lineIndex As Long
    Dim lineText As String
    Dim content As String
    Dim key As String
    Dim value As String

    Set data = NewDictionary()
    lines = Split(Replace(text, vbCr, ""), vbLf)

    For lineIndex = 0 To UBound(lines)
        lineText = RemoveComment(CStr(lines(lineIndex)))
        content = Trim(lineText)

        If content = "" Then
            ' 空行とコメントだけの行は読み飛ばす
        ElseIf content = "-" Or Left(content, 2) = "- " Then
            ' 「- 」で始まる行: リストの新しい項目（字下げはあってもなくてもよい）
            If currentList Is Nothing Then RaiseYamlError lineIndex, "リストの上に「キー:」がありません。"
            Set currentItem = NewDictionary()
            currentList.Add currentItem
            content = Trim(Mid(content, 2))
            If content <> "" Then AddItemValue currentItem, content, lineIndex
        ElseIf Left(content, 1) = "-" Then
            RaiseYamlError lineIndex, "リストの「-」の後ろには半角スペースが必要です。"
        ElseIf Left(lineText, 1) <> " " Then
            ' 字下げなし: 一番上のキー
            ' 値を書いていないキーは、この下にリストが続く
            If SplitKeyValue(content, key, value, lineIndex) Then
                Set currentList = Nothing
            Else
                Set currentList = New Collection
            End If
            If data.Exists(key) Then RaiseYamlError lineIndex, "キー「" & key & "」が2回あります。"
            If currentList Is Nothing Then
                data.Add key, value
            Else
                data.Add key, currentList
            End If
            Set currentItem = Nothing
        Else
            ' 字下げあり: 項目の続きのキー
            If currentItem Is Nothing Then RaiseYamlError lineIndex, "字下げが不正です。"
            AddItemValue currentItem, content, lineIndex
        End If
    Next

    Set ParseYaml = data
End Function

' リストの項目に「キー: 値」を加える
Private Sub AddItemValue(item As Object, content As String, lineIndex As Long)
    Dim key As String
    Dim value As String

    SplitKeyValue content, key, value, lineIndex
    If item.Exists(key) Then RaiseYamlError lineIndex, "キー「" & key & "」が2回あります。"
    item.Add key, value
End Sub

' 「キー: 値」をキーと値に分ける。値の前後の引用符は外す
' 「:」の後ろに何も書いていなければFalseを返す（引用符で囲んだ空の値 "" はTrue）
Private Function SplitKeyValue(content As String, key As String, value As String, lineIndex As Long) As Boolean
    Dim colonPosition As Long

    If InStr(content, vbTab) > 0 Then RaiseYamlError lineIndex, "タブは使えません。字下げは半角スペースにしてください。"

    ' 「:」の後ろは空白か行末でなければならない（10:30 のような値と区別する）
    colonPosition = InStr(content & " ", ": ")
    If colonPosition <= 1 Then RaiseYamlError lineIndex, "「キー: 値」の形になっていません。"

    key = Trim(Left(content, colonPosition - 1))
    value = Trim(Mid(content, colonPosition + 1))
    SplitKeyValue = (value <> "")

    If Len(value) >= 2 Then
        If (Left(value, 1) = """" And Right(value, 1) = """") Or (Left(value, 1) = "'" And Right(value, 1) = "'") Then
            value = Mid(value, 2, Len(value) - 2)
        End If
    End If
End Function

' # から行末までのコメントを取り除く。引用符の中の # と、直前が空白でない # は残す
Private Function RemoveComment(lineText As String) As String
    Dim index As Long
    Dim char As String
    Dim quote As String

    For index = 1 To Len(lineText)
        char = Mid(lineText, index, 1)
        If quote <> "" Then
            If char = quote Then quote = ""
        ElseIf char = """" Or char = "'" Then
            quote = char
        ElseIf char = "#" Then
            If index = 1 Then Exit For
            If Mid(lineText, index - 1, 1) = " " Then Exit For
        End If
    Next
    RemoveComment = RTrim(Left(lineText, index - 1))
End Function

Private Sub RaiseYamlError(lineIndex As Long, message As String)
    Err.Raise ERROR_TEMPLATE, , "YAMLの" & (lineIndex + 1) & "行目: " & message
End Sub

Private Function NewDictionary() As Object
    Set NewDictionary = CreateObject("Scripting.Dictionary")
End Function

' ---------------------------------------------------------------- テンプレート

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
    Dim pieces As Variant
    Dim index As Long
    Dim closePosition As Long
    Dim tokenCount As Long
    Dim kind As Long
    Dim text As String

    If template = "" Then Exit Function

    ' 「{{」で区切ると、2つ目からのかけらは必ず「タグの中身}}後ろの文字列」になる
    pieces = Split(template, "{{")
    If pieces(0) <> "" Then AddToken kinds, texts, tokenCount, TOKEN_TEXT, CStr(pieces(0))

    For index = 1 To UBound(pieces)
        closePosition = InStr(pieces(index), "}}")
        If closePosition = 0 Then Err.Raise ERROR_TEMPLATE, , "テンプレートの「{{」に対応する「}}」がありません: {{" & Left(pieces(index), 30)

        ClassifyTag Trim(Left(pieces(index), closePosition - 1)), kind, text
        AddToken kinds, texts, tokenCount, kind, text
        If closePosition + 2 <= Len(pieces(index)) Then
            AddToken kinds, texts, tokenCount, TOKEN_TEXT, Mid(pieces(index), closePosition + 2)
        End If
    Next

    Tokenize = tokenCount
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
                If elsePosition >= 0 Then Err.Raise ERROR_TEMPLATE, , "{{#each " & texts(position) & "}}の中に{{:else}}は書けません。"
                result = result & RenderEach(texts(position), kinds, texts, position + 1, endPosition, data, scope)
                position = endPosition + 1

            Case TOKEN_IF
                FindBlockEnd kinds, texts, position, last, elsePosition, endPosition
                If IsTruthy(texts(position), data, scope) Then
                    If elsePosition >= 0 Then
                        result = result & RenderRange(kinds, texts, position + 1, elsePosition, data, scope)
                    Else
                        result = result & RenderRange(kinds, texts, position + 1, endPosition, data, scope)
                    End If
                ElseIf elsePosition >= 0 Then
                    result = result & RenderRange(kinds, texts, elsePosition + 1, endPosition, data, scope)
                End If
                position = endPosition + 1

            Case TOKEN_ELSE
                Err.Raise ERROR_TEMPLATE, , "{{:else}}に対応する{{#if …}}がありません。"

            Case TOKEN_END
                Err.Raise ERROR_TEMPLATE, , "{{/" & texts(position) & "}}に対応する{{#" & texts(position) & " …}}がありません。"
        End Select
    Loop

    RenderRange = result
End Function

' openPosition番目の{{#each}}か{{#if}}に対応する、{{:else}}と{{/…}}の位置を探す
' 入れ子になった{{#…}}{{/…}}は数えて読み飛ばす。{{:else}}がなければelsePositionは-1
Private Sub FindBlockEnd(kinds() As Long, texts() As String, openPosition As Long, last As Long, elsePosition As Long, endPosition As Long)
    Dim keyword As String
    Dim depth As Long
    Dim position As Long

    If kinds(openPosition) = TOKEN_EACH Then keyword = "each" Else keyword = "if"
    elsePosition = -1

    For position = openPosition + 1 To last - 1
        Select Case kinds(position)
            Case TOKEN_EACH, TOKEN_IF
                depth = depth + 1
            Case TOKEN_ELSE
                If depth = 0 Then
                    If elsePosition >= 0 Then Err.Raise ERROR_TEMPLATE, , "{{#" & keyword & " " & texts(openPosition) & "}}の中に{{:else}}が2つあります。"
                    elsePosition = position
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
    Dim item As Object
    Dim index As Long
    Dim result As String

    ReadEachHeader header, listName, itemName, indexName

    If Not ResolveValue(listName, data, scope, list) Then
        XmlToBook.LogProblem "「" & listName & "」の値がないため、{{#each}}の中は出力しません。", ""
        Exit Function
    End If
    If TypeName(list) <> "Collection" Then
        XmlToBook.LogProblem "「" & listName & "」はリストではないため、{{#each}}の中は出力しません。", ""
        Exit Function
    End If

    ' 外側の{{#each}}と同じ名前にすると、外側の値を戻す処理が要るので使えないことにする
    If scope.Exists(itemName) Or scope.Exists(indexName) Or itemName = indexName Then
        Err.Raise ERROR_TEMPLATE, , "{{#each " & header & "}}の名前は、外側の{{#each}}で付けた名前や、番号の名前と重ならないようにしてください。"
    End If

    For Each item In list
        Set scope(itemName) = item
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

    If Not ResolveValue(path, data, scope, value) Then
        XmlToBook.LogProblem "「" & path & "」の値がないため、空にしました。", ""
    ElseIf IsObject(value) Then
        XmlToBook.LogProblem "「" & path & "」はリストか項目なので、そのままは書けません。", ""
    Else
        LookupText = value
    End If
End Function

' {{#if 名前}} の条件が成り立つか。値がない・空・空のリスト・false・no のときは成り立たない
Private Function IsTruthy(path As String, data As Object, scope As Object) As Boolean
    Dim value As Variant

    If Not ResolveValue(path, data, scope, value) Then Exit Function

    If TypeName(value) = "Collection" Then
        IsTruthy = (value.Count > 0)
    ElseIf IsObject(value) Then
        IsTruthy = True
    Else
        Select Case LCase(Trim(value))
            Case "", "false", "no"
            Case Else
                IsTruthy = True
        End Select
    End If
End Function

' 「名前」または「名前.キー」の値をvalueに入れる。見つかればTrueを返す
' 名前は、{{#each}}で付けた名前を先に探し、なければ一番上から探す
Private Function ResolveValue(path As String, data As Object, scope As Object, value As Variant) As Boolean
    Dim dotPosition As Long
    Dim headName As String
    Dim restName As String
    Dim source As Variant

    dotPosition = InStr(path, ".")
    If dotPosition = 0 Then
        headName = path
    Else
        headName = Left(path, dotPosition - 1)
        restName = Mid(path, dotPosition + 1)
    End If

    If scope.Exists(headName) Then
        AssignValue source, scope(headName)
    ElseIf data.Exists(headName) Then
        AssignValue source, data(headName)
    Else
        Exit Function
    End If

    If dotPosition = 0 Then
        AssignValue value, source
        ResolveValue = True
    ElseIf TypeName(source) = "Dictionary" Then
        If source.Exists(restName) Then
            AssignValue value, source(restName)
            ResolveValue = True
        End If
    End If
End Function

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
