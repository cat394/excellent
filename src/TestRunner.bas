Attribute VB_Name = "TestRunner"
Option Explicit

' test フォルダーのテストをまとめて実行し、結果を「テスト」シートに一覧にする
'   テンプレートのテスト: 値を埋め込んだXMLを「名前.expected.xml」と比べる（「名前.rendered.xml」も保存する）
'   param-check: ログに出た問題を、param-check.expected.txt に書いた順と比べる
'   all-features: ブックを作り、問題が0件かを確かめる。見た目は、できたブックの各シートで見比べる
' test フォルダーは、このブックと同じフォルダーの test を使う。なければ選んでもらう

Private Const RESULT_SHEET_NAME As String = "テスト"
Private Const STATUS_OK As String = "OK"
Private Const STATUS_NG As String = "NG"
Private Const STATUS_CHECK As String = "目で確認"

' テンプレートのテスト（「名前.yaml」と「名前.expected.xml」を比べる）
Private Const TEMPLATE_TESTS As String = "template-test component-test expression-test scope-test"

Private m_sheet As Worksheet
Private m_row As Long
Private m_okCount As Long
Private m_ngCount As Long

Public Sub RunTests()
    Dim testFolder As String
    Dim testName As Variant
    Dim summary As String

    testFolder = FindTestFolder()
    If testFolder = "" Then Exit Sub

    PrepareResultSheet testFolder
    XmlToBook.SetQuiet True

    For Each testName In Split(TEMPLATE_TESTS, " ")
        TestTemplate testFolder, CStr(testName)
    Next
    TestParamCheck testFolder
    TestAllFeatures testFolder

    XmlToBook.SetQuiet False

    summary = "OK " & m_okCount & " 件、NG " & m_ngCount & " 件"
    m_sheet.Range("A2").Value = Format(Now, "yyyy/mm/dd hh:nn:ss") & "  " & summary & "  （" & testFolder & "）"
    ThisWorkbook.Activate
    m_sheet.Activate
    m_sheet.Range("A1").Select
    On Error Resume Next
    If Not ThisWorkbook.ReadOnly Then ThisWorkbook.Save
    On Error GoTo 0

    If m_ngCount = 0 Then
        MsgBox "テストが終わりました。" & vbLf & summary, vbInformation
    Else
        MsgBox "テストが終わりました。NG があります。" & vbLf & summary & vbLf & "「" & RESULT_SHEET_NAME & "」シートを見てください。", vbExclamation
    End If
End Sub

' このブックと同じフォルダーの test を使う。なければ選んでもらう
Private Function FindTestFolder() As String
    If CreateObject("Scripting.FileSystemObject").FileExists(ThisWorkbook.Path & "\test\template-test.yaml") Then
        FindTestFolder = ThisWorkbook.Path & "\test\"
        Exit Function
    End If

    With Application.FileDialog(msoFileDialogFolderPicker)
        .Title = "test フォルダーを選んでください"
        If .Show Then FindTestFolder = .SelectedItems(1) & "\"
    End With
End Function

' 値を埋め込んだXMLを「名前.expected.xml」と比べる
Private Sub TestTemplate(testFolder As String, testName As String)
    Dim yamlPath As String
    Dim xmlText As String
    Dim templateFolder As String
    Dim reason As String

    On Error GoTo Failed
    yamlPath = testFolder & testName & ".yaml"

    XmlToBook.StartLog yamlPath
    If Not YamlTemplate.RenderYaml(yamlPath, xmlText, templateFolder, reason) Then
        XmlToBook.Abort reason
        AddResult testName, "値を埋め込める", STATUS_NG, reason
        Exit Sub
    End If
    YamlTemplate.WriteUtf8 testFolder & testName & ".rendered.xml", xmlText
    XmlToBook.Finish "XML", testFolder & testName & ".rendered.xml"

    AddComparison testName, "埋め込んだXMLが " & testName & ".expected.xml と同じ", _
                  FindDifference(xmlText, XmlToBook.ReadUtf8(testFolder & testName & ".expected.xml"))
    AddProblemCheck testName
    Exit Sub

Failed:
    AddResult testName, "テストを実行できる", STATUS_NG, Err.Description
End Sub

' わざと間違えたYAMLで、期待した問題がその順にログに出るかを確かめる
Private Sub TestParamCheck(testFolder As String)
    Const TEST_NAME As String = "param-check"
    Dim yamlPath As String
    Dim xmlText As String
    Dim templateFolder As String
    Dim reason As String
    Dim actualText As String
    Dim message As Variant

    On Error GoTo Failed
    yamlPath = testFolder & TEST_NAME & ".yaml"

    XmlToBook.StartLog yamlPath
    If Not YamlTemplate.RenderYaml(yamlPath, xmlText, templateFolder, reason) Then
        XmlToBook.Abort reason
        AddResult TEST_NAME, "値を埋め込める", STATUS_NG, reason
        Exit Sub
    End If
    XmlToBook.Finish "XML", yamlPath

    For Each message In XmlToBook.ProblemMessages()
        actualText = actualText & message & vbLf
    Next
    AddComparison TEST_NAME, "ログの問題が " & TEST_NAME & ".expected.txt と同じ（同じ順）", _
                  FindDifference(actualText, XmlToBook.ReadUtf8(testFolder & TEST_NAME & ".expected.txt"))
    Exit Sub

Failed:
    AddResult TEST_NAME, "テストを実行できる", STATUS_NG, Err.Description
End Sub

' all-features.xml からブックを作り、問題が0件かを確かめる
Private Sub TestAllFeatures(testFolder As String)
    Const TEST_NAME As String = "all-features"
    Dim xmlPath As String
    Dim savePath As String
    Dim xmlText As String
    Dim reason As String
    Dim book As Workbook

    On Error GoTo Failed
    xmlPath = testFolder & TEST_NAME & ".xml"
    savePath = testFolder & TEST_NAME & ".xlsx"

    ' 前に作ったブックが開いていたり、残っていたりすると、確認が出て止まるので、先に閉じて消す
    For Each book In Workbooks
        If LCase(book.Name) = LCase(TEST_NAME & ".xlsx") Then
            book.Close SaveChanges:=False
            Exit For
        End If
    Next
    If CreateObject("Scripting.FileSystemObject").FileExists(savePath) Then Kill savePath

    XmlToBook.StartLog xmlPath
    If Not YamlTemplate.RenderXml(xmlPath, xmlText, reason) Then
        XmlToBook.Abort reason
        AddResult TEST_NAME, "値を埋め込める", STATUS_NG, reason
        Exit Sub
    End If
    XmlToBook.BuildBook xmlText, savePath, testFolder

    If CreateObject("Scripting.FileSystemObject").FileExists(savePath) Then
        AddResult TEST_NAME, "ブックを作って保存できる", STATUS_OK, savePath
    Else
        AddResult TEST_NAME, "ブックを作って保存できる", STATUS_NG, "「ログ」シートを見てください。"
    End If
    AddProblemCheck TEST_NAME
    AddResult TEST_NAME, "各シートの「結果」と「期待する結果」が同じ", STATUS_CHECK, _
              "できたブック（" & TEST_NAME & ".xlsx）は開いたままにしています。各シートを見比べてください。"
    Exit Sub

Failed:
    AddResult TEST_NAME, "テストを実行できる", STATUS_NG, Err.Description
End Sub

' StartLog からログに残した問題が0件かを、結果に書く
Private Sub AddProblemCheck(testName As String)
    Dim detail As String
    Dim message As Variant

    If XmlToBook.ProblemCount() = 0 Then
        AddResult testName, "ログの問題が0件", STATUS_OK, ""
    Else
        For Each message In XmlToBook.ProblemMessages()
            detail = detail & message & vbLf
        Next
        AddResult testName, "ログの問題が0件", STATUS_NG, XmlToBook.ProblemCount() & " 件: " & vbLf & detail
    End If
End Sub

' 比べた結果を書く。difference が空なら同じ
Private Sub AddComparison(testName As String, check As String, difference As String)
    If difference = "" Then
        AddResult testName, check, STATUS_OK, ""
    Else
        AddResult testName, check, STATUS_NG, difference
    End If
End Sub

' 2つの文章を1行ずつ比べ、最初に違う行を返す。同じなら空を返す
' 改行の種類と、最後の空白や改行の違いは見ない
Private Function FindDifference(actualText As String, expectedText As String) As String
    Dim actualLines() As String
    Dim expectedLines() As String
    Dim lastIndex As Long
    Dim index As Long

    actualLines = Split(NormalizeText(actualText), vbLf)
    expectedLines = Split(NormalizeText(expectedText), vbLf)

    lastIndex = UBound(actualLines)
    If UBound(expectedLines) < lastIndex Then lastIndex = UBound(expectedLines)
    For index = 0 To lastIndex
        If actualLines(index) <> expectedLines(index) Then
            FindDifference = (index + 1) & "行目が違います。" & vbLf & _
                             "結果: " & Trim(actualLines(index)) & vbLf & _
                             "期待: " & Trim(expectedLines(index))
            Exit Function
        End If
    Next

    If UBound(actualLines) <> UBound(expectedLines) Then
        FindDifference = "行の数が違います（結果 " & UBound(actualLines) + 1 & " 行、期待 " & UBound(expectedLines) + 1 & " 行）。"
    End If
End Function

Private Function NormalizeText(ByVal text As String) As String
    text = Replace(text, ChrW(&HFEFF), "")
    text = Replace(text, vbCrLf, vbLf)
    text = Replace(text, vbCr, vbLf)
    Do While Len(text) > 0
        If Right(text, 1) <> vbLf And Right(text, 1) <> " " And Right(text, 1) <> vbTab Then Exit Do
        text = Left(text, Len(text) - 1)
    Loop
    NormalizeText = text
End Function

' 「テスト」シートを用意して、前の結果を消す
Private Sub PrepareResultSheet(testFolder As String)
    ' 前に実行したときのシートを消していることもあるので、探し直す
    Set m_sheet = Nothing
    On Error Resume Next
    Set m_sheet = ThisWorkbook.Worksheets(RESULT_SHEET_NAME)
    On Error GoTo 0
    If m_sheet Is Nothing Then
        Set m_sheet = ThisWorkbook.Worksheets.Add(Before:=ThisWorkbook.Sheets(1))
        m_sheet.Name = RESULT_SHEET_NAME
    End If

    With m_sheet
        .Cells.Clear
        .Range("A1").Value = "テストの結果（マクロ RunTests で実行）"
        .Range("A1").Font.Bold = True
        .Range("A2").Value = "実行中…（" & testFolder & "）"
        .Range("A4:D4").Value = Array("テスト", "確かめること", "結果", "詳細")
        .Range("A4:D4").Font.Bold = True
        .Range("A4:D4").Interior.Color = RGB(&HDD, &HEB, &HF7)
        .Columns("A").ColumnWidth = 18
        .Columns("B").ColumnWidth = 50
        .Columns("C").ColumnWidth = 10
        .Columns("D").ColumnWidth = 80
        .Columns("D").WrapText = True
    End With

    m_row = 5
    m_okCount = 0
    m_ngCount = 0
End Sub

' 結果を1行書く
Private Sub AddResult(testName As String, check As String, status As String, detail As String)
    With m_sheet.Rows(m_row)
        .Cells(1, 4).NumberFormat = "@"
        .Cells(1, 1).Value = testName
        .Cells(1, 2).Value = check
        .Cells(1, 3).Value = status
        .Cells(1, 4).Value = Left(detail, 2000)
        .VerticalAlignment = xlTop
        Select Case status
            Case STATUS_OK
                .Cells(1, 3).Interior.Color = RGB(&HC6, &HEF, &HCE)
                m_okCount = m_okCount + 1
            Case STATUS_NG
                .Cells(1, 3).Interior.Color = RGB(&HFF, &HC7, &HCE)
                m_ngCount = m_ngCount + 1
            Case Else
                .Cells(1, 3).Interior.Color = RGB(&HFF, &HEB, &H9C)
        End Select
    End With
    m_row = m_row + 1
End Sub
