Attribute VB_Name = "TestRunner"
Option Explicit

' テストフォルダーのテストと、UnitTests モジュールの単体テストをまとめて実行し、結果を「テスト」シートに一覧にする
' 開発用のブック excellent-dev.xlsm に取り込んで使う
' テストフォルダーの下のフォルダーが1つのテスト。フォルダーと同じ名前のファイルで、するテストを決める
'   名前.yaml と 名前.expected.xml: 値を埋め込んだXMLを比べる（名前.rendered.xml も保存する）
'   名前.yaml と 名前.expected.txt: ログに出た問題を、書いた順と比べる
'   名前.xml（名前.yaml がない）: ブックを作り、問題が0件かを確かめる。見た目は、できたブックで見比べる
'   名前.xml と 名前.expected.txt: ブックを作り、ログに出た問題を、出た順と比べる
' テストフォルダーは、「メニュー」シートの「テストフォルダー」（名前 TestFolder）に書く
' 空のときは、このブックと同じフォルダーの test を使う

Private Const RESULT_SHEET_NAME As String = "テスト"
Private Const STATUS_OK As String = "OK"
Private Const STATUS_NG As String = "NG"
Private Const STATUS_CHECK As String = "目で確認"
Private Const TEST_FOLDER_NAME As String = "TestFolder"
Private Const UNIT_TEST_NAME As String = "unit"

Private m_sheet As Worksheet
Private m_row As Long
Private m_testNumber As Long   ' 番号の左。テストごとに1つ増える
Private m_itemNumber As Long   ' 番号の右。そのテストの中の何件目か
Private m_lastTestName As String
Private m_okCount As Long
Private m_ngCount As Long
Private m_noMessage As Boolean ' 終わりのメッセージを出さない（run-tests.ps1 から実行するとき）
Private m_testNames As String  ' 実行するテストの名前。スペースで区切る。空なら全部

' RunTests を、終わりのメッセージを出さずに実行する。ターミナルから実行する run-tests.ps1 が使う
' testNames に名前をスペースで区切って渡すと、そのテストだけを実行する（component* のようにも書ける。単体テストは unit）
Public Sub RunTestsWithoutMessage(testNames As String)
    m_noMessage = True
    m_testNames = testNames
    RunTests
    m_noMessage = False
    m_testNames = ""
End Sub

Public Sub RunTests()
    Dim fso As Object
    Dim testFolder As String
    Dim folder As Object
    Dim testName As Variant
    Dim foundNames As String
    Dim summary As String
    Dim message As String
    Dim previousScreenUpdating As Boolean

    Set fso = CreateObject("Scripting.FileSystemObject")
    testFolder = GetTestFolder() & "\"
    If Not fso.FolderExists(testFolder) Then
        message = "テストフォルダーが見つかりません: " & testFolder & vbLf & _
                  "「メニュー」シートの「テストフォルダー」に、テストのフォルダーのパスを書いてください。" & vbLf & _
                  "空のときは、このブックと同じフォルダーの test を使います。"
        ' メッセージを出さないときは、エラーにして呼び出した側に伝える
        If m_noMessage Then Err.Raise vbObjectError + 1, , message
        MsgBox message, vbExclamation
        Exit Sub
    End If

    ' ブックを作ったりシートを切り替えたりして画面がちらつくので、終わるまで画面を更新しない
    previousScreenUpdating = Application.ScreenUpdating
    Application.ScreenUpdating = False

    PrepareResultSheet testFolder
    Common.SetQuiet True

    For Each folder In fso.GetFolder(testFolder).SubFolders
        If IsSelected(folder.Name, foundNames) Then
            RunTest fso, folder.Path & "\", folder.Name
        Else
            ' 一部だけを実行しても、番号は全部を実行したときと同じにする
            m_testNumber = m_testNumber + 1
        End If
    Next
    If IsSelected(UNIT_TEST_NAME, foundNames) Then UnitTests.RunUnitTests
    ' 名前の打ち間違いに気づけるように、合うテストがない名前は NG にする
    For Each testName In Split(m_testNames, " ")
        If InStr(foundNames, " " & testName & " ") = 0 Then AddResult CStr(testName), "指定した名前のテストがある", STATUS_NG, "テストフォルダーの下に、この名前のフォルダーがありません。単体テストは " & UNIT_TEST_NAME & " と書きます。"
    Next

    Common.SetQuiet False

    summary = "OK " & m_okCount & " 件、NG " & m_ngCount & " 件"
    If m_testNames <> "" Then summary = summary & "（" & m_testNames & " だけ）"
    m_sheet.Range("A2").Value = Format(Now, "yyyy/mm/dd hh:nn:ss") & "  " & summary & "  （" & testFolder & "）"
    ThisWorkbook.Activate
    m_sheet.Activate
    m_sheet.Range("A1").Select
    On Error Resume Next
    If Not ThisWorkbook.ReadOnly Then ThisWorkbook.Save
    On Error GoTo 0
    Application.ScreenUpdating = previousScreenUpdating

    If m_noMessage Then
        Exit Sub
    ElseIf m_ngCount = 0 Then
        MsgBox "テストが終わりました。" & vbLf & summary, vbInformation
    Else
        MsgBox "テストが終わりました。NG があります。" & vbLf & summary & vbLf & "「" & RESULT_SHEET_NAME & "」シートを見てください。", vbExclamation
    End If
End Sub

' テストフォルダーのパスを返す（最後の \ は付けない）
' 「テストフォルダー」のセルが空なら、このブックと同じフォルダーの test を返す
' エクスプローラーの「パスのコピー」で付く前後の " は外す
Public Function GetTestFolder() As String
    Dim folderPath As String

    On Error Resume Next
    folderPath = ThisWorkbook.Names(TEST_FOLDER_NAME).RefersToRange.Value & ""
    On Error GoTo 0
    folderPath = Trim(Replace(folderPath, """", ""))
    If folderPath = "" Then folderPath = ThisWorkbook.Path & "\test"
    If Right(folderPath, 1) = "\" Then folderPath = Left(folderPath, Len(folderPath) - 1)
    GetTestFolder = folderPath
End Function

' 実行するテストか。合った名前は foundNames に足す
Private Function IsSelected(folderName As String, foundNames As String) As Boolean
    Dim testName As Variant

    If m_testNames = "" Then IsSelected = True
    For Each testName In Split(m_testNames, " ")
        If LCase(folderName) Like LCase(testName) Then
            IsSelected = True
            foundNames = foundNames & " " & testName & " "
        End If
    Next
End Function

' フォルダーにあるファイルで、するテストを決める
Private Sub RunTest(fso As Object, folderPath As String, testName As String)
    Dim basePath As String

    basePath = folderPath & testName
    If fso.FileExists(basePath & ".yaml") Then
        If fso.FileExists(basePath & ".expected.xml") Then
            TestTemplate folderPath, testName
        ElseIf fso.FileExists(basePath & ".expected.txt") Then
            TestProblems folderPath, testName
        Else
            AddResult testName, "期待する結果のファイルがある", STATUS_NG, testName & ".expected.xml か " & testName & ".expected.txt を置いてください。"
        End If
    ElseIf fso.FileExists(basePath & ".xml") Then
        TestBook folderPath, testName
    Else
        AddResult testName, "テストのファイルがある", STATUS_NG, "フォルダーと同じ名前の " & testName & ".yaml か " & testName & ".xml を置いてください。"
    End If
End Sub

' 値を埋め込んだXMLを「名前.expected.xml」と比べる
Private Sub TestTemplate(testFolder As String, testName As String)
    Dim yamlPath As String
    Dim xmlText As String
    Dim templateFolder As String
    Dim reason As String

    On Error GoTo Failed
    yamlPath = testFolder & testName & ".yaml"

    Common.StartLog yamlPath
    If Not YamlTemplate.RenderYaml(yamlPath, xmlText, templateFolder, reason) Then
        Common.Abort reason
        AddResult testName, "値を埋め込める", STATUS_NG, reason
        Exit Sub
    End If
    Common.WriteUtf8 testFolder & testName & ".rendered.xml", xmlText
    Common.Finish "XML", testFolder & testName & ".rendered.xml"

    AddComparison testName, "埋め込んだXMLが " & testName & ".expected.xml と同じ", _
                  FindDifference(xmlText, Common.ReadUtf8(testFolder & testName & ".expected.xml"))
    AddProblemCheck testName
    Exit Sub

Failed:
    AddResult testName, "テストを実行できる", STATUS_NG, Err.Description
End Sub

' わざと間違えたYAMLで、期待した問題がその順にログに出るかを「名前.expected.txt」と比べる
Private Sub TestProblems(testFolder As String, testName As String)
    Dim yamlPath As String
    Dim xmlText As String
    Dim templateFolder As String
    Dim reason As String

    On Error GoTo Failed
    yamlPath = testFolder & testName & ".yaml"

    Common.StartLog yamlPath
    If Not YamlTemplate.RenderYaml(yamlPath, xmlText, templateFolder, reason) Then
        Common.Abort reason
        AddResult testName, "値を埋め込める", STATUS_NG, reason
        Exit Sub
    End If
    Common.Finish "XML", yamlPath
    AddProblemComparison testFolder, testName
    Exit Sub

Failed:
    AddResult testName, "テストを実行できる", STATUS_NG, Err.Description
End Sub

' 「名前.xml」からブックを作り、問題が0件かを確かめる。「名前.expected.txt」があれば、ログに出た問題と比べる
Private Sub TestBook(testFolder As String, testName As String)
    Dim xmlPath As String
    Dim savePath As String
    Dim xmlText As String
    Dim reason As String
    Dim book As Workbook

    On Error GoTo Failed
    xmlPath = testFolder & testName & ".xml"
    savePath = GetSaveFolder(testFolder) & testName & ".xlsx"

    ' 前に作ったブックは、番号を付けて残さないように、先に閉じて消す
    ' 別の場所の同じ名前のブックは、作業中かもしれないので閉じない
    For Each book In Workbooks
        If LCase(book.Name) = LCase(testName & ".xlsx") Then
            If LCase(book.FullName) <> LCase(savePath) Then
                AddResult testName, "ブックを作れる", STATUS_NG, "同じ名前のブック（" & book.FullName & "）が開いているので、閉じてから実行してください。"
                Exit Sub
            End If
            book.Close SaveChanges:=False
            Exit For
        End If
    Next
    If CreateObject("Scripting.FileSystemObject").FileExists(savePath) Then Kill savePath

    Common.StartLog xmlPath
    If Not YamlTemplate.RenderXml(xmlPath, xmlText, reason) Then
        Common.Abort reason
        AddResult testName, "値を埋め込める", STATUS_NG, reason
        Exit Sub
    End If
    XmlToBook.BuildBook xmlText, savePath, testFolder

    If CreateObject("Scripting.FileSystemObject").FileExists(savePath) Then
        AddResult testName, "ブックを作って保存できる", STATUS_OK, savePath
    Else
        AddResult testName, "ブックを作って保存できる", STATUS_NG, "「ログ」シートを見てください。"
    End If
    If CreateObject("Scripting.FileSystemObject").FileExists(testFolder & testName & ".expected.txt") Then
        AddProblemComparison testFolder, testName
        Exit Sub
    End If
    AddProblemCheck testName
    AddResult testName, "各シートの「結果」と「期待する結果」が同じ", STATUS_CHECK, _
              "できたブック（" & testName & ".xlsx）は開いたままにしています。各シートを見比べてください。"
    Exit Sub

Failed:
    AddResult testName, "テストを実行できる", STATUS_NG, Err.Description
End Sub

' 作ったブックを保存するフォルダーを返す（末尾は \）
' run-tests.ps1 は別のExcelで実行するので、前に作ったブックを開いたままだと、テストフォルダーのブックは作り直せない
' ブックは見ずに閉じるので、Windowsの一時フォルダーに保存する
Private Function GetSaveFolder(testFolder As String) As String
    GetSaveFolder = testFolder
    If Not m_noMessage Then Exit Function

    GetSaveFolder = Environ("TEMP") & "\excellent-test\"
    If Dir(GetSaveFolder, vbDirectory) = "" Then MkDir GetSaveFolder
End Function

' StartLog からログに残した問題を「名前.expected.txt」と比べ、結果に書く
Private Sub AddProblemComparison(testFolder As String, testName As String)
    Dim actualText As String
    Dim message As Variant

    For Each message In Common.ProblemMessages()
        actualText = actualText & message & vbLf
    Next
    AddComparison testName, "ログの問題が " & testName & ".expected.txt と同じ（同じ順）", _
                  FindDifference(actualText, Common.ReadUtf8(testFolder & testName & ".expected.txt"))
End Sub

' StartLog からログに残した問題が0件かを、結果に書く
Private Sub AddProblemCheck(testName As String)
    Dim detail As String
    Dim message As Variant

    If Common.ProblemCount() = 0 Then
        AddResult testName, "ログの問題が0件", STATUS_OK, ""
    Else
        For Each message In Common.ProblemMessages()
            detail = detail & message & vbLf
        Next
        AddResult testName, "ログの問題が0件", STATUS_NG, Common.ProblemCount() & " 件: " & vbLf & detail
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
        .Range("A4:E4").Value = Array("番号", "テスト", "確かめること", "結果", "詳細")
        .Range("A4:E4").Font.Bold = True
        .Range("A4:E4").Interior.Color = RGB(&HDD, &HEB, &HF7)
        .Columns("A").ColumnWidth = 8
        .Columns("B").ColumnWidth = 18
        .Columns("C").ColumnWidth = 50
        .Columns("D").ColumnWidth = 10
        .Columns("E").ColumnWidth = 80
        .Columns("E").WrapText = True
    End With

    m_row = 5
    m_testNumber = 0
    m_lastTestName = ""
    m_okCount = 0
    m_ngCount = 0
End Sub

' 単体テストの結果を1行書く（UnitTests モジュールから使う）
Public Sub AddUnitResult(group As String, check As String, passed As Boolean, detail As String)
    If passed Then
        AddResult "単体: " & group, check, STATUS_OK, ""
    Else
        AddResult "単体: " & group, check, STATUS_NG, detail
    End If
End Sub

' 結果を1行書く
Private Sub AddResult(testName As String, check As String, status As String, detail As String)
    If testName <> m_lastTestName Then
        m_testNumber = m_testNumber + 1
        m_itemNumber = 0
        m_lastTestName = testName
    End If
    m_itemNumber = m_itemNumber + 1

    With m_sheet.Rows(m_row)
        ' 番号は日付に、= で始まる文字は数式にしない（例: 「1-2」「=@ が1つだとエラー」）
        .Cells(1, 1).NumberFormat = "@"
        .Cells(1, 3).NumberFormat = "@"
        .Cells(1, 5).NumberFormat = "@"
        .Cells(1, 1).Value = m_testNumber & "-" & m_itemNumber
        .Cells(1, 2).Value = testName
        .Cells(1, 3).Value = check
        .Cells(1, 4).Value = status
        .Cells(1, 5).Value = Left(detail, 2000)
        .VerticalAlignment = xlTop
        Select Case status
            Case STATUS_OK
                .Cells(1, 4).Interior.Color = RGB(&HC6, &HEF, &HCE)
                m_okCount = m_okCount + 1
            Case STATUS_NG
                .Cells(1, 4).Interior.Color = RGB(&HFF, &HC7, &HCE)
                m_ngCount = m_ngCount + 1
            Case Else
                .Cells(1, 4).Interior.Color = RGB(&HFF, &HEB, &H9C)
        End Select
    End With
    m_row = m_row + 1
End Sub
