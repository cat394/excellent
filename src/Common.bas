Attribute VB_Name = "Common"
Option Explicit

' XmlToBook と YamlTemplate の両方で使うもの: ログ、ファイルの読み書き、XMLの読み込み、パス、<head>の<class>と<var>の読み込み

' このマクロのバージョン（CHANGELOG.md と合わせる）
Public Const EXCELLENT_VERSION As String = "5.1.0"

Private Const LOG_SHEET_NAME As String = "ログ"

' この実行で記録したエラーと警告の件数
Private m_problemCount As Long
' ログに残した問題の内容（テストで、期待した問題が出たかを確かめる）
Private m_problems As Collection
' Trueのときは、終わりと中止のメッセージを出さない（テストをまとめて実行するとき）
Private m_quiet As Boolean

' UTF-8のテキストファイルを読む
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

' UTF-8のテキストファイルとして保存する（同じ名前のファイルは上書きする）
' ADODB.StreamはUTF-8の先頭にBOMを付けるので、BOMの3バイトを除いて保存する
Public Sub WriteUtf8(path As String, text As String)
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

' XMLの文字列を読み込む。読めたかどうかは、parseError.errorCodeが0かで確かめる
' keepWhiteSpaceをTrueにすると、タグの間の改行や字下げも残す
Public Function ParseXml(ByVal xmlText As String, Optional keepWhiteSpace As Boolean = False) As Object
    Dim xml As Object

    Set xml = CreateObject("MSXML2.DOMDocument.6.0")
    xml.async = False
    xml.preserveWhiteSpace = keepWhiteSpace
    xml.loadXML RemoveXmlDeclaration(xmlText)
    Set ParseXml = xml
End Function

' 文字列から読み込むときは文字コードの指定が不要で、残すとエラーになることがあるので取り除く
Private Function RemoveXmlDeclaration(text As String) As String
    If Left(text, 5) = "<?xml" Then
        RemoveXmlDeclaration = Mid(text, InStr(text, "?>") + 2)
    Else
        RemoveXmlDeclaration = text
    End If
End Function

' 相対パスをbaseFolder(末尾は\)を基準にした絶対パスにする
Public Function ResolvePath(baseFolder As String, ByVal path As String) As String
    If Not (Mid(path, 2, 1) = ":" Or Left(path, 2) = "\\") Then path = baseFolder & path
    ResolvePath = CreateObject("Scripting.FileSystemObject").GetAbsolutePathName(path)
End Function

' 問題の件数を0に戻し、開始を記録する
Public Sub StartLog(sourcePath As String)
    m_problemCount = 0
    Set m_problems = New Collection
    WriteLog "開始（excellent " & EXCELLENT_VERSION & "）", sourcePath
End Sub

' 中止したことを記録して、ユーザーに知らせる
Public Sub Abort(reason As String)
    WriteLog "中止", reason
    SaveLog
    If m_quiet Then Exit Sub
    MsgBox reason & vbLf & vbLf & "詳しくは「" & LOG_SHEET_NAME & "」シートを見てください。", vbExclamation
End Sub

' 完了したことを記録して、ユーザーに知らせる。whatは作成したもの（ブック、XML）
' renamedPathは、名前を変えて残した前のファイル。hideSuccessがTrueなら、問題がないときは知らせない
Public Sub Finish(what As String, savePath As String, Optional renamedPath As String = "", Optional hideSuccess As Boolean = False)
    Dim renamedText As String

    If renamedPath <> "" Then
        WriteLog "前の" & what & "の名前を変更", renamedPath
        renamedText = vbLf & vbLf & "前の" & what & "は、「" & Mid(renamedPath, InStrRev(renamedPath, "\") + 1) & "」に名前を変えました。"
    End If
    WriteLog "終了", savePath & "（問題 " & m_problemCount & " 件）"
    SaveLog
    If m_quiet Then Exit Sub

    If m_problemCount = 0 Then
        If Not hideSuccess Then MsgBox what & "を作成しました。" & vbLf & savePath & renamedText, vbInformation
    Else
        MsgBox what & "を作成しましたが、問題が " & m_problemCount & " 件ありました。" & vbLf & _
               "「" & LOG_SHEET_NAME & "」シートを確認してください。" & vbLf & savePath & renamedText, vbExclamation
    End If
End Sub

' エラーや警告を記録し、件数を数える
Public Sub LogProblem(message As String, detail As String)
    m_problemCount = m_problemCount + 1
    If m_problems Is Nothing Then Set m_problems = New Collection
    m_problems.Add message
    WriteLog message, detail
End Sub

' StartLog からログに残した問題の数と内容
Public Function ProblemCount() As Long
    ProblemCount = m_problemCount
End Function

Public Function ProblemMessages() As Collection
    If m_problems Is Nothing Then Set m_problems = New Collection
    Set ProblemMessages = m_problems
End Function

' True にすると、終わりと中止のメッセージを出さない
Public Sub SetQuiet(quiet As Boolean)
    m_quiet = quiet
End Sub

' ログシートの最後の行に記録する
Private Sub WriteLog(message As String, detail As String)
    Dim logRow As Range

    On Error GoTo Failed

    With GetLogSheet()
        Set logRow = .Cells(.Rows.Count, 1).End(xlUp).Offset(1, 0).Resize(1, 3)
    End With
    ' = で始まる内容が数式にならないよう、文字列の書式にしてから書き込む
    logRow.Cells(1, 2).Resize(1, 2).NumberFormat = "@"
    logRow.Value = Array(Now, message, Left(detail, 200))
    Exit Sub

Failed:
    ' ログが書けなくても、本来の処理は止めない
    Debug.Print Now, message, detail
End Sub

' ログシートを返す。なければ作る
Private Function GetLogSheet() As Worksheet
    Dim logSheet As Worksheet

    On Error Resume Next
    Set logSheet = ThisWorkbook.Worksheets(LOG_SHEET_NAME)
    On Error GoTo 0

    If logSheet Is Nothing Then
        Set logSheet = ThisWorkbook.Worksheets.Add(After:=ThisWorkbook.Sheets(ThisWorkbook.Sheets.Count))
        logSheet.Name = LOG_SHEET_NAME
        ' 見出しと列の幅は、テストの結果のシートにそろえる
        With logSheet
            .Range("A1:C1").Value = Array("日時", "内容", "詳細")
            .Range("A1:C1").Font.Bold = True
            .Range("A1:C1").Interior.Color = RGB(&HDD, &HEB, &HF7)
            .Columns("A").ColumnWidth = 18
            .Columns("B").ColumnWidth = 60
            .Columns("C").ColumnWidth = 80
            .Columns("A:C").VerticalAlignment = xlTop
            .Columns("B:C").WrapText = True
        End With
    End If
    Set GetLogSheet = logSheet
End Function

' ログを残すため、このブックを保存する。保存できなくても処理は止めない
Private Sub SaveLog()
    On Error GoTo Failed
    If Not ThisWorkbook.ReadOnly Then ThisWorkbook.Save
    Exit Sub

Failed:
    Debug.Print Now, "ログを保存できませんでした: " & Err.Description
End Sub

' <head>の<class>と<var>を、classes と variables に読み込む。rootName は book か component
' <book>の<head>はXmlToBookモジュールから、コンポーネントの<head>はYamlTemplateモジュールから読む
' defaults を渡すと、<var default="値">の名前をそこに入れる（<book>に同じ名前があれば<book>の値を使うため）
' 渡さないとき（<book>）は、default を value として使う。<book>に default を書いた誤りは、YamlTemplateモジュールが値を埋め込むときにログに残す
Public Sub ReadHeadDefinitions(headNodes As Object, rootName As String, classes As Object, variables As Object, Optional defaults As Object)
    Dim node As Object
    Dim definitionName As String
    Dim value As String
    Dim defaultValue As String

    For Each node In headNodes
        definitionName = node.getAttribute("name") & ""
        value = Trim(node.getAttribute("value") & "")

        Select Case node.nodeName
            Case "param", "import", "rule", "condition"
                ' <param>と<import>はYamlTemplateモジュールで、<rule>と<condition>はXmlToBookモジュールで使う
            Case "class"
                If definitionName = "" Or value = "" Then
                    LogProblem "<class>にはnameとvalueを書いてください。", node.xml
                ElseIf classes.Exists(definitionName) Then
                    LogProblem "<class>の「" & definitionName & "」が2回定義されています。後の定義は使いません。", node.xml
                Else
                    classes.Add definitionName, value
                End If
            Case "var"
                defaultValue = Trim(node.getAttribute("default") & "")
                If value <> "" Then
                    ' value と default の両方を書いたときは、value を使う
                    defaultValue = ""
                ElseIf defaultValue <> "" And defaults Is Nothing Then
                    value = defaultValue
                    defaultValue = ""
                End If

                If definitionName = "" Or (value = "" And defaultValue = "") Then
                    LogProblem "<var>にはnameと、valueかdefaultを書いてください。", node.xml
                ElseIf Left(definitionName, 2) <> "--" Or InStr(definitionName, " ") > 0 Then
                    LogProblem "<var>のnameは、--brand のように -- で始め、スペースを入れずに書いてください: " & definitionName, node.xml
                ElseIf variables.Exists(definitionName) Then
                    LogProblem "<var>の「" & definitionName & "」が2回定義されています。後の定義は使いません。", node.xml
                ElseIf defaultValue <> "" Then
                    variables.Add definitionName, defaultValue
                    defaults.Add definitionName, True
                Else
                    variables.Add definitionName, value
                End If
            Case Else
                LogProblem "<" & rootName & ">の<head>には書けないタグです。", node.xml
        End Select
    Next
End Sub
