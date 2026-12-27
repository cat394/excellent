Attribute VB_Name = "Main"
Option Explicit

' ボタンから呼ぶマクロ。YamlTemplate で値を埋め込み、XmlToBook でブックを作る

' 選んだファイルからブックを作成し、同じフォルダーに同じ名前の.xlsxで保存する。いくつも選んだときは、まとめて作る
Public Sub CreateBook()
    Dim sourcePaths As Variant

    sourcePaths = Application.GetOpenFilename("XML・YAMLファイル,*.xml;*.yaml;*.yml,YAMLファイルだけ,*.yaml;*.yml", MultiSelect:=True)
    If Not IsArray(sourcePaths) Then Exit Sub ' キャンセルしたとき

    If UBound(sourcePaths) = 1 Then
        BuildFromFile CStr(sourcePaths(1)), False
    Else
        CreateBooks sourcePaths
    End If
End Sub

' 選んだファイルのブックをまとめて作る。作れないものがあっても残りを続け、できたブックは閉じて、最後に1回だけ知らせる
Private Sub CreateBooks(sourcePaths As Variant)
    Dim sourcePath As Variant
    Dim fso As Object
    Dim book As Workbook
    Dim existingCount As Long
    Dim createdCount As Long
    Dim failedNames As String
    Dim problemNames As String
    Dim message As String

    Set fso = CreateObject("Scripting.FileSystemObject")
    For Each sourcePath In sourcePaths
        If fso.FileExists(GetBookPath(CStr(sourcePath))) Then existingCount = existingCount + 1
    Next
    If existingCount > 0 Then
        If MsgBox(existingCount & " 件のブックは既にあります。上書きしますか？", vbYesNo + vbQuestion) = vbNo Then Exit Sub
    End If

    Common.SetQuiet True
    For Each sourcePath In sourcePaths
        Set book = BuildFromFile(CStr(sourcePath), True)
        If book Is Nothing Then
            failedNames = failedNames & vbLf & "・" & fso.GetFileName(sourcePath)
        Else
            book.Close SaveChanges:=False
            createdCount = createdCount + 1
            If Common.ProblemCount > 0 Then problemNames = problemNames & vbLf & "・" & fso.GetFileName(sourcePath) & "（" & Common.ProblemCount & " 件）"
        End If
    Next
    Common.SetQuiet False

    message = UBound(sourcePaths) & " 件のうち、" & createdCount & " 件のブックを作成しました。"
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
' overwriteは、同じ名前のファイルがあるときに、確認せずに上書きするか
' YamlTemplateモジュールで値を埋め込み、コンポーネントを展開してから、XmlToBook.BuildBookに渡す
' XMLを選んだときも、コンポーネントを展開するために通す（YAMLの値はないものとして埋め込む）
Private Function BuildFromFile(sourcePath As String, overwrite As Boolean) As Workbook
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

    Set BuildFromFile = XmlToBook.BuildBook(xmlText, GetBookPath(sourcePath), imageFolder, overwrite)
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
