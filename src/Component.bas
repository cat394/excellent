Attribute VB_Name = "Component"
Option Explicit

' <workbook>の<head>で登録したタグを、コンポーネントファイルの中身に置き換える
'
' book.xml
'   <workbook path="…">
'     <head>
'       <component name="my-table" src="components/my-table.xml"/>
'     </head>
'     <sheet name="…">
'       <my-table address="B4" class="font-bold"> 中身 </my-table>
'     </sheet>
'   </workbook>
'
' components/my-table.xml（一番外側のタグは1つだけにする）
'   <table class="border"><slot/></table>
'
' 置き換えた結果
'   <table class="border font-bold" address="B4"> 中身 </table>
'
' ・使う側の属性は、コンポーネントの一番外側のタグに付ける（同じ名前は使う側で上書き）
' ・classだけは上書きせず、後ろに足す
' ・使う側のタグの中身は、<slot/>の位置に入る

Private Const ERROR_COMPONENT As Long = vbObjectError + 3
Private Const MAX_EXPANSION_COUNT As Long = 10000
Private Const BUILT_IN_TAGS As String = " workbook head sheet column row cell table tr th td img br slot component "

' コンポーネントをすべて置き換える。進められないときはFalseを返し、理由をreasonに入れる
Public Function ExpandComponents(xml As Object, baseFolder As String, reason As String) As Boolean
    Dim components As Object
    Dim headNode As Object
    Dim node As Object
    Dim selector As String
    Dim expansionCount As Long

    On Error GoTo Failed

    Set headNode = xml.selectSingleNode("/workbook/head")
    If headNode Is Nothing Then
        ExpandComponents = True
        Exit Function
    End If

    ' 名前 → コンポーネントファイルの中身
    Set components = CreateObject("Scripting.Dictionary")
    For Each node In headNode.selectNodes("*")
        If node.nodeName = "component" Then
            RegisterComponent components, node, baseFolder
            If selector <> "" Then selector = selector & " | "
            selector = selector & "/workbook/sheet//" & node.getAttribute("name")
        Else
            XmlToBook.LogProblem "<workbook>の<head>には書けないタグです。", node.xml
        End If
    Next
    headNode.parentNode.removeChild headNode

    ' 外側から1つずつ置き換える。中身にあるコンポーネントは、次の回で置き換わる
    If selector <> "" Then
        Do
            Set node = xml.selectSingleNode(selector)
            If node Is Nothing Then Exit Do

            expansionCount = expansionCount + 1
            If expansionCount > MAX_EXPANSION_COUNT Then
                Err.Raise ERROR_COMPONENT, , "コンポーネントの置き換えが終わりません。コンポーネントが自分自身を使っていないか確認してください。"
            End If
            ExpandNode node, components(node.nodeName)
        Loop
    End If

    ExpandComponents = True
    Exit Function

Failed:
    reason = Err.Description
End Function

' <component name="…" src="…"/> を読み、コンポーネントとして登録する
Private Sub RegisterComponent(components As Object, node As Object, baseFolder As String)
    Dim fso As Object
    Dim name As String
    Dim path As String

    Set fso = CreateObject("Scripting.FileSystemObject")
    name = node.getAttribute("name") & ""
    path = node.getAttribute("src") & ""

    If name = "" Then Err.Raise ERROR_COMPONENT, , "<component>にnameがありません。"
    If path = "" Then Err.Raise ERROR_COMPONENT, , "<component name=""" & name & """>にsrcがありません。"
    If Not name Like "[A-Za-z]*" Or name Like "*[!A-Za-z0-9_-]*" Then
        Err.Raise ERROR_COMPONENT, , "コンポーネントの名前は、英字で始まる英数字と - _ にしてください: " & name
    End If
    If InStr(BUILT_IN_TAGS, " " & name & " ") > 0 Then
        Err.Raise ERROR_COMPONENT, , "「" & name & "」は元からあるタグなので、コンポーネントの名前に使えません。"
    End If
    If components.Exists(name) Then Err.Raise ERROR_COMPONENT, , "コンポーネント「" & name & "」が2回登録されています。"

    ' コンポーネントファイルの場所は、テンプレート(XML)のフォルダーが基準
    If Not (Mid(path, 2, 1) = ":" Or Left(path, 2) = "\\") Then path = baseFolder & path
    path = fso.GetAbsolutePathName(path)
    If Not fso.FileExists(path) Then Err.Raise ERROR_COMPONENT, , "コンポーネントのファイルが見つかりません: " & path

    components.Add name, YamlTemplate.RemoveXmlDeclaration(YamlTemplate.ReadUtf8(path))
End Sub

' 使う側のタグ1つを、コンポーネントの中身に置き換える
Private Sub ExpandNode(useNode As Object, componentText As String)
    Dim fragment As Object
    Dim rootNode As Object
    Dim attribute As Object
    Dim slots As Object
    Dim child As Object
    Dim index As Long

    Set fragment = CreateObject("MSXML2.DOMDocument.6.0")
    fragment.async = False
    If Not fragment.loadXML(componentText) Then
        XmlToBook.LogProblem "コンポーネント<" & useNode.nodeName & ">の構文ミス: " & _
                             Replace(fragment.parseError.reason, vbCrLf, ""), fragment.parseError.srcText
        useNode.parentNode.removeChild useNode
        Exit Sub
    End If
    Set rootNode = fragment.documentElement

    ' 使う側の属性を、一番外側のタグに付ける。classだけは後ろに足す
    For Each attribute In useNode.Attributes
        If attribute.nodeName = "class" And rootNode.getAttribute("class") & "" <> "" Then
            rootNode.setAttribute "class", rootNode.getAttribute("class") & " " & attribute.nodeValue
        Else
            rootNode.setAttribute attribute.nodeName, attribute.nodeValue
        End If
    Next

    ' 使う側の中身を、<slot/>の位置に入れる
    Set slots = rootNode.selectNodes("//slot")
    If slots.Length = 0 Then
        If useNode.hasChildNodes Then
            XmlToBook.LogProblem "コンポーネント<" & useNode.nodeName & ">に<slot/>がないため、中身は使われません。", useNode.xml
        End If
    Else
        If slots.Length > 1 Then
            XmlToBook.LogProblem "コンポーネント<" & useNode.nodeName & ">に<slot/>が複数あるため、最初の1つにだけ中身を入れます。", ""
        End If
        If slots(0).parentNode.nodeType = 9 Then Err.Raise ERROR_COMPONENT, , "コンポーネント<" & useNode.nodeName & ">の一番外側を<slot/>にはできません。"

        ' 別の文書のノードはそのまま入れられないので、importNodeで写してから入れる
        For Each child In useNode.childNodes
            slots(0).parentNode.insertBefore fragment.importNode(child, True), slots(0)
        Next
        For index = slots.Length - 1 To 0 Step -1
            slots(index).parentNode.removeChild slots(index)
        Next
    End If

    useNode.parentNode.replaceChild useNode.ownerDocument.importNode(rootNode, True), useNode
End Sub
