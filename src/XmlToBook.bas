Attribute VB_Name = "XmlToBook"
Option Explicit

' このマクロのバージョン（CHANGELOG.md と合わせる）
Public Const EXCELLENT_VERSION As String = "1.0.0"

Private Const POINTS_PER_PIXEL As Double = 0.75
Private Const LOG_SHEET_NAME As String = "ログ"
Private Const MAX_COLUMN_WIDTH As Double = 255
Private Const MAX_ROW_HEIGHT As Double = 409    ' ポイント
Private Const MAX_FONT_SIZE As Double = 409    ' ポイント
Private Const ERROR_INVALID_INPUT As Long = vbObjectError + 1

' この実行で記録したエラーと警告の件数
Private m_problemCount As Long
' ログに残した問題の内容（テストで、期待した問題が出たかを確かめる）
Private m_problems As Collection
' Trueのときは、終わりと中止のメッセージを出さない（テストをまとめて実行するとき）
Private m_quiet As Boolean
' ブックを作っている間だけ、画面の更新と自動計算を止める。止める前の設定を取っておく
Private m_fastMode As Boolean
Private m_previousScreenUpdating As Boolean
Private m_previousCalculation As Long

' <class>で定義したクラスの別名 → 元のクラス
Private m_classDefinitions As Object

' <var>で定義した変数の名前(--名前) → 値
Private m_variables As Object

' ボタンから呼ぶ。選んだファイルからブックを作成し、同じフォルダーに同じ名前の.xlsxで保存する
' YamlTemplateモジュールで値を埋め込み、コンポーネントを展開してから、BuildBookに渡す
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

    StartLog CStr(sourcePath)
    folderPath = Left(sourcePath, InStrRev(sourcePath, "\")) ' 選んだファイルのフォルダー

    If LCase(Right(sourcePath, 4)) = ".xml" Then
        rendered = YamlTemplate.RenderXml(CStr(sourcePath), xmlText, reason)
        imageFolder = folderPath
    Else
        rendered = YamlTemplate.RenderYaml(CStr(sourcePath), xmlText, imageFolder, reason)
    End If
    If Not rendered Then
        Abort reason
        Exit Sub
    End If

    BuildBook xmlText, Left(sourcePath, InStrRev(sourcePath, ".") - 1) & ".xlsx", imageFolder
End Sub

' XMLの文字列からブックを作成し、保存する。テンプレートの{{…}}は扱わない
' savePathは保存先、imageFolderは<img>のsrcの基準（末尾は\）
Public Sub BuildBook(ByVal xmlText As String, savePath As String, imageFolder As String)
    Dim xml As Object
    Dim rootNode As Object
    Dim sheetNodes As Object
    Dim sheetNode As Object
    Dim node As Object
    Dim reason As String
    Dim book As Workbook
    Dim sheet As Worksheet
    Dim previousAlerts As Boolean
    Dim saveError As String

    Set xml = ParseXml(xmlText)
    If xml.parseError.errorCode <> 0 Then
        ' YAMLのときの行番号は、値を埋め込んだ後のもの。srcTextで場所を探してもらう
        LogProblem xml.parseError.Line & "行目: " & Replace(xml.parseError.reason, vbCrLf, ""), xml.parseError.srcText
        Abort "構文ミスのため、ブックを作成していません。"
        Exit Sub
    End If

    ' ブックを作り始める前に、最後まで進められるかを確かめる
    Set rootNode = xml.documentElement
    If rootNode.nodeName <> "book" Then
        Abort "最上位のタグが<book>ではありません。"
        Exit Sub
    End If

    ' <book>の<head>にある<class>と<var>を読む
    LoadHeadDefinitions rootNode

    Set sheetNodes = rootNode.selectNodes("sheet")
    If sheetNodes.Length = 0 Then
        Abort "<sheet>が1つもありません。"
        Exit Sub
    End If

    If Not CanSave(savePath, reason) Then
        Abort reason
        Exit Sub
    End If

    Set book = Workbooks.Add(xlWBATWorksheet)

    ' 書き込むたびに画面を描き直したり、計算し直したりすると、大きい表で遅くなる
    StartFastMode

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
            EndFastMode
            book.Close SaveChanges:=False
            Abort "シート名が不正です。" & vbLf & "「" & sheetNode.getAttribute("name") & "」"
            Exit Sub
        End If

        ' 値を入れる前に<head>の設定を、行の高さが決まってから画像を処理する
        For Each node In sheetNode.selectNodes("head/*")
            ProcessNode sheet, node, "column row freeze", imageFolder
        Next
        For Each node In sheetNode.selectNodes("*[not(self::head or self::img)]")
            ProcessNode sheet, node, "cell table", imageFolder
        Next
        For Each node In sheetNode.selectNodes("img")
            ProcessNode sheet, node, "img", imageFolder
        Next
    Next

    On Error GoTo 0

    ' 計算の設定はブックと一緒に保存されるので、保存の前に元に戻す
    EndFastMode

    ' ウィンドウ枠の固定でシートを切り替えているので、1枚目を開いた状態で保存する
    book.Activate
    book.Worksheets(1).Activate

    ' 上書きの確認はCanSaveで済んでいるので、Excelの確認は出さない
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

    Finish "ブック", savePath
    Exit Sub

Fatal:
    EndFastMode
    LogProblem "想定外のエラー: " & Err.Description, savePath
    Abort "想定外のエラーのため、途中で中止しました。" & vbLf & _
          "作成途中のブックは保存せずに開いたままにしています。"
End Sub

' 保存できるかを確かめる。進められないときはFalseを返し、理由をreasonに入れる
Private Function CanSave(savePath As String, reason As String) As Boolean
    Dim fso As Object
    Dim openBook As Workbook

    Set fso = CreateObject("Scripting.FileSystemObject")

    ' Excelは、フォルダーが違っても同じ名前のブックを同時に開けない
    For Each openBook In Application.Workbooks
        If StrComp(openBook.Name, fso.GetFileName(savePath), vbTextCompare) = 0 Then
            reason = "同じ名前のブック「" & openBook.Name & "」が開いています。閉じてから実行してください。"
            Exit Function
        End If
    Next

    If fso.FileExists(savePath) Then
        If MsgBox(savePath & vbLf & "は既にあります。上書きしますか？", vbYesNo + vbQuestion) = vbNo Then
            reason = "上書きしないことを選んだため、中止しました。"
            Exit Function
        End If
    End If

    CanSave = True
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
    Dim target As Range

    On Error GoTo Failed

    If InStr(" " & allowedTags & " ", " " & node.nodeName & " ") = 0 Then
        Err.Raise ERROR_INVALID_INPUT, , "<" & node.nodeName & ">はここには書けません。"
    End If

    Select Case node.nodeName
        Case "column"
            SetColumnWidth sheet.Columns(ReadAttribute(node, "address")), ReadNumber(node, "width")
        Case "row"
            SetRowHeight sheet.Rows(ReadAttribute(node, "address")), ReadNumber(node, "height")
        Case "freeze"
            FreezeAt sheet.Range(ReadAttribute(node, "address"))
        Case "cell"
            ' address はセル1つだけ。結合するときは colspan / rowspan で広げる
            Set target = sheet.Range(ReadAttribute(node, "address"))
            If target.CountLarge > 1 Then
                Err.Raise ERROR_INVALID_INPUT, , "<cell>のaddressにはセルを1つだけ書きます。結合はcolspan / rowspanで書いてください。"
            End If
            WriteCell target.Resize(ReadSpan(node, "rowspan"), ReadSpan(node, "colspan")), node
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
' colspan / rowspan で広がったセルがあると、HTMLと同じように、そこを飛ばして次のセルを置く
Private Sub WriteTable(startCell As Range, tableNode As Object)
    Dim rowNodes As Object
    Dim rowNode As Object
    Dim cellNode As Object
    Dim otherNode As Object
    Dim occupied As Object        ' 埋まったセル（キーは "行,列"）
    Dim placements As Collection  ' 置く場所が決まったセル: Array(セル, 行, 列, 行数, 列数)
    Dim placement As Variant
    Dim rowIndex As Long
    Dim columnIndex As Long
    Dim rowSpan As Long
    Dim columnSpan As Long
    Dim spanRow As Long
    Dim spanColumn As Long
    Dim overlapped As Boolean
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

    ' 各セルを置く場所を決める。上の行から rowspan で伸びてきたセルは飛ばす
    Set occupied = CreateObject("Scripting.Dictionary")
    Set placements = New Collection
    For Each rowNode In rowNodes
        columnIndex = 0
        For Each cellNode In rowNode.selectNodes("th|td")
            Do While occupied.Exists(rowIndex & "," & columnIndex)
                columnIndex = columnIndex + 1
            Loop
            rowSpan = ReadSpan(cellNode, "rowspan")
            columnSpan = ReadSpan(cellNode, "colspan")

            overlapped = False
            For spanRow = rowIndex To rowIndex + rowSpan - 1
                For spanColumn = columnIndex To columnIndex + columnSpan - 1
                    If occupied.Exists(spanRow & "," & spanColumn) Then overlapped = True
                Next
            Next

            If overlapped Then
                LogProblem "colspan / rowspan で広げたセルが、ほかのセルと重なります。", cellNode.xml
            Else
                For spanRow = rowIndex To rowIndex + rowSpan - 1
                    For spanColumn = columnIndex To columnIndex + columnSpan - 1
                        occupied(spanRow & "," & spanColumn) = True
                    Next
                Next
                placements.Add Array(cellNode, rowIndex, columnIndex, rowSpan, columnSpan)
                If columnIndex + columnSpan > columnCount Then columnCount = columnIndex + columnSpan
                If rowIndex + rowSpan > rowCount Then rowCount = rowIndex + rowSpan
            End If
            columnIndex = columnIndex + columnSpan
        Next
        rowIndex = rowIndex + 1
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

    rowIndex = 0
    For Each rowNode In rowNodes
        ApplyClass startCell.Offset(rowIndex, 0).Resize(1, columnCount), rowNode
        rowIndex = rowIndex + 1
    Next

    For Each placement In placements
        Set cellNode = placement(0)
        WriteCell startCell.Offset(placement(1), placement(2)).Resize(placement(3), placement(4)), cellNode
    Next
    Exit Sub

Failed:
    LogProblem Err.Description, tableNode.xml
    Resume Next
End Sub

' colspan / rowspan を読む。書いていなければ1
Private Function ReadSpan(node As Object, attributeName As String) As Long
    Dim text As String

    ReadSpan = 1
    text = node.getAttribute(attributeName) & ""
    If text = "" Then Exit Function

    If text Like "*[!0-9]*" Or Len(text) > 4 Then
        LogProblem attributeName & "は1以上の整数で書いてください: " & text, node.xml
    ElseIf CLng(text) < 1 Then
        LogProblem attributeName & "は1以上の整数で書いてください: " & text, node.xml
    Else
        ReadSpan = CLng(text)
    End If
End Function

' 1つのセル（colspan / rowspan で広げたときは結合する範囲）に値とスタイルを書き込む
Private Sub WriteCell(target As Range, node As Object)
    Dim cellText As String
    Dim cellType As String
    Dim formatText As String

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

    ' リンクを付けるとExcelのリンクの書式になるので、表示形式とクラスより先に付ける
    AddLink target, node

    ' 表示形式はExcelの「セルの書式設定」の「ユーザー定義」と同じ書き方(例: #,##0)
    formatText = node.getAttribute("format") & ""
    If formatText <> "" Then SetNumberFormat target, formatText

    If InStr(cellText, vbLf) > 0 Then target.WrapText = True

    ' colspan / rowspan で広げたセルは、結合して1つのセルにする
    MergeRange target, node

    ApplyClass target, node
    Exit Sub

Failed:
    LogProblem Err.Description, node.xml
    Resume Next
End Sub

' 表示形式を設定する。Excelが受け付けない書き方なら、わかるメッセージにして返す
Private Sub SetNumberFormat(target As Range, formatText As String)
    On Error GoTo Failed
    target.NumberFormatLocal = formatText
    Exit Sub

Failed:
    Err.Raise ERROR_INVALID_INPUT, , "表示形式(format)が正しくありません: " & formatText
End Sub

' セルの中の<a href="…">のリンクを付ける。#で始まるものは、ブックの中の場所(例: #'シート名'!A1)
' Excelのリンクはセル全体に付くので、1つのセルには1つだけ
Private Sub AddLink(target As Range, node As Object)
    Dim linkNodes As Object
    Dim href As String

    Set linkNodes = node.selectNodes(".//a")
    If linkNodes.Length = 0 Then Exit Sub
    If linkNodes.Length > 1 Then LogProblem "1つのセルに付けられるリンクは1つです。最初の<a>だけを使います。", node.xml

    href = linkNodes.Item(0).getAttribute("href") & ""
    If href = "" Then Err.Raise ERROR_INVALID_INPUT, , "<a>にはhrefを書いてください。"

    ' 表示する文字は、書き込んだセルの値をそのまま使う
    If Left(href, 1) = "#" Then
        target.Worksheet.Hyperlinks.Add Anchor:=target, Address:="", SubAddress:=Mid(href, 2)
    Else
        target.Worksheet.Hyperlinks.Add Anchor:=target, Address:=href
    End If
End Sub

' ウィンドウ枠を固定する。targetのセルより上の行と左の列が固定される
' 固定はウィンドウの設定なので、シートを開いてから設定する
Private Sub FreezeAt(target As Range)
    If target.Rows.Count > 1 Or target.Columns.Count > 1 Then
        Err.Raise ERROR_INVALID_INPUT, , "<freeze>のaddressには、セルを1つだけ書いてください。"
    End If

    ' ログのシートを作ると、マクロのブックが前に出ることがあるので、作成中のブックから開く
    target.Worksheet.Parent.Activate
    target.Worksheet.Activate
    With ActiveWindow
        .FreezePanes = False
        .ScrollRow = 1
        .ScrollColumn = 1
        ' A1は固定する行も列もない
        If target.Row = 1 And target.Column = 1 Then Exit Sub
        .SplitColumn = target.Column - 1
        .SplitRow = target.Row - 1
        .FreezePanes = True
    End With
End Sub

' セルに入れる文字列を読み取る。<br>は改行にし、<a>は中の文字にする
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
' 罫線は書いた順に適用する。太さ・種類・色は、直前に書いた位置(border, border-b など)に適用する
Private Sub ApplyClass(target As Range, node As Object)
    Dim className As Variant
    Dim borderSides As Variant ' 直前に書いた罫線の位置（xlEdgeTop などの配列）

    On Error GoTo Failed

    ' class属性がないときはNullになるので、& "" で空文字にする
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        Select Case True
            Case className = "font-bold"
                target.Font.Bold = True
            Case className = "text-left"
                target.HorizontalAlignment = xlLeft
            Case className = "text-center"
                target.HorizontalAlignment = xlCenter
            Case className = "text-right"
                target.HorizontalAlignment = xlRight
            Case className = "wrap"
                target.WrapText = True
            Case className = "align-top"
                target.VerticalAlignment = xlTop
            Case className = "align-middle"
                target.VerticalAlignment = xlCenter
            Case className = "align-bottom"
                target.VerticalAlignment = xlBottom
            Case className = "merge"
                LogProblem "mergeクラスはなくなりました。結合はcolspan / rowspanで書いてください。", node.xml

            ' 罫線の位置: 細い黒の実線をすぐに引く
            Case className = "border"
                borderSides = Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight, xlInsideVertical, xlInsideHorizontal)
                SetBorders target, borderSides, "draw", 0, node
            Case className = "border-outer"
                borderSides = Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight)
                SetBorders target, borderSides, "draw", 0, node
            Case className = "border-t"
                borderSides = Array(xlEdgeTop)
                SetBorders target, borderSides, "draw", 0, node
            Case className = "border-b"
                borderSides = Array(xlEdgeBottom)
                SetBorders target, borderSides, "draw", 0, node
            Case className = "border-l"
                borderSides = Array(xlEdgeLeft)
                SetBorders target, borderSides, "draw", 0, node
            Case className = "border-r"
                borderSides = Array(xlEdgeRight)
                SetBorders target, borderSides, "draw", 0, node
            Case className = "border-0"
                SetBorders target, Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight, xlInsideVertical, xlInsideHorizontal), "clear", 0, node
                borderSides = Empty

            ' 罫線の太さ・種類・色: 直前に書いた位置に適用する
            Case className = "border-2"
                SetBorders target, borderSides, "weight", xlMedium, node
            Case className = "border-4"
                SetBorders target, borderSides, "weight", xlThick, node
            Case className = "border-dashed"
                SetBorders target, borderSides, "style", xlDash, node
            Case className = "border-dotted"
                SetBorders target, borderSides, "style", xlDot, node
            Case className = "border-double"
                SetBorders target, borderSides, "style", xlDouble, node
            Case Left(className, 8) = "border-["
                SetBorders target, borderSides, "color", ConvertColor(Mid(className, 8)), node

            Case Left(className, 4) = "bg-["
                target.Interior.Color = ConvertColor(Mid(className, 4))
            Case Left(className, 6) = "text-[" And Right(className, 3) = "px]"
                target.Font.Size = ConvertFontSize(Mid(className, 6))
            Case Left(className, 6) = "text-["
                target.Font.Color = ConvertColor(Mid(className, 6))
            Case className <> ""
                LogProblem "対応していないクラスです: " & className, node.xml
        End Select
    Next
    Exit Sub

Failed:
    LogProblem Err.Description, node.xml
    Resume Next
End Sub

' セル範囲を結合する。1つのセルのときは何もしない
Private Sub MergeRange(target As Range, node As Object)
    Dim previousAlerts As Boolean
    Dim mergeError As String

    If target.CountLarge = 1 Then Exit Sub

    ' 範囲の全部のセルに値が入っているので、確認を出さずに左上の値だけを残す
    previousAlerts = Application.DisplayAlerts
    Application.DisplayAlerts = False
    On Error Resume Next
    target.Merge
    If Err.Number <> 0 Then mergeError = Err.Description
    On Error GoTo 0
    Application.DisplayAlerts = previousAlerts

    ' 結合できなくても中止せず、ログに残して先へ進む
    If mergeError <> "" Then LogProblem "セルを結合できませんでした: " & mergeError, node.xml
End Sub

' 画面の更新と自動計算を止める
Private Sub StartFastMode()
    m_previousScreenUpdating = Application.ScreenUpdating
    m_previousCalculation = Application.Calculation
    Application.ScreenUpdating = False
    Application.Calculation = xlCalculationManual
    m_fastMode = True
End Sub

' 画面の更新と自動計算を、止める前の設定に戻す
Private Sub EndFastMode()
    If Not m_fastMode Then Exit Sub
    m_fastMode = False
    On Error Resume Next
    Application.Calculation = m_previousCalculation
    Application.ScreenUpdating = m_previousScreenUpdating
End Sub

' sidesの位置の罫線を変える。actionは draw(引く) / clear(消す) / weight(太さ) / style(種類) / color(色)
Private Sub SetBorders(target As Range, sides As Variant, action As String, value As Long, node As Object)
    Dim side As Variant

    If IsEmpty(sides) Then
        LogProblem "罫線の太さ・種類・色は、border や border-b など線の位置の後ろに書いてください。", node.xml
        Exit Sub
    End If

    For Each side In sides
        If HasBorderSide(target, side) Then
            With target.Borders(side)
                Select Case action
                    Case "draw"
                        .LineStyle = xlContinuous
                        .Weight = xlThin
                        .ColorIndex = xlColorIndexAutomatic
                    Case "clear"
                        .LineStyle = xlLineStyleNone
                    Case "weight"
                        ' 二重線に太さを設定すると線の種類が変わることがあるので、二重線の太さは変えない
                        If .LineStyle <> xlDouble Then .Weight = value
                    Case "style"
                        .LineStyle = value
                    Case "color"
                        .Color = value
                End Select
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

' <book><head>の<class name="別名" value="クラス …"/>と<var name="--名前" value="値"/>を読む
' <param>と<import>はテンプレートのためのものなので、ここでは読み飛ばす
Private Sub LoadHeadDefinitions(rootNode As Object)
    Set m_classDefinitions = CreateObject("Scripting.Dictionary")
    Set m_variables = CreateObject("Scripting.Dictionary")
    ReadHeadDefinitions rootNode.selectNodes("head/*"), "book", m_classDefinitions, m_variables
End Sub

' <head>の<class>と<var>を、classes と variables に読み込む。rootName は book か component
' コンポーネントの<head>はYamlTemplateモジュールから読む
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
            Case "param", "import"
                ' YamlTemplateモジュールで使う
            Case "class"
                If definitionName = "" Or value = "" Then
                    LogProblem "<class>にはnameとvalueを書いてください。", node.xml
                ElseIf InStr(definitionName, " ") > 0 Then
                    LogProblem "<class>のnameにスペースは使えません: " & definitionName, node.xml
                ElseIf classes.Exists(definitionName) Then
                    LogProblem "<class>の「" & definitionName & "」が2回定義されています。後の定義は使いません。", node.xml
                Else
                    classes.Add definitionName, value
                End If
            Case "var"
                defaultValue = Trim(node.getAttribute("default") & "")
                If value <> "" And defaultValue <> "" Then
                    LogProblem "<var>にはvalueとdefaultのどちらか1つを書いてください。valueの値を使います。", node.xml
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

' クラスの [--名前] を、<var>で定義した値に置き換える（例: bg-[--brand] → bg-[#1F4E79]）
' 定義がないときは空を返し、ログに残す
Private Function ExpandVariable(ByVal className As String, node As Object) As String
    Dim openPosition As Long
    Dim variableName As String

    openPosition = InStr(className, "[--")
    If openPosition = 0 Or Right(className, 1) <> "]" Then
        ExpandVariable = className
        Exit Function
    End If

    variableName = Mid(className, openPosition + 1, Len(className) - openPosition - 1)
    If m_variables.Exists(variableName) Then
        ExpandVariable = Left(className, openPosition) & m_variables(variableName) & "]"
    Else
        LogProblem "変数「" & variableName & "」は<var>で定義されていません: " & className, node.xml
    End If
End Function

' カラーコード(例: [#DDEBF7])をExcelの色に変換する（単体テストからも使う）
Public Function ConvertColor(colorCode As String) As Long
    ' Likeでは # が「数字1文字」の意味になるので、文字の # は [#] と書く
    If Not colorCode Like "[[][#][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]]" Then
        Err.Raise ERROR_INVALID_INPUT, , "色は[#DDEBF7]のように、#と6桁の16進数で書いてください: " & colorCode
    End If
    ConvertColor = RGB(CLng("&H" & Mid(colorCode, 3, 2)), _
                       CLng("&H" & Mid(colorCode, 5, 2)), _
                       CLng("&H" & Mid(colorCode, 7, 2)))
End Function

' 文字の大きさ(例: [14px])をポイントに変換する（単体テストからも使う）
Public Function ConvertFontSize(sizeText As String) As Double
    Dim pixelSize As String

    pixelSize = Mid(sizeText, 2, Len(sizeText) - 4)
    If Not IsNumeric(pixelSize) Then
        Err.Raise ERROR_INVALID_INPUT, , "文字の大きさは[14px]のように、数値とpxで書いてください: " & sizeText
    End If
    ConvertFontSize = CDbl(pixelSize) * POINTS_PER_PIXEL
    ' Excelの文字の大きさは1ポイントから409ポイントまで
    If ConvertFontSize < 1 Or ConvertFontSize > MAX_FONT_SIZE Then
        Err.Raise ERROR_INVALID_INPUT, , "文字の大きさは2pxから" & Int(MAX_FONT_SIZE / POINTS_PER_PIXEL) & "pxまでにしてください: " & sizeText
    End If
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

' UTF-8のテキストファイルを読む（YamlTemplateモジュールからも使う）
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

' XMLの文字列を読み込む。読めたかどうかは、parseError.errorCodeが0かで確かめる（YamlTemplateモジュールからも使う）
' keepWhiteSpaceをTrueにすると、タグの間の改行や字下げも残す
Public Function ParseXml(ByVal xmlText As String, Optional keepWhiteSpace As Boolean = False) As Object
    Dim xml As Object

    ' HTMLの書き方のうち、XMLでは使えないものを直す
    xmlText = Replace(Replace(RemoveXmlDeclaration(xmlText), "&nbsp;", "&#160;"), "<br>", "<br/>")

    Set xml = CreateObject("MSXML2.DOMDocument.6.0")
    xml.async = False
    xml.preserveWhiteSpace = keepWhiteSpace
    xml.loadXML xmlText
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

' 相対パスをbaseFolder(末尾は\)を基準にした絶対パスにする（YamlTemplateモジュールからも使う）
Public Function ResolvePath(baseFolder As String, ByVal path As String) As String
    If Not (Mid(path, 2, 1) = ":" Or Left(path, 2) = "\\") Then path = baseFolder & path
    ResolvePath = CreateObject("Scripting.FileSystemObject").GetAbsolutePathName(path)
End Function


' 問題の件数を0に戻し、開始を記録する（YamlTemplateモジュールからも使う）
Public Sub StartLog(sourcePath As String)
    m_problemCount = 0
    Set m_problems = New Collection
    WriteLog "開始（excellent " & EXCELLENT_VERSION & "）", sourcePath
End Sub

' 中止したことを記録して、ユーザーに知らせる（YamlTemplateモジュールからも使う）
Public Sub Abort(reason As String)
    WriteLog "中止", reason
    SaveLog
    If m_quiet Then Exit Sub
    MsgBox reason & vbLf & vbLf & "詳しくは「" & LOG_SHEET_NAME & "」シートを見てください。", vbExclamation
End Sub

' 完了したことを記録して、ユーザーに知らせる。whatは作成したもの（ブック、XML）（YamlTemplateモジュールからも使う）
Public Sub Finish(what As String, savePath As String)
    WriteLog "終了", savePath & "（問題 " & m_problemCount & " 件）"
    SaveLog
    If m_quiet Then Exit Sub

    If m_problemCount = 0 Then
        MsgBox what & "を作成しました。" & vbLf & savePath, vbInformation
    Else
        MsgBox what & "を作成しましたが、問題が " & m_problemCount & " 件ありました。" & vbLf & _
               "「" & LOG_SHEET_NAME & "」シートを確認してください。" & vbLf & savePath, vbExclamation
    End If
End Sub

' エラーや警告を記録し、件数を数える（YamlTemplateモジュールからも使う）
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
