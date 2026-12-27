Attribute VB_Name = "Main"
Option Explicit

' ボタンから呼ぶマクロ。YamlTemplate で値を埋め込み、XmlToBook でブックを作る

' 前に選んだファイル。「もう一度作る」で使う。Excelを閉じると忘れる
Private m_lastPaths As Variant

' 選んだファイルからブックを作成し、同じフォルダーに同じ名前の.xlsxで保存する。いくつも選んだときは、まとめて作る
' 同じ名前のブックがあれば、前のブックを「名前 (1).xlsx」のように変えて残す
Public Sub CreateBook()
    Dim sourcePaths As Variant

    sourcePaths = Application.GetOpenFilename("XML・YAMLファイル,*.xml;*.yaml;*.yml,YAMLファイルだけ,*.yaml;*.yml", MultiSelect:=True)
    If Not IsArray(sourcePaths) Then Exit Sub ' キャンセルしたとき

    m_lastPaths = sourcePaths
    BuildFiles sourcePaths, False
End Sub

' 前に選んだファイルから、もう一度ブックを作る。前のブックは残さずに入れ替える
' Ctrl+Shift+Rで実行できる（このファイルのAttributeの行で決めている。VBEでは見えない）
Public Sub RebuildBook()
Attribute RebuildBook.VB_ProcData.VB_Invoke_Func = "R\n14"
    If IsArray(m_lastPaths) Then
        BuildFiles m_lastPaths, True
    Else
        CreateBook
    End If
End Sub

Private Sub BuildFiles(sourcePaths As Variant, replaceOld As Boolean)
    If UBound(sourcePaths) = 1 Then
        BuildFromFile CStr(sourcePaths(1)), replaceOld
    Else
        CreateBooks sourcePaths, replaceOld
    End If
End Sub

' 選んだファイルのブックをまとめて作る。作れないものがあっても残りを続け、できたブックは閉じて、最後に1回だけ知らせる
' 入れ替えるときは、開いていたブックは開いたままにする
Private Sub CreateBooks(sourcePaths As Variant, replaceOld As Boolean)
    Dim sourcePath As Variant
    Dim fso As Object
    Dim book As Workbook
    Dim keepOpen As Boolean
    Dim renamedPath As String
    Dim renamedCount As Long
    Dim createdCount As Long
    Dim failedNames As String
    Dim problemNames As String
    Dim message As String

    Set fso = CreateObject("Scripting.FileSystemObject")
    Common.SetQuiet True
    For Each sourcePath In sourcePaths
        renamedPath = ""
        keepOpen = replaceOld And Not XmlToBook.FindOpenBook(GetBookPath(CStr(sourcePath))) Is Nothing
        Set book = BuildFromFile(CStr(sourcePath), replaceOld, renamedPath)
        If renamedPath <> "" Then renamedCount = renamedCount + 1
        If book Is Nothing Then
            failedNames = failedNames & vbLf & "・" & fso.GetFileName(sourcePath)
        Else
            If Not keepOpen Then book.Close SaveChanges:=False
            createdCount = createdCount + 1
            If Common.ProblemCount > 0 Then problemNames = problemNames & vbLf & "・" & fso.GetFileName(sourcePath) & "（" & Common.ProblemCount & " 件）"
        End If
    Next
    Common.SetQuiet False

    message = UBound(sourcePaths) & " 件のうち、" & createdCount & " 件のブックを作成しました。"
    If renamedCount > 0 Then message = message & vbLf & "前のブック " & renamedCount & " 件は、名前に番号を付けて残しました。"
    If failedNames = "" And problemNames = "" Then
        MsgBox message, vbInformation
        Exit Sub
    End If
    message = message & vbLf & "「ログ」シートを確認してください。"
    If failedNames <> "" Then message = message & vbLf & vbLf & "作成できなかったもの:" & failedNames
    If problemNames <> "" Then message = message & vbLf & vbLf & "問題があったもの:" & problemNames
    MsgBox message, vbExclamation
End Sub

' 1つのファイルからブックを作る。保存できたブックを開いたまま返し、できなければNothingを返す
' replaceOldとrenamedPathは、XmlToBook.BuildBookと同じ
' YamlTemplateモジュールで値を埋め込み、コンポーネントを展開してから、XmlToBook.BuildBookに渡す
' XMLを選んだときも、コンポーネントを展開するために通す（YAMLの値はないものとして埋め込む）
Private Function BuildFromFile(sourcePath As String, replaceOld As Boolean, Optional renamedPath As String) As Workbook
    Dim folderPath As String
    Dim xmlText As String
    Dim imageFolder As String
    Dim reason As String
    Dim rendered As Boolean

    Common.StartLog sourcePath
    folderPath = Left(sourcePath, InStrRev(sourcePath, "\")) ' 選んだファイルのフォルダー

    If LCase(Right(sourcePath, 4)) = ".xml" Then
        rendered = YamlTemplate.RenderXml(sourcePath, xmlText, reason)
        imageFolder = folderPath
    Else
        rendered = YamlTemplate.RenderYaml(sourcePath, xmlText, imageFolder, reason)
    End If
    If Not rendered Then
        Common.Abort reason
        Exit Function
    End If

    Set BuildFromFile = XmlToBook.BuildBook(xmlText, GetBookPath(sourcePath), imageFolder, replaceOld, renamedPath)
End Function

' 選んだファイルから作るブックの場所（同じフォルダーの、同じ名前の.xlsx）
Private Function GetBookPath(sourcePath As String) As String
    GetBookPath = Left(sourcePath, InStrRev(sourcePath, ".") - 1) & ".xlsx"
End Function

' テンプレートの確認用。選んだファイルに値を埋め込み、コンポーネントを展開して、「選んだファイルの名前.rendered.xml」として保存する
' ブックは作らないので、Excelへの書き込みとは別に確かめられる
Public Sub CreateXml()
    Dim sourcePath As Variant
    Dim xmlText As String
    Dim templateFolder As String
    Dim reason As String
    Dim rendered As Boolean
    Dim outputPath As String

    sourcePath = Application.GetOpenFilename("XML・YAMLファイル,*.xml;*.yaml;*.yml")
    If VarType(sourcePath) = vbBoolean Then Exit Sub ' キャンセルしたとき

    Common.StartLog CStr(sourcePath)
    If LCase(Right(sourcePath, 4)) = ".xml" Then
        rendered = YamlTemplate.RenderXml(CStr(sourcePath), xmlText, reason)
    Else
        rendered = YamlTemplate.RenderYaml(CStr(sourcePath), xmlText, templateFolder, reason)
    End If
    If Not rendered Then
        Common.Abort reason
        Exit Sub
    End If

    outputPath = Left(sourcePath, InStrRev(sourcePath, ".") - 1) & ".rendered.xml"
    On Error GoTo Failed
    Common.WriteUtf8 outputPath, xmlText
    Common.Finish "XML", outputPath
    Exit Sub

Failed:
    Common.Abort "XMLを保存できませんでした: " & Err.Description
End Sub
