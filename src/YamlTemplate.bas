Attribute VB_Name = "YamlTemplate"
Option Explicit

' YAMLのデータを、口ひげ構文のテンプレートに埋め込む
'
' 対応するYAML
'   キー: 値
'   キー:            ← この下に「- キー: 値」を並べるとリストになる
'     - キー: 値
'       キー: 値
'   # コメント、"…" または '…' で囲んだ値
'
' 対応する口ひげ構文
'   {{キー}}               一番上の値を入れる（& < > " ' はエスケープする）
'   {{#キー}}…{{/キー}}    リストなら件数だけ繰り返す。値なら空でないときだけ表示する
'   {{#キー, 名前}}         「名前」で、繰り返しの番号(0から)を {{名前}} として使えるようにする
'   {{.キー}}              {{#…}}の中で、繰り返し中の項目の値を入れる
'   {{ と }} の内側の前後には、スペースを入れてもよい

Private Const ERROR_TEMPLATE As Long = vbObjectError + 2
Private Const TEMPLATE_KEY As String = "template"

' YAMLファイルを読み、templateで指定したテンプレートに値を埋め込んだXMLを返す
' 進められないときはFalseを返し、理由をreasonに入れる
Public Function RenderYamlTemplate(yamlPath As String, xmlText As String, templateFolder As String, reason As String) As Boolean
    Dim fso As Object
    Dim data As Object
    Dim templatePath As String

    On Error GoTo Failed

    Set fso = CreateObject("Scripting.FileSystemObject")
    Set data = ParseYaml(ReadUtf8(yamlPath))

    If Not data.Exists(TEMPLATE_KEY) Then Err.Raise ERROR_TEMPLATE, , "YAMLに" & TEMPLATE_KEY & "がありません。"
    If IsObject(data(TEMPLATE_KEY)) Then Err.Raise ERROR_TEMPLATE, , TEMPLATE_KEY & "にはファイル名を書いてください。"

    ' テンプレートの場所は、YAMLファイルのフォルダーが基準
    templatePath = data(TEMPLATE_KEY)
    If Not (Mid(templatePath, 2, 1) = ":" Or Left(templatePath, 2) = "\\") Then
        templatePath = fso.BuildPath(fso.GetParentFolderName(yamlPath), templatePath)
    End If
    templatePath = fso.GetAbsolutePathName(templatePath)
    If Not fso.FileExists(templatePath) Then Err.Raise ERROR_TEMPLATE, , "テンプレートが見つかりません: " & templatePath

    xmlText = Render(RemoveXmlDeclaration(ReadUtf8(templatePath)), data)
    templateFolder = fso.GetParentFolderName(templatePath) & "\"
    RenderYamlTemplate = True
    Exit Function

Failed:
    reason = Err.Description
End Function

' UTF-8のテキストファイルを読む（Componentモジュールからも使う）
Public Function ReadUtf8(path As String) As String
    Dim text As String

    With CreateObject("ADODB.Stream")
        .Type = 2 ' テキスト
        .Charset = "UTF-8"
        .Open
        .LoadFromFile path
        text = .ReadText
        .Close
    End With
    If Left(text, 1) = ChrW(&HFEFF) Then text = Mid(text, 2) ' BOM
    ReadUtf8 = text
End Function

' 文字列から読み込むときは文字コードの指定が不要で、残すとエラーになることがあるので取り除く
Public Function RemoveXmlDeclaration(text As String) As String
    If Left(text, 5) = "<?xml" Then
        RemoveXmlDeclaration = Mid(text, InStr(text, "?>") + 2)
    Else
        RemoveXmlDeclaration = text
    End If
End Function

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
            SplitKeyValue content, key, value, lineIndex
            If data.Exists(key) Then RaiseYamlError lineIndex, "キー「" & key & "」が2回あります。"
            If value = "" Then
                Set currentList = New Collection
                data.Add key, currentList
            Else
                Set currentList = Nothing
                data.Add key, value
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
Private Sub SplitKeyValue(content As String, key As String, value As String, lineIndex As Long)
    Dim colonPosition As Long

    If InStr(content, vbTab) > 0 Then RaiseYamlError lineIndex, "タブは使えません。字下げは半角スペースにしてください。"

    ' 「:」の後ろは空白か行末でなければならない（10:30 のような値と区別する）
    colonPosition = InStr(content & " ", ": ")
    If colonPosition <= 1 Then RaiseYamlError lineIndex, "「キー: 値」の形になっていません。"

    key = Trim(Left(content, colonPosition - 1))
    value = Trim(Mid(content, colonPosition + 1))

    If Len(value) >= 2 Then
        If (Left(value, 1) = """" And Right(value, 1) = """") Or (Left(value, 1) = "'" And Right(value, 1) = "'") Then
            value = Mid(value, 2, Len(value) - 2)
        End If
    End If
End Sub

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

' ---------------------------------------------------------------- 口ひげ構文

' テンプレートに値を埋め込む
Private Function Render(template As String, data As Object) As String
    Dim result As String
    Dim position As Long
    Dim searchPosition As Long
    Dim tagStart As Long
    Dim tagEnd As Long
    Dim closeStart As Long
    Dim closeEnd As Long
    Dim content As String
    Dim name As String
    Dim indexName As String
    Dim closed As Boolean

    position = 1
    searchPosition = 1
    Do While FindTag(template, searchPosition, tagStart, tagEnd, content)
        If Left(content, 1) = "#" Then
            ReadSectionHeader content, name, indexName

            ' 対応する {{/名前}} を探す
            closed = False
            searchPosition = tagEnd + 1
            Do While FindTag(template, searchPosition, closeStart, closeEnd, content)
                If Left(content, 1) = "#" Then
                    Err.Raise ERROR_TEMPLATE, , "{{#" & name & "}}の中に、別の{{#…}}は書けません。"
                ElseIf Left(content, 1) = "/" Then
                    If Trim(Mid(content, 2)) <> name Then
                        Err.Raise ERROR_TEMPLATE, , "{{#" & name & "}}を閉じるタグが{{" & content & "}}になっています。"
                    End If
                    closed = True
                    Exit Do
                End If
                searchPosition = closeEnd + 1
            Loop
            If Not closed Then Err.Raise ERROR_TEMPLATE, , "テンプレートに{{/" & name & "}}がありません。"

            result = result & ReplaceVariables(Mid(template, position, tagStart - position), Nothing, data, "", 0) _
                            & RenderSection(name, indexName, Mid(template, tagEnd + 1, closeStart - tagEnd - 1), data)
            position = closeEnd + 1
            searchPosition = position
        Else
            searchPosition = tagEnd + 1
        End If
    Loop

    Render = result & ReplaceVariables(Mid(template, position), Nothing, data, "", 0)
End Function

' startPositionから後ろで最初の {{…}} を探す。見つかればTrueを返し、
' 位置(tagStartは最初の「{」、tagEndは最後の「}」)と、前後のスペースを除いた中身を返す
Private Function FindTag(text As String, startPosition As Long, tagStart As Long, tagEnd As Long, content As String) As Boolean
    tagStart = InStr(startPosition, text, "{{")
    If tagStart = 0 Then Exit Function

    tagEnd = InStr(tagStart + 2, text, "}}")
    If tagEnd = 0 Then Err.Raise ERROR_TEMPLATE, , "テンプレートの「{{」に対応する「}}」がありません。"

    content = Trim(Mid(text, tagStart + 2, tagEnd - tagStart - 2))
    tagEnd = tagEnd + 1
    FindTag = True
End Function

' 「#キー」または「#キー, 名前」を、キーと番号の名前に分ける
Private Sub ReadSectionHeader(content As String, name As String, indexName As String)
    Dim header As String
    Dim commaPosition As Long

    header = Trim(Mid(content, 2))
    commaPosition = InStr(header, ",")
    If commaPosition = 0 Then
        name = header
        indexName = ""
    Else
        name = Trim(Left(header, commaPosition - 1))
        indexName = Trim(Mid(header, commaPosition + 1))
        If indexName = "" Then Err.Raise ERROR_TEMPLATE, , "{{" & content & "}}の「,」の後ろに、番号の名前を書いてください。"
    End If
    If name = "" Then Err.Raise ERROR_TEMPLATE, , "{{" & content & "}}にキーがありません。"
End Sub

' {{#name}}…{{/name}} の中身を、リストなら件数だけ、値なら空でないときだけ出力する
Private Function RenderSection(name As String, indexName As String, inner As String, data As Object) As String
    Dim item As Object
    Dim index As Long
    Dim result As String

    If Not data.Exists(name) Then
        XmlToBook.LogProblem "YAMLに「" & name & "」がないため、{{#" & name & "}}の中は出力しません。", ""
    ElseIf IsObject(data(name)) Then
        For Each item In data(name)
            result = result & ReplaceVariables(inner, item, data, indexName, index)
            index = index + 1
        Next
    ElseIf data(name) <> "" Then
        result = ReplaceVariables(inner, Nothing, data, indexName, 0)
    End If
    RenderSection = result
End Function

' {{name}} を値に置き換える
Private Function ReplaceVariables(text As String, item As Object, data As Object, indexName As String, index As Long) As String
    Dim result As String
    Dim position As Long
    Dim tagStart As Long
    Dim tagEnd As Long
    Dim content As String

    position = 1
    Do While FindTag(text, position, tagStart, tagEnd, content)
        result = result & Mid(text, position, tagStart - position) & EscapeXml(LookupValue(content, item, data, indexName, index))
        position = tagEnd + 1
    Loop

    ReplaceVariables = result & Mid(text, position)
End Function

' 名前に対応する値を探す。見つからなければログに残して空文字を返す
' 番号の名前なら繰り返しの番号を、.で始まる名前なら繰り返し中の項目から、それ以外は一番上から探す
Private Function LookupValue(name As String, item As Object, data As Object, indexName As String, index As Long) As String
    Dim itemKey As String

    If indexName <> "" And name = indexName Then
        LookupValue = CStr(index)
    ElseIf Left(name, 1) = "." Then
        itemKey = Mid(name, 2)
        If item Is Nothing Then
            XmlToBook.LogProblem "{{" & name & "}}は、リストの{{#…}}の中でだけ使えます。", ""
        ElseIf Not item.Exists(itemKey) Then
            XmlToBook.LogProblem "リストの項目に「" & itemKey & "」がないため、空にしました。", ""
        Else
            LookupValue = item(itemKey)
        End If
    ElseIf Left(name, 1) Like "[/^>!&{]" Then
        XmlToBook.LogProblem "対応していない書き方です: {{" & name & "}}", ""
    ElseIf Not data.Exists(name) Then
        XmlToBook.LogProblem "YAMLに「" & name & "」がないため、空にしました。", ""
    ElseIf IsObject(data(name)) Then
        XmlToBook.LogProblem "「" & name & "」はリストなので、{{#" & name & "}}…{{/" & name & "}}で囲んでください。", ""
    Else
        LookupValue = data(name)
    End If
End Function

' XMLで特別な意味を持つ文字をエスケープする
Private Function EscapeXml(text As String) As String
    EscapeXml = Replace(Replace(Replace(Replace(Replace(text, _
        "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), """", "&quot;"), "'", "&apos;")
End Function
