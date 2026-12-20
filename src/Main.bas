Attribute VB_Name = "Main"
Option Explicit

' ボタンから呼ぶマクロ。YamlTemplate で値を埋め込み、XmlToBook でブックを作る

' 選んだファイルからブックを作成し、同じフォルダーに同じ名前の.xlsxで保存する
' YamlTemplateモジュールで値を埋め込み、コンポーネントを展開してから、XmlToBook.BuildBookに渡す
' XMLを選んだときも、コンポーネントを展開するために通す（YAMLの値はないものとして埋め込む）
Public Sub CreateBook()
    Dim sourcePath As Variant
    Dim folderPath As String
    Dim xmlText As String
    Dim imageFolder As String
    Dim reason As String
    Dim rendered As Boolean

    sourcePath = Application.GetOpenFilename("XML・YAMLファイル,*.xml;*.yaml;*.yml")
    If VarType(sourcePath) = vbBoolean Then Exit Sub ' キャンセルしたとき

    Common.StartLog CStr(sourcePath)
    folderPath = Left(sourcePath, InStrRev(sourcePath, "\")) ' 選んだファイルのフォルダー

    If LCase(Right(sourcePath, 4)) = ".xml" Then
        rendered = YamlTemplate.RenderXml(CStr(sourcePath), xmlText, reason)
        imageFolder = folderPath
    Else
        rendered = YamlTemplate.RenderYaml(CStr(sourcePath), xmlText, imageFolder, reason)
    End If
    If Not rendered Then
        Common.Abort reason
        Exit Sub
    End If

    XmlToBook.BuildBook xmlText, Left(sourcePath, InStrRev(sourcePath, ".") - 1) & ".xlsx", imageFolder
End Sub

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
