Attribute VB_Name = "XmlToBook"
Option Explicit

Private Const POINTS_PER_PIXEL As Double = 0.75
Private Const LOG_SHEET_NAME As String = "ログ"
Private Const MAX_COLUMN_WIDTH As Double = 255
Private Const MAX_ROW_HEIGHT As Double = 409    ' ポイント
Private Const ERROR_INVALID_INPUT As Long = vbObjectError + 1

' この実行で記録したエラーと警告の件数
Private m_problemCount As Long

' <def-class>で定義したクラスの別名 → 元のクラス
Private m_classDefinitions As Object

' 選択したファイルからブックを作成する
' XMLはそのまま読み、YAMLはtemplateで指定したテンプレートに値を埋め込んでから読む
Public Sub CreateBook()
    Dim textPath As Variant
    Dim folderPath As String
    Dim imageFolder As String
    Dim xmlText As String
    Dim xml As Object
    Dim rootNode As Object
    Dim sheetNodes As Object
    Dim sheetNode As Object
    Dim node As Object
    Dim savePath As String
    Dim reason As String
    Dim book As Workbook
    Dim sheet As Worksheet
    Dim previousAlerts As Boolean
    Dim saveError As String

    textPath = Application.GetOpenFilename("XML・YAMLファイル,*.xml;*.yaml;*.yml")
    If VarType(textPath) = vbBoolean Then Exit Sub ' キャンセルしたとき

    m_problemCount = 0
    folderPath = Left(textPath, InStrRev(textPath, "\")) ' 保存先の基準（選んだファイルのフォルダー）
    WriteLog "開始", CStr(textPath)

    ' imageFolderには、テンプレート(XML)のフォルダーが入る
    If Not ReadSource(CStr(textPath), xmlText, imageFolder, reason) Then
        Abort reason
        Exit Sub
    End If

    ' HTMLの書き方のうち、XMLでは使えないものを直す
    xmlText = Replace(Replace(xmlText, "&nbsp;", "&#160;"), "<br>", "<br/>")

    Set xml = CreateObject("MSXML2.DOMDocument.6.0")
    xml.async = False
    If Not xml.loadXML(xmlText) Then
        ' YAMLのときの行番号は、値を埋め込んだ後のもの。srcTextで場所を探してもらう
        LogProblem xml.parseError.Line & "行目: " & Replace(xml.parseError.reason, vbCrLf, ""), xml.parseError.srcText
        Abort "構文ミスのため、ブックを作成していません。"
        Exit Sub
    End If

    ' ブックを作り始める前に、最後まで進められるかを確かめる
    Set rootNode = xml.documentElement
    If rootNode.nodeName <> "workbook" Then
        Abort "最上位のタグが<workbook>ではありません。"
        Exit Sub
    End If

    ' <workbook>の<head>にある<def-class>を、クラスの別名として読む
    LoadClassDefinitions rootNode

    Set sheetNodes = rootNode.selectNodes("sheet")
    If sheetNodes.Length = 0 Then
        Abort "<sheet>が1つもありません。"
        Exit Sub
    End If

    If Not PrepareSavePath(rootNode, folderPath, savePath, reason) Then
        Abort reason
        Exit Sub
    End If

    Set book = Workbooks.Add(xlWBATWorksheet)

    ' 個々のタグのエラーはProcessNodeで記録して先へ進む。ここで拾うのは想定外のエラーだけ
    On Error GoTo Fatal

    For Each sheetNode In sheetNodes
        ' 1枚目は最初からあるシートを使い、2枚目からは追加する
        If sheet Is Nothing Then
            Set sheet = book.Worksheets(1)
        Else
            Set sheet = book.Worksheets.Add(After:=sheet)
        End If

        ' 使えない文字・長さ・重複などはExcelに判断させる。不正なら作りかけのブックは捨てる
        If Not TryNameSheet(sheet, sheetNode.getAttribute("name") & "") Then
            book.Close SaveChanges:=False
            Abort "シート名が不正です。" & vbLf & "「" & sheetNode.getAttribute("name") & "」"
            Exit Sub
        End If

        ' 値を入れる前に<head>の設定を、行の高さが決まってから画像を処理する
        For Each node In sheetNode.selectNodes("head/*")
            ProcessNode sheet, node, "column row", imageFolder
        Next
        For Each node In sheetNode.selectNodes("*[not(self::head or self::img)]")
            ProcessNode sheet, node, "cell table", imageFolder
        Next
        For Each node In sheetNode.selectNodes("img")
            ProcessNode sheet, node, "img", imageFolder
        Next
    Next

    On Error GoTo 0

    ' 上書きの確認はPrepareSavePathで済んでいるので、Excelの確認は出さない
    previousAlerts = Application.DisplayAlerts
    Application.DisplayAlerts = False
    On Error Resume Next
    book.SaveAs savePath, xlOpenXMLWorkbook
    If Err.Number <> 0 Then saveError = Err.Description
    On Error GoTo 0
    Application.DisplayAlerts = previousAlerts

    If saveError <> "" Then
        LogProblem "保存できませんでした: " & saveError, savePath
        Abort "ブックは作成しましたが、保存できませんでした。" & vbLf & _
              "作成したブックは開いたままなので、手動で保存してください。"
        Exit Sub
    End If

    Finish savePath
    Exit Sub

Fatal:
    LogProblem "想定外のエラー: " & Err.Description, CStr(textPath)
    Abort "想定外のエラーのため、途中で中止しました。" & vbLf & _
          "作成途中のブックは保存せずに開いたままにしています。"
End Sub

' 保存先のパスを決める。進められないときはFalseを返し、理由をreasonに入れる
Private Function PrepareSavePath(rootNode As Object, folderPath As String, savePath As String, reason As String) As Boolean
    Dim fso As Object
    Dim path As String
    Dim fileName As String
    Dim openBook As Workbook

    Set fso = CreateObject("Scripting.FileSystemObject")

    path = rootNode.getAttribute("path") & ""
    If path = "" Then
        reason = "<workbook>にpathがありません。"
        Exit Function
    End If

    ' 相対パスは、選んだファイルのフォルダーが基準
    path = ResolvePath(folderPath, path)

    Select Case LCase(fso.GetExtensionName(path))
        Case "xlsx"
        Case ""
            path = path & ".xlsx"
        Case Else
            reason = "保存先の拡張子は.xlsxにしてください: " & path
            Exit Function
    End Select

    If Not fso.FolderExists(fso.GetParentFolderName(path)) Then
        reason = "保存先のフォルダーがありません: " & fso.GetParentFolderName(path)
        Exit Function
    End If

    ' Excelは、フォルダーが違っても同じ名前のブックを同時に開けない
    fileName = fso.GetFileName(path)
    For Each openBook In Application.Workbooks
        If StrComp(openBook.Name, fileName, vbTextCompare) = 0 Then
            reason = "同じ名前のブック「" & openBook.Name & "」が開いています。閉じてから実行してください。"
            Exit Function
        End If
    Next

    If fso.FileExists(path) Then
        If MsgBox(path & vbLf & "は既にあります。上書きしますか？", vbYesNo + vbQuestion) = vbNo Then
            reason = "上書きしないことを選んだため、中止しました。"
            Exit Function
        End If
    End If

    savePath = path
    PrepareSavePath = True
End Function

' 必須の属性を読み取る。なければエラーにする
Private Function ReadAttribute(node As Object, attributeName As String) As String
    If node.getAttribute(attributeName) & "" = "" Then
        Err.Raise ERROR_INVALID_INPUT, , attributeName & "がありません。"
    End If
    ReadAttribute = node.getAttribute(attributeName)
End Function

' 必須の属性を数値として読み取る。数値でなければエラーにする
Private Function ReadNumber(node As Object, attributeName As String) As Double
    Dim text As String

    text = ReadAttribute(node, attributeName)
    If Not IsNumeric(text) Then
        Err.Raise ERROR_INVALID_INPUT, , attributeName & "は数値で書いてください: " & text
    End If
    ReadNumber = CDbl(text)
End Function

' シートに名前を付ける。Excelが受け付けない名前ならFalseを返す
Private Function TryNameSheet(sheet As Worksheet, sheetName As String) As Boolean
    On Error GoTo Failed
    sheet.Name = sheetName
    TryNameSheet = True
    Exit Function

Failed:
    LogProblem "シート名が不正です: " & sheetName, Err.Description
End Function

' タグを1つ処理する。allowedTagsにないタグと、処理中のエラーは記録して先へ進む
Private Sub ProcessNode(sheet As Worksheet, node As Object, allowedTags As String, imageFolder As String)
    On Error GoTo Failed

    If InStr(" " & allowedTags & " ", " " & node.nodeName & " ") = 0 Then
        Err.Raise ERROR_INVALID_INPUT, , "<" & node.nodeName & ">はここには書けません。"
    End If

    Select Case node.nodeName
        Case "column"
            SetColumnWidth sheet.Columns(ReadAttribute(node, "address")), ReadNumber(node, "width")
        Case "row"
            SetRowHeight sheet.Rows(ReadAttribute(node, "address")), ReadNumber(node, "height")
        Case "cell"
            WriteCell sheet.Range(ReadAttribute(node, "address")), node
        Case "table"
            WriteTable sheet.Range(ReadAttribute(node, "address")).Cells(1, 1), node
        Case "img"
            InsertImage sheet.Range(ReadAttribute(node, "address")), node, imageFolder
    End Select
    Exit Sub

Failed:
    LogProblem Err.Description, node.xml
End Sub

' 行の高さをピクセルで設定する
Private Sub SetRowHeight(target As Range, pixelHeight As Double)
    If pixelHeight < 0 Or pixelHeight * POINTS_PER_PIXEL > MAX_ROW_HEIGHT Then
        Err.Raise ERROR_INVALID_INPUT, , "heightは0から" & Int(MAX_ROW_HEIGHT / POINTS_PER_PIXEL) & "までにしてください。"
    End If
    target.RowHeight = pixelHeight * POINTS_PER_PIXEL
End Sub

' 列の幅をピクセルで設定する
Private Sub SetColumnWidth(target As Range, pixelWidth As Double)
    Dim count As Long
    Dim newWidth As Double

    If pixelWidth < 0 Then Err.Raise ERROR_INVALID_INPUT, , "widthは0以上にしてください。"

    ' 0は列を非表示にする指定
    If pixelWidth = 0 Then
        target.ColumnWidth = 0
        Exit Sub
    End If

    ' 非表示の列は比率を計算できないので、仮の幅を入れておく
    If target.Columns(1).Width = 0 Then target.ColumnWidth = 8

    ' 列幅は文字数でしか設定できないので、実際の幅との比率で近づける
    ' 複数列の幅がそろっていないとColumnWidthはNullになるので、1列目の値を使う
    For count = 1 To 3
        newWidth = target.Columns(1).ColumnWidth * pixelWidth * POINTS_PER_PIXEL / target.Columns(1).Width
        If newWidth > MAX_COLUMN_WIDTH Then newWidth = MAX_COLUMN_WIDTH
        target.ColumnWidth = newWidth
    Next
End Sub

' 表の値とスタイルを左上のセルから順に書き込む
Private Sub WriteTable(startCell As Range, tableNode As Object)
    Dim rowNodes As Object
    Dim rowNode As Object
    Dim cellNode As Object
    Dim otherNode As Object
    Dim rowIndex As Long
    Dim columnIndex As Long
    Dim rowCount As Long
    Dim columnCount As Long

    ' <thead>や<tbody>などは読まないので、書かれていたら知らせる
    For Each otherNode In tableNode.selectNodes("*[not(self::tr)]")
        LogProblem "<table>の中には書けないタグです。<tr>を直接書いてください。", otherNode.xml
    Next

    Set rowNodes = tableNode.selectNodes("tr")
    rowCount = rowNodes.Length
    If rowCount = 0 Then
        LogProblem "<tr>がない表です。", tableNode.xml
        Exit Sub
    End If

    ' 列数は、セルがいちばん多い行に合わせる
    For Each rowNode In rowNodes
        If rowNode.selectNodes("th|td").Length > columnCount Then columnCount = rowNode.selectNodes("th|td").Length
    Next
    If columnCount = 0 Then
        LogProblem "<th>か<td>がない表です。", tableNode.xml
        Exit Sub
    End If

    If startCell.Row + rowCount - 1 > startCell.Worksheet.Rows.Count _
       Or startCell.Column + columnCount - 1 > startCell.Worksheet.Columns.Count Then
        LogProblem "表がシートの端を越えます。", tableNode.xml
        Exit Sub
    End If

    ' ここから先のエラーは、記録して次のセルへ進む
    On Error GoTo Failed

    ' 表全体 → 行 → セルの順に適用し、内側の指定を優先する
    ApplyClass startCell.Resize(rowCount, columnCount), tableNode

    For Each rowNode In rowNodes
        ApplyClass startCell.Offset(rowIndex, 0).Resize(1, columnCount), rowNode

        columnIndex = 0
        For Each cellNode In rowNode.selectNodes("th|td")
            WriteCell startCell.Offset(rowIndex, columnIndex), cellNode
            columnIndex = columnIndex + 1
        Next
        rowIndex = rowIndex + 1
    Next
    Exit Sub

Failed:
    LogProblem Err.Description, tableNode.xml
    Resume Next
End Sub

' 1つのセルに値とスタイルを書き込む
Private Sub WriteCell(target As Range, node As Object)
    Dim cellText As String
    Dim cellType As String

    On Error GoTo Failed

    cellText = ReadCellText(node)
    cellType = node.getAttribute("type") & ""

    Select Case cellType
        Case "text"
            ' 文字列の書式は、値を入れる前に設定しないと効かない
            target.NumberFormat = "@"
            target.Value = cellText
        Case "number"
            If cellText = "" Then
                target.Value = Empty
            ElseIf IsNumeric(cellText) Then
                target.Value = CDbl(cellText)
            Else
                LogProblem "数値として読めないため、文字列で書き込みました: " & cellText, node.xml
                target.Value = "'" & cellText
            End If
        Case "date"
            If cellText = "" Then
                target.Value = Empty
            ElseIf IsDate(cellText) Then
                target.Value = CDate(cellText)
            Else
                LogProblem "日付として読めないため、文字列で書き込みました: " & cellText, node.xml
                target.Value = "'" & cellText
            End If
        Case "formula"
            ' 関数名と区切り文字は英語版の書き方(例: =SUM(A1:A3))
            target.Formula = cellText
        Case Else
            If cellType <> "" Then LogProblem "対応していないtypeです: " & cellType, node.xml
            ' 数式はtype="formula"のときだけにして、= で始まる文字列が意図せず数式になるのを防ぐ
            If Left(cellText, 1) = "=" Then
                target.Value = "'" & cellText
            Else
                target.Value = cellText
            End If
    End Select

    If InStr(cellText, vbLf) > 0 Then target.WrapText = True
    ApplyClass target, node
    Exit Sub

Failed:
    LogProblem Err.Description, node.xml
    Resume Next
End Sub

' セルに入れる文字列を読み取る。<br>は改行にする
Private Function ReadCellText(node As Object) As String
    Dim childNode As Object
    Dim cellText As String

    For Each childNode In node.childNodes
        If childNode.nodeName = "br" Then
            cellText = cellText & vbLf
        Else
            cellText = cellText & childNode.Text
        End If
    Next
    ReadCellText = cellText
End Function

' class属性のスタイルをセル範囲に適用する
Private Sub ApplyClass(target As Range, node As Object)
    Dim className As Variant
    Dim borderSides As Object     ' 線を引く位置（xlEdgeTop など）
    Dim clearBorder As Boolean
    Dim hasBorderOption As Boolean
    Dim borderStyle As Long
    Dim borderWeight As Long
    Dim borderColor As Long

    On Error GoTo Failed

    ' 罫線は、位置・太さ・種類・色を集めてから最後にまとめて引く
    Set borderSides = CreateObject("Scripting.Dictionary")
    borderStyle = xlContinuous
    borderWeight = xlThin
    borderColor = -1 ' 指定なし（自動の色）

    ' class属性がないときはNullになるので、& "" で空文字にする
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        Select Case True
            Case className = "font-bold"
                target.Font.Bold = True
            Case className = "text-center"
                target.HorizontalAlignment = xlCenter
            Case className = "wrap"
                target.WrapText = True
            Case className = "align-top"
                target.VerticalAlignment = xlTop
            Case className = "align-middle"
                target.VerticalAlignment = xlCenter
            Case className = "align-bottom"
                target.VerticalAlignment = xlBottom

            ' 罫線の位置
            Case className = "border"
                AddBorderSides borderSides, Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight, xlInsideVertical, xlInsideHorizontal)
            Case className = "border-outer"
                AddBorderSides borderSides, Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight)
            Case className = "border-t"
                AddBorderSides borderSides, Array(xlEdgeTop)
            Case className = "border-b"
                AddBorderSides borderSides, Array(xlEdgeBottom)
            Case className = "border-l"
                AddBorderSides borderSides, Array(xlEdgeLeft)
            Case className = "border-r"
                AddBorderSides borderSides, Array(xlEdgeRight)
            Case className = "border-0"
                clearBorder = True

            ' 罫線の太さ・種類・色
            Case className = "border-2"
                borderWeight = xlMedium
                hasBorderOption = True
            Case className = "border-4"
                borderWeight = xlThick
                hasBorderOption = True
            Case className = "border-dashed"
                borderStyle = xlDash
                hasBorderOption = True
            Case className = "border-dotted"
                borderStyle = xlDot
                hasBorderOption = True
            Case className = "border-double"
                borderStyle = xlDouble
                hasBorderOption = True
            Case Left(className, 8) = "border-["
                borderColor = ConvertColor(Mid(className, 8))
                hasBorderOption = True

            Case Left(className, 4) = "bg-["
                target.Interior.Color = ConvertColor(Mid(className, 4))
            Case Left(className, 6) = "text-["
                target.Font.Color = ConvertColor(Mid(className, 6))
            Case className <> ""
                LogProblem "対応していないクラスです: " & className, node.xml
        End Select
    Next

    If hasBorderOption And borderSides.Count = 0 Then
        LogProblem "border-2 などの罫線の指定は、border や border-b など線の位置と一緒に書いてください。", node.xml
    End If
    ApplyBorders target, borderSides, clearBorder, borderStyle, borderWeight, borderColor
    Exit Sub

Failed:
    LogProblem Err.Description, node.xml
    Resume Next
End Sub

Private Sub AddBorderSides(borderSides As Object, sides As Variant)
    Dim side As Variant

    For Each side In sides
        borderSides(side) = True
    Next
End Sub

' 罫線を引く。border-0があれば、先にすべての線を消す
Private Sub ApplyBorders(target As Range, borderSides As Object, clearBorder As Boolean, _
                         borderStyle As Long, borderWeight As Long, borderColor As Long)
    Dim side As Variant

    If clearBorder Then
        For Each side In Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight, xlInsideVertical, xlInsideHorizontal)
            If HasBorderSide(target, side) Then target.Borders(side).LineStyle = xlLineStyleNone
        Next
    End If

    For Each side In borderSides.Keys
        If HasBorderSide(target, side) Then
            With target.Borders(side)
                .LineStyle = borderStyle
                ' 二重線に太さを設定すると線の種類が変わることがあるので、太さは設定しない
                If borderStyle <> xlDouble Then .Weight = borderWeight
                If borderColor >= 0 Then
                    .Color = borderColor
                Else
                    .ColorIndex = xlColorIndexAutomatic
                End If
            End With
        End If
    Next
End Sub

' 1列の範囲には縦の内側の線が、1行の範囲には横の内側の線がない
Private Function HasBorderSide(target As Range, side As Variant) As Boolean
    Select Case side
        Case xlInsideVertical
            HasBorderSide = (target.Columns.Count > 1)
        Case xlInsideHorizontal
            HasBorderSide = (target.Rows.Count > 1)
        Case Else
            HasBorderSide = True
    End Select
End Function

' <workbook><head><def-class name="別名" value="クラス …"/></head> を読む
Private Sub LoadClassDefinitions(rootNode As Object)
    Dim node As Object
    Dim className As String
    Dim value As String

    Set m_classDefinitions = CreateObject("Scripting.Dictionary")

    For Each node In rootNode.selectNodes("head/*")
        className = node.getAttribute("name") & ""
        value = Trim(node.getAttribute("value") & "")

        If node.nodeName <> "def-class" Then
            LogProblem "<workbook>の<head>には書けないタグです。", node.xml
        ElseIf className = "" Or value = "" Then
            LogProblem "<def-class>にはnameとvalueを書いてください。", node.xml
        ElseIf InStr(className, " ") > 0 Then
            LogProblem "<def-class>のnameにスペースは使えません: " & className, node.xml
        ElseIf m_classDefinitions.Exists(className) Then
            LogProblem "<def-class>の「" & className & "」が2回定義されています。後の定義は使いません。", node.xml
        Else
            m_classDefinitions.Add className, value
        End If
    Next
End Sub

' class属性に書かれた別名を、元のクラスに置き換える（別名の中の別名は置き換えない）
Private Function ExpandClassNames(classText As String) As String
    Dim className As Variant
    Dim result As String

    For Each className In Split(classText, " ")
        If m_classDefinitions.Exists(className) Then
            result = result & " " & m_classDefinitions(className)
        Else
            result = result & " " & className
        End If
    Next
    ExpandClassNames = Trim(result)
End Function

' カラーコード(例: [#DDEBF7])をExcelの色に変換する
Private Function ConvertColor(colorCode As String) As Long
    ' Likeでは # が「数字1文字」の意味になるので、文字の # は [#] と書く
    If Not colorCode Like "[[][#][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]]" Then
        Err.Raise ERROR_INVALID_INPUT, , "色は[#DDEBF7]のように、#と6桁の16進数で書いてください: " & colorCode
    End If
    ConvertColor = RGB(CLng("&H" & Mid(colorCode, 3, 2)), _
                       CLng("&H" & Mid(colorCode, 5, 2)), _
                       CLng("&H" & Mid(colorCode, 7, 2)))
End Function

' 画像をセルの左上に合わせて挿入する
Private Sub InsertImage(target As Range, node As Object, imageFolder As String)
    Dim imagePath As String
    Dim image As Shape
    Dim pixelWidth As String
    Dim pixelHeight As String

    imagePath = ResolvePath(imageFolder, ReadAttribute(node, "src"))
    If Not CreateObject("Scripting.FileSystemObject").FileExists(imagePath) Then
        Err.Raise ERROR_INVALID_INPUT, , "画像が見つかりません: " & imagePath
    End If

    pixelWidth = node.getAttribute("width") & ""
    pixelHeight = node.getAttribute("height") & ""
    If pixelWidth <> "" And Not IsNumeric(pixelWidth) Then Err.Raise ERROR_INVALID_INPUT, , "widthは数値で書いてください: " & pixelWidth
    If pixelHeight <> "" And Not IsNumeric(pixelHeight) Then Err.Raise ERROR_INVALID_INPUT, , "heightは数値で書いてください: " & pixelHeight

    ' 幅と高さの -1 は、元の大きさで挿入する指定
    Set image = target.Worksheet.Shapes.AddPicture(imagePath, msoFalse, msoTrue, target.Left, target.Top, -1, -1)

    ' 幅と高さの両方が指定されたときだけ、縦横比の固定を外す
    If pixelWidth <> "" And pixelHeight <> "" Then image.LockAspectRatio = msoFalse
    If pixelWidth <> "" Then image.Width = CDbl(pixelWidth) * POINTS_PER_PIXEL
    If pixelHeight <> "" Then image.Height = CDbl(pixelHeight) * POINTS_PER_PIXEL
End Sub

' 相対パスをbaseFolder(末尾は\)を基準にした絶対パスにする（YamlTemplateモジュールからも使う）
Public Function ResolvePath(baseFolder As String, ByVal path As String) As String
    If Not (Mid(path, 2, 1) = ":" Or Left(path, 2) = "\\") Then path = baseFolder & path
    ResolvePath = CreateObject("Scripting.FileSystemObject").GetAbsolutePathName(path)
End Function


' 中止したことを記録して、ユーザーに知らせる
Private Sub Abort(reason As String)
    WriteLog "中止", reason
    SaveLog
    MsgBox reason & vbLf & vbLf & "詳しくは「" & LOG_SHEET_NAME & "」シートを見てください。", vbExclamation
End Sub

' 完了したことを記録して、ユーザーに知らせる
Private Sub Finish(savePath As String)
    WriteLog "終了", savePath & "（問題 " & m_problemCount & " 件）"
    SaveLog

    If m_problemCount = 0 Then
        MsgBox "ブックを作成しました。" & vbLf & savePath, vbInformation
    Else
        MsgBox "ブックを作成しましたが、問題が " & m_problemCount & " 件ありました。" & vbLf & _
               "「" & LOG_SHEET_NAME & "」シートを確認してください。" & vbLf & savePath, vbExclamation
    End If
End Sub

' エラーや警告を記録し、件数を数える（YamlTemplateモジュールからも使う）
Public Sub LogProblem(message As String, detail As String)
    m_problemCount = m_problemCount + 1
    WriteLog message, detail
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
        logSheet.Range("A1:C1").Value = Array("日時", "内容", "詳細")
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
