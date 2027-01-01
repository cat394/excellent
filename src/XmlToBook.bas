Attribute VB_Name = "XmlToBook"
Option Explicit

Private Const POINTS_PER_CM As Double = 72 / 2.54
Private Const CALLOUT_GAP As Double = 0.4      ' gapを書かない<callout>と、指すセルの間（cm）
Private Const MAX_COLUMN_WIDTH As Double = 255  ' 文字数
Private Const MAX_ROW_HEIGHT As Double = 409    ' ポイント
Private Const MAX_FONT_SIZE As Double = 409    ' ポイント
Private Const MAX_LIST_LENGTH As Long = 255     ' 入力規則のリストに直接書ける文字数
Private Const MAX_ADDRESS_LENGTH As Long = 255  ' Rangeに一度に渡せる番地の文字数
' </span> と <span> の間の空白は、XMLを読むと消える。消えないように、空白の前に入れておく目印（使われない文字）
Private Const SPACE_MARK_CODE As Long = &HE002
Private Const ERROR_INVALID_INPUT As Long = vbObjectError + 1

' ブックを作っている間だけ、画面の更新と自動計算を止める。止める前の設定を取っておく
Private m_fastMode As Boolean
Private m_previousScreenUpdating As Boolean
Private m_previousCalculation As Long

' <class>で定義したクラスの別名 → 元のクラス
Private m_classDefinitions As Object

' <var>で定義した変数の名前(--名前) → 値
Private m_variables As Object

' <rule>で定義した入力規則の名前 → Array(種類, 比べ方, 値1, 値2, エラーのスタイル, エラーを出すか)
Private m_rules As Object

' <condition>で定義した条件付き書式の名前 → 強調表示のCollection
' 強調表示の1つは Array(ReadHighlightの結果, スタイルのCollection（Array(設定の名前, 値)）, <highlight>のXML)
Private m_conditions As Object

' 今のシートで、condition属性を書いたブロック: <condition>の名前 → ブロックのCollection
' Excelのルールが1つになるように、シートの最後にまとめて付ける
Private m_conditionBlocks As Object

' これから書き込む<cell>・<th>・<td>。ApplyCellsで、値、結合、クラスの順にまとめて書き込む
' 1つは Array(範囲, タグ, 行, 列, 行数, 列数)（この形を「ブロック」と呼ぶ。表全体や表の1行もこの形で扱う）
Private m_cells As Collection

' m_cellsの<cell>で埋まったセル（キーは "行,列"）
Private m_occupied As Object

' 今のシートの、列ごとの一番下の行（列番号 → 行）。<cell>と<table>を書くたびに更新し、address="A+2" で使う
Private m_lastRows As Object

' 今のシートの、まだExcelに設定していない行の高さ（行番号 → 高さ）と列の幅（列番号 → 幅）
' <head>の<row>と<column>、クラスのh-とw-で覚え、同じ行や列に2つあるときは大きいほうを残す。シートの最後に設定する
Private m_rowHeights As Object
Private m_columnWidths As Object

' 今のシートの、まだExcelに付けていないセルと表の名前（名前 → Array(範囲, タグ)）。シートの最後に、そのシートの名前として付ける
Private m_names As Object

' 今のシートの、改ページを入れる行（行の番号 → True）。シートの最後に入れる
Private m_pageBreaks As Object

' まだExcelに設定していないスタイル: 設定の名前 → (ブロックの "行,列" → Array(値, ブロック))
Private m_styles As Object

' まだExcelに書き込んでいない値: 書き込み方（text、Value、Formula、FormulaR1C1） → ブロックのCollection。ブロックの後ろに、値を足している
Private m_values As Object

' まだExcelに設定していない<span>の書式: Array(ブロック, セルの文字, <span>の位置のCollection)
Private m_spans As Collection

' まだExcelに引いていない罫線: 線の場所 → Array(ブロック, 位置, "種類|太さ|色")
Private m_borders As Object

' まだ置いていない画像とグラフ: Array(セル, <img>か<chart>)。全部のシートの、行の高さと列の幅が決まってから置く
' m_cellImagesは<cell>・<th>・<td>の中に書いた画像とグラフ、m_imagesはシートに直接書いた画像
Private m_cellImages As Collection
Private m_images As Collection

' まだ置いていないグラフ: Array(セル, <chart>)。画像と同じく、後で置く
Private m_charts As Collection

' まだ置いていない吹き出し: Array(シート, 左上を合わせるセル（書いていなければNothing）, <callout>)。画像と同じく、後で置く
Private m_callouts As Collection

' このマクロで作ったブック: 保存先（小文字） → ブック。Excelを閉じると忘れる
Private m_madeBooks As Object

' XMLの文字列からブックを作成し、保存する。テンプレートの{{…}}は扱わない
' savePathは保存先、imageFolderは<img>のsrcの基準（末尾は\）
' 保存先に前のブックがあれば名前を変えて残し、変えた後の場所をrenamedPathに入れる
' replaceOldをTrueにすると、前のブックを残さずに入れ替える。開いていれば閉じて、同じ見え方で新しいブックを出す
' 保存できたブックを開いたまま返す。できなければNothingを返す
Public Function BuildBook(ByVal xmlText As String, savePath As String, imageFolder As String, Optional replaceOld As Boolean = False, Optional renamedPath As String) As Workbook
    Dim xml As Object
    Dim rootNode As Object
    Dim sheetNodes As Object
    Dim sheetNode As Object
    Dim node As Object
    Dim reason As String
    Dim book As Workbook
    Dim sheet As Worksheet
    Dim chartSheet As Object
    Dim position As Long
    Dim previousAlerts As Boolean
    Dim saveError As String
    Dim view As Variant

    Set xml = Common.ParseXml(MarkSpanSpaces(xmlText))
    If xml.parseError.errorCode <> 0 Then
        ' YAMLのときの行番号は、値を埋め込んだ後のもの。srcTextで場所を探してもらう
        Common.LogProblem xml.parseError.Line & "行目: " & Replace(xml.parseError.reason, vbCrLf, ""), xml.parseError.srcText
        Common.Abort "構文ミスのため、ブックを作成していません。"
        Exit Function
    End If

    Set m_cells = New Collection
    Set m_occupied = CreateObject("Scripting.Dictionary")
    Set m_styles = CreateObject("Scripting.Dictionary")
    Set m_values = CreateObject("Scripting.Dictionary")
    Set m_borders = CreateObject("Scripting.Dictionary")
    Set m_spans = New Collection
    If m_madeBooks Is Nothing Then Set m_madeBooks = CreateObject("Scripting.Dictionary")
    renamedPath = ""

    ' ブックを作り始める前に、最後まで進められるかを確かめる
    Set rootNode = xml.documentElement
    If rootNode.nodeName <> "book" Then
        Common.Abort "最上位のタグが<book>ではありません。"
        Exit Function
    End If

    ' <book>の<head>にある<class>と<var>と<rule>と<condition>を読む
    LoadHeadDefinitions rootNode

    ' グラフシート（type="chart"）は、ほかのシートの表を使うので、後で作る
    Set sheetNodes = rootNode.selectNodes("sheet[not(@type='chart')]")
    If sheetNodes.Length = 0 Then
        Common.Abort "<sheet>が1つもありません。"
        Exit Function
    End If

    If Not CanSave(savePath, reason) Then
        Common.Abort reason
        Exit Function
    End If

    Set book = Workbooks.Add(xlWBATWorksheet)

    ' 書き込むたびに画面を描き直したり、計算し直したりすると、大きい表で遅くなる
    StartFastMode

    ' 個々のタグのエラーはProcessNodeで記録して先へ進む。ここで拾うのは想定外のエラーだけ
    On Error GoTo Fatal

    Set m_cellImages = New Collection
    Set m_images = New Collection
    Set m_charts = New Collection
    Set m_callouts = New Collection

    For Each sheetNode In sheetNodes
        ' 1枚目は最初からあるシートを使い、2枚目からは追加する
        If sheet Is Nothing Then
            Set sheet = book.Worksheets(1)
        Else
            Set sheet = book.Worksheets.Add(After:=sheet)
        End If

        ' 使えない文字・長さ・重複などはExcelに判断させる。不正なら作りかけのブックは捨てる
        If Not TryNameSheet(sheet, sheetNode.getAttribute("name") & "") Then GoTo InvalidName
        ApplySheetClass sheet, sheetNode

        Set m_lastRows = CreateObject("Scripting.Dictionary")
        Set m_conditionBlocks = CreateObject("Scripting.Dictionary")
        Set m_rowHeights = CreateObject("Scripting.Dictionary")
        Set m_columnWidths = CreateObject("Scripting.Dictionary")
        Set m_names = CreateObject("Scripting.Dictionary")
        Set m_pageBreaks = CreateObject("Scripting.Dictionary")

        ' 値を入れる前に、<head>の設定を処理する
        For Each node In sheetNode.selectNodes("head/*")
            ProcessNode sheet, node, "column row freeze print"
        Next
        For Each node In sheetNode.selectNodes("*[not(self::head)]")
            ProcessNode sheet, node, "cell table img chart callout"
        Next
        ApplyCells
        ApplyConditions sheet
        ApplyNames sheet
        ApplySizes sheet
        ApplyPageBreaks sheet
    Next

    ' 画像とグラフは、行の高さと列の幅が決まってから置く。グラフは後ろのシートの表も使えるので、全部のシートを作った後にする
    InsertImages imageFolder
    InsertCharts
    InsertCallouts

    ' グラフシートを作り、書いた順の場所に移す。それより前のシートは、もう書いた順に並んでいる
    For Each sheetNode In rootNode.selectNodes("sheet")
        position = position + 1
        If sheetNode.getAttribute("type") & "" = "chart" Then
            Set chartSheet = InsertChartSheet(book, sheetNode)
            If chartSheet Is Nothing Then
                position = position - 1
            Else
                If Not TryNameSheet(chartSheet, sheetNode.getAttribute("name") & "") Then GoTo InvalidName
                ApplySheetClass chartSheet, sheetNode
                chartSheet.Move After:=book.Sheets(book.Sheets.Count)
                If position < book.Sheets.Count Then chartSheet.Move Before:=book.Sheets(position)
            End If
        End If
    Next

    On Error GoTo 0

    ' 計算の設定はブックと一緒に保存されるので、保存の前に元に戻す
    EndFastMode

    ' ウィンドウ枠の固定でシートを切り替えているので、1枚目を開いた状態で保存する
    book.Activate
    book.Sheets(1).Activate

    ' 前のブックは名前を変えて残すか、入れ替えるので、Excelの上書きの確認は出さない
    previousAlerts = Application.DisplayAlerts
    Application.DisplayAlerts = False
    On Error Resume Next
    ClearSavePath savePath, replaceOld, renamedPath, view
    If Err.Number <> 0 Then
        saveError = "前のブックの名前を変えられません。" & Err.Description
    Else
        book.SaveAs savePath, xlOpenXMLWorkbook
        If Err.Number <> 0 Then saveError = Err.Description
    End If
    On Error GoTo 0
    Application.DisplayAlerts = previousAlerts

    If saveError <> "" Then
        Common.LogProblem "保存できませんでした: " & saveError, savePath
        Common.Abort "ブックは作成しましたが、保存できませんでした。" & vbLf & _
              "作成したブックは開いたままなので、手動で保存してください。"
        Exit Function
    End If

    Set m_madeBooks(LCase(savePath)) = book
    If Not IsEmpty(view) Then ApplyView book, view
    Common.Finish "ブック", savePath, renamedPath, hideSuccess:=replaceOld
    Set BuildBook = book
    Exit Function

InvalidName:
    EndFastMode
    book.Close SaveChanges:=False
    Common.Abort "シート名が不正です。" & vbLf & "「" & sheetNode.getAttribute("name") & "」"
    Exit Function

Fatal:
    EndFastMode
    Common.LogProblem "想定外のエラー: " & Err.Description, savePath
    Common.Abort "想定外のエラーのため、途中で中止しました。" & vbLf & _
          "作成途中のブックは保存せずに開いたままにしています。"
End Function

' savePathに保存できそうかを、ブックを作り始める前に確かめる。できなければreasonに理由を入れる
Private Function CanSave(savePath As String, reason As String) As Boolean
    Dim openBook As Workbook

    ' Excelは、フォルダーが違っても同じ名前のブックを同時に開けない。別の場所のブックは、名前を変えずに止める
    Set openBook = FindOpenBook(savePath)
    If Not openBook Is Nothing Then
        If Not IsOpenedFrom(openBook, savePath) Then
            reason = "同じ名前のブック「" & openBook.Name & "」が開いています。閉じてから実行してください。"
            Exit Function
        End If
    End If
    CanSave = True
End Function

' savePathと同じファイル名の、開いているブックを返す。なければNothing
Public Function FindOpenBook(savePath As String) As Workbook
    Dim openBook As Workbook

    For Each openBook In Application.Workbooks
        If StrComp(openBook.Name, Mid(savePath, InStrRev(savePath, "\") + 1), vbTextCompare) = 0 Then
            Set FindOpenBook = openBook
            Exit Function
        End If
    Next
End Function

' 開いているブックがsavePathのものか
Private Function IsOpenedFrom(openBook As Workbook, savePath As String) As Boolean
    If StrComp(openBook.FullName, savePath, vbTextCompare) = 0 Then
        IsOpenedFrom = True
    ElseIf openBook.FullName Like "http*" And m_madeBooks.Exists(LCase(savePath)) Then
        ' OneDriveのフォルダーでは、FullNameがURLになることがあるので、作ったブックかどうかで見分ける
        IsOpenedFrom = (m_madeBooks(LCase(savePath)) Is openBook)
    End If
End Function

' 保存先を空ける。前のブックは、「名前 (1).xlsx」のように名前を変えて残し、変えた後の場所をrenamedPathに入れる
' replaceOldがTrueなら残さない（後の保存で入れ替わる）。開いていれば、見え方をviewに入れてから閉じる
Private Sub ClearSavePath(savePath As String, replaceOld As Boolean, renamedPath As String, view As Variant)
    Dim fso As Object
    Dim openBook As Workbook
    Dim newPath As String

    Set fso = CreateObject("Scripting.FileSystemObject")
    Set openBook = FindOpenBook(savePath)

    If replaceOld Then
        If Not openBook Is Nothing Then
            view = ReadView(openBook)
            openBook.Close SaveChanges:=False
        End If
        Exit Sub
    End If

    newPath = GetNumberedPath(savePath)
    If Not openBook Is Nothing Then
        ' 開いているファイルの名前は変えられないので、新しい名前で保存し直す。保存していない変更も残る
        openBook.SaveAs newPath
    ElseIf fso.FileExists(savePath) Then
        fso.MoveFile savePath, newPath
    Else
        Exit Sub
    End If
    renamedPath = newPath
End Sub

' ブックのウィンドウの状態、位置、大きさ、開いているシート、表示している位置を読む。グラフのシートを開いているときなど、読めなければ空を返す
Private Function ReadView(book As Workbook) As Variant
    On Error Resume Next
    With book.Windows(1)
        ReadView = Array(.WindowState, .Left, .Top, .Width, .Height, book.ActiveSheet.Name, .ScrollRow, .ScrollColumn)
    End With
End Function

' ReadViewで読んだ見え方にする。同じ名前のシートがなければ、シートと表示位置はそのままにする
Private Sub ApplyView(book As Workbook, view As Variant)
    On Error Resume Next
    With book.Windows(1)
        .WindowState = view(0)
        If view(0) = xlNormal Then
            .Left = view(1)
            .Top = view(2)
            .Width = view(3)
            .Height = view(4)
        End If
        Err.Clear
        book.Sheets(view(5)).Activate
        If Err.Number <> 0 Then Exit Sub
        .ScrollRow = view(6)
        .ScrollColumn = view(7)
    End With
End Sub

' 「名前 (1).xlsx」のような、まだ使っていない名前を返す
Private Function GetNumberedPath(savePath As String) As String
    Dim fso As Object
    Dim dotPosition As Long
    Dim number As Long

    Set fso = CreateObject("Scripting.FileSystemObject")
    dotPosition = InStrRev(savePath, ".")
    Do
        number = number + 1
        GetNumberedPath = Left(savePath, dotPosition - 1) & " (" & number & ")" & Mid(savePath, dotPosition)
    Loop While fso.FileExists(GetNumberedPath) Or Not FindOpenBook(GetNumberedPath) Is Nothing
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
Private Function TryNameSheet(sheet As Object, sheetName As String) As Boolean
    On Error GoTo Failed
    sheet.Name = sheetName
    TryNameSheet = True
    Exit Function

Failed:
    Common.LogProblem "シート名が不正です: " & sheetName, Err.Description
End Function

' タグを1つ処理する。allowedTagsにないタグと、処理中のエラーは記録して先へ進む
Private Sub ProcessNode(sheet As Worksheet, node As Object, allowedTags As String)
    Dim columnSpan As Long

    On Error GoTo Failed

    If InStr(" " & allowedTags & " ", " " & node.nodeName & " ") = 0 Then
        Err.Raise ERROR_INVALID_INPUT, , "<" & node.nodeName & ">はここには書けません。"
    End If

    Select Case node.nodeName
        Case "column"
            KeepColumnWidth sheet.Columns(ReadAttribute(node, "address")), ReadNumber(node, "width")
        Case "row"
            KeepRowHeight sheet.Rows(ReadAttribute(node, "address")), ReadNumber(node, "height")
        Case "freeze"
            FreezeAt ReadCellAddress(sheet, node)
        Case "print"
            SetupPrint sheet, ReadPrint(node, sheet)
        Case "cell"
            columnSpan = ReadSpan(node, "colspan")
            AddCell ReadBlockAddress(sheet, node, columnSpan).Resize(ReadSpan(node, "rowspan"), columnSpan), node
        Case "table"
            WriteTable sheet, node
        Case "img"
            m_images.Add Array(ReadBlockAddress(sheet, node, 1), node)
        Case "chart"
            m_charts.Add Array(ReadBlockAddress(sheet, node, 1), node)
        Case "callout"
            If node.getAttribute("address") & "" = "" Then
                m_callouts.Add Array(sheet, Nothing, node)
            Else
                m_callouts.Add Array(sheet, ReadBlockAddress(sheet, node, 1), node)
            End If
    End Select
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
End Sub

' addressのセルを返す。セルは1つだけで、範囲ならエラーにする
Private Function ReadCellAddress(sheet As Worksheet, node As Object) As Range
    Set ReadCellAddress = sheet.Range(ReadAttribute(node, "address"))
    If ReadCellAddress.CountLarge > 1 Then
        Err.Raise ERROR_INVALID_INPUT, , "<" & node.nodeName & ">のaddressはセルを1つだけ書けます。"
    End If
End Function

' <cell>と<table>と<img>と<chart>と<callout>のaddressのセルを返す
' A+2 は、columnCount列の中で一番下にある、先に書いた<cell>か<table>の2つ下の行にする。何もなければ2行目
Private Function ReadBlockAddress(sheet As Worksheet, node As Object, columnCount As Long) As Range
    Dim text As String
    Dim plusPosition As Long
    Dim columnText As String
    Dim offsetText As String
    Dim firstColumn As Long
    Dim columnIndex As Long
    Dim lastRow As Long

    text = ReadAttribute(node, "address")
    plusPosition = InStr(text, "+")
    If plusPosition = 0 Then
        Set ReadBlockAddress = ReadCellAddress(sheet, node)
        Exit Function
    End If

    columnText = Left(text, plusPosition - 1)
    offsetText = Mid(text, plusPosition + 1)
    If columnText = "" Or columnText Like "*[!A-Za-z]*" Or Not offsetText Like "[1-9]*" Or offsetText Like "*[!0-9]*" Then
        Err.Raise ERROR_INVALID_INPUT, , "addressは、A5 か A+2 の形で書いてください（+ の後ろは1以上の整数）: " & text
    End If

    firstColumn = sheet.Columns(columnText).Column
    For columnIndex = firstColumn To firstColumn + columnCount - 1
        If m_lastRows.Exists(columnIndex) Then
            If m_lastRows(columnIndex) > lastRow Then lastRow = m_lastRows(columnIndex)
        End If
    Next
    Set ReadBlockAddress = sheet.Cells(lastRow + CLng(offsetText), firstColumn)
End Function

' 書いた範囲を、列ごとの一番下の行に反映する
Private Sub UpdateLastRows(ByVal target As Range)
    Dim lastRow As Long
    Dim columnIndex As Long

    lastRow = target.Row + target.Rows.Count - 1
    For columnIndex = target.Column To target.Column + target.Columns.Count - 1
        If Not m_lastRows.Exists(columnIndex) Then
            m_lastRows(columnIndex) = lastRow
        ElseIf m_lastRows(columnIndex) < lastRow Then
            m_lastRows(columnIndex) = lastRow
        End If
    Next
End Sub

' targetの行の高さを、Excelの「行の高さ」と同じポイントで覚える。同じ行に高さが2つあるときは、高いほうを残す
Private Sub KeepRowHeight(ByVal target As Range, ByVal heightValue As Double)
    Dim targetRow As Range

    If heightValue < 0 Or heightValue > MAX_ROW_HEIGHT Then
        Err.Raise ERROR_INVALID_INPUT, , "heightは0から" & MAX_ROW_HEIGHT & "までにしてください。"
    End If
    For Each targetRow In target.Rows
        KeepLarger m_rowHeights, targetRow.Row, heightValue
    Next
End Sub

' targetの列の幅を、Excelの「列の幅」と同じ文字数で覚える。0は列を非表示にする。同じ列に幅が2つあるときは、広いほうを残す
Private Sub KeepColumnWidth(ByVal target As Range, ByVal widthValue As Double)
    Dim targetColumn As Range

    If widthValue < 0 Or widthValue > MAX_COLUMN_WIDTH Then
        Err.Raise ERROR_INVALID_INPUT, , "widthは0から" & MAX_COLUMN_WIDTH & "までにしてください。"
    End If
    For Each targetColumn In target.Columns
        KeepLarger m_columnWidths, targetColumn.Column, widthValue
    Next
End Sub

Private Sub KeepLarger(sizes As Object, ByVal index As Long, ByVal sizeValue As Double)
    If Not sizes.Exists(index) Then
        sizes(index) = sizeValue
    ElseIf sizes(index) < sizeValue Then
        sizes(index) = sizeValue
    End If
End Sub

' セルか表のname属性を覚える。結合したセルは、値のある左上のセルに、表は、表全体に付ける
' 名前はシートごとなので、同じシートで2回目の名前はログに残して付けない（同じ部品を2回置いたことに気付けるように）
Private Sub KeepName(ByVal target As Range, ByVal node As Object)
    Dim nameText As String

    nameText = node.getAttribute("name") & ""
    If nameText = "" Then Exit Sub
    If m_names.Exists(nameText) Then
        Common.LogProblem "名前「" & nameText & "」は、このシートですでに付けています。", node.xml
    Else
        m_names.Add nameText, Array(target, node)
    End If
End Sub

' 覚えた名前を、そのシートの名前としてExcelに付ける。上のセルの式から、下のセルの名前を指せるように、シートの最後に付ける
Private Sub ApplyNames(sheet As Worksheet)
    Dim nameText As Variant
    Dim entry As Variant

    For Each nameText In m_names.Keys
        entry = m_names(nameText)
        If Not TryAddName(sheet, CStr(nameText), entry(0)) Then
            Common.LogProblem "Excelの名前として使えません: " & nameText, entry(1).xml
        End If
    Next
End Sub

' 名前を付ける。セルの番地と同じ名前（tax1）や、- を含む名前のように、Excelが受け付けないときはFalseを返す
Private Function TryAddName(sheet As Worksheet, nameText As String, ByVal target As Range) As Boolean
    On Error GoTo Failed
    sheet.Names.Add Name:=nameText, RefersTo:="='" & Replace(sheet.Name, "'", "''") & "'!" & target.Address
    TryAddName = True
Failed:
End Function

' 覚えた行の高さと列の幅を、Excelに設定する
Private Sub ApplySizes(sheet As Worksheet)
    Dim index As Variant

    For Each index In m_columnWidths.Keys
        sheet.Columns(index).ColumnWidth = m_columnWidths(index)
    Next
    ' 折り返した文字の行の高さは、値を書き込んだときの列の幅で決まっているので、決まった幅で合わせ直す
    If m_columnWidths.Count > 0 Then sheet.UsedRange.EntireRow.AutoFit
    For Each index In m_rowHeights.Keys
        sheet.Rows(index).RowHeight = m_rowHeights(index)
    Next
End Sub

' <sheet>のclassを設定する。使えるのは、シート見出しの色の tab-[…] だけ
Private Sub ApplySheetClass(sheet As Object, sheetNode As Object)
    Dim className As Variant

    On Error GoTo Failed
    For Each className In Split(ExpandClassNames(sheetNode.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), sheetNode.cloneNode(False))
        If Left(className, 5) = "tab-[" Then
            sheet.Tab.Color = ConvertColor(Mid(className, 5))
        End If
    Next
    Exit Sub

Failed:
    Common.LogProblem Err.Description, "<sheet name='" & sheet.Name & "'>"
    Resume Next
End Sub

' 覚えた行の前に、改ページを入れる
Private Sub ApplyPageBreaks(sheet As Worksheet)
    Dim index As Variant

    For Each index In m_pageBreaks.Keys
        sheet.HPageBreaks.Add Before:=sheet.Rows(index)
    Next
End Sub

' <cell>を、これから書き込むセルに足す
' 前の<cell>と重なるときは、後に書いたほうが優先になるように、前の分を先に書き込む
Private Sub AddCell(target As Range, node As Object)
    Dim block As Variant
    Dim rowIndex As Long
    Dim columnIndex As Long
    Dim overlapped As Boolean

    block = Array(target, node, target.Row, target.Column, target.Rows.Count, target.Columns.Count)
    For rowIndex = block(2) To block(2) + block(4) - 1
        For columnIndex = block(3) To block(3) + block(5) - 1
            If m_occupied.Exists(rowIndex & "," & columnIndex) Then overlapped = True
        Next
    Next
    If overlapped Then ApplyCells

    For rowIndex = block(2) To block(2) + block(4) - 1
        For columnIndex = block(3) To block(3) + block(5) - 1
            m_occupied(rowIndex & "," & columnIndex) = True
        Next
    Next
    m_cells.Add block
    UpdateLastRows target
End Sub

' m_cellsのセルを、値 → 結合 → クラスと入力規則 → <span>の順に書き込む
' 値は、縦に続くセルをまとめて書き込む（SetValueで覚え、ApplyValuesで書き込む）
' スタイルと入力規則は、同じ設定のセルをまとめて設定する（SetStyleで覚え、ApplyStylesで設定する）
Private Sub ApplyCells()
    Dim block As Variant

    For Each block In m_cells
        ReadCell block
    Next
    ApplyValues

    ' colspan / rowspan で広げたセルは、結合して1つのセルにする
    For Each block In m_cells
        MergeRange block(0), block(1)
    Next

    For Each block In m_cells
        ApplyClass block
        ApplyRule block
        KeepCondition block
    Next
    ApplyStyles

    ' セルの書式を付けると、文字の一部の書式は消えるので、最後に付ける
    ApplySpans

    Set m_cells = New Collection
    m_occupied.RemoveAll
End Sub

' 表の値とスタイルを書き込む
' colspan / rowspan で広がったセルがあると、HTMLと同じように、そこを飛ばして次のセルを置く
Private Sub WriteTable(sheet As Worksheet, tableNode As Object)
    Dim startCell As Range
    Dim rowNodes As Object
    Dim rowNode As Object
    Dim cellNode As Object
    Dim otherNode As Object
    Dim occupied As Object        ' 埋まったセル（キーは "行,列"）
    Dim placements As Collection  ' 置く場所が決まったセル: Array(セル, 行, 列, 行数, 列数)
    Dim placement As Variant
    Dim target As Range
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
        Common.LogProblem "<table>の中には書けないタグです。<tr>を直接書いてください。", otherNode.xml
    Next

    Set rowNodes = tableNode.selectNodes("tr")
    rowCount = rowNodes.Length
    If rowCount = 0 Then Exit Sub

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
                Common.LogProblem "colspan / rowspan で広げたセルが、ほかのセルと重なります。", cellNode.xml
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

    If columnCount = 0 Then Exit Sub

    Set startCell = ReadBlockAddress(sheet, tableNode, columnCount)

    ' ここから先のエラーは、記録して次のセルへ進む
    On Error GoTo Failed

    ' 表の前に書いた<cell>と重なったり、罫線を共有したりしても、書いた順に優先されるように先に書き込む
    ApplyCells

    ' 表全体 → 行 → セルの順に適用し、内側の指定を優先する
    Set target = startCell.Resize(rowCount, columnCount)
    UpdateLastRows target
    KeepName target, tableNode
    ApplyClass Array(target, tableNode, startCell.Row, startCell.Column, rowCount, columnCount)
    ApplyStyles

    rowIndex = 0
    For Each rowNode In rowNodes
        Set target = startCell.Offset(rowIndex, 0).Resize(1, columnCount)
        ApplyClass Array(target, rowNode, startCell.Row + rowIndex, startCell.Column, 1, columnCount)
        rowIndex = rowIndex + 1
    Next
    ApplyStyles

    For Each placement In placements
        Set target = startCell.Offset(placement(1), placement(2)).Resize(placement(3), placement(4))
        m_cells.Add Array(target, placement(0), startCell.Row + placement(1), startCell.Column + placement(2), placement(3), placement(4))
    Next
    ApplyCells

    ' filter="true" の行から表の一番下の行までに、フィルターを付ける（1つのシートに1つだけなので、最初のものを使う）
    rowIndex = 0
    For Each rowNode In rowNodes
        If rowNode.getAttribute("filter") & "" = "true" And Not sheet.AutoFilterMode Then
            startCell.Offset(rowIndex, 0).Resize(rowCount - rowIndex, columnCount).AutoFilter
        End If
        rowIndex = rowIndex + 1
    Next
    Exit Sub

Failed:
    Common.LogProblem Err.Description, tableNode.xml
    Resume Next
End Sub

' colspan / rowspan を読む。書いていなければ1
Private Function ReadSpan(node As Object, attributeName As String) As Long
    Dim text As String

    ReadSpan = 1
    text = node.getAttribute(attributeName) & ""
    If text = "" Then Exit Function

    If text Like "*[!0-9]*" Or Len(text) > 4 Then
        Common.LogProblem attributeName & "は1以上の整数で書いてください: " & text, node.xml
    ElseIf CLng(text) < 1 Then
        Common.LogProblem attributeName & "は1以上の整数で書いてください: " & text, node.xml
    Else
        ReadSpan = CLng(text)
    End If
End Function

' 1つのセル（colspan / rowspan で広げたときは結合する範囲）の値と表示形式を読んで、覚える
Private Sub ReadCell(block As Variant)
    Dim node As Object
    Dim cellText As String
    Dim cellType As String
    Dim formatText As String
    Dim spans As Collection
    Dim imageNode As Object

    On Error GoTo Failed

    Set node = block(1)
    KeepName block(0).Cells(1, 1), block(1)
    For Each imageNode In node.selectNodes("img|chart")
        m_cellImages.Add Array(block(0), imageNode)
    Next
    Set spans = New Collection
    cellText = ReadCellText(node, spans)
    If spans.Count > 0 Then m_spans.Add Array(block, cellText, spans)
    cellType = node.getAttribute("type") & ""
    formatText = node.getAttribute("format") & ""

    Select Case cellType
        Case "text"
            SetValue block, "text", cellText
        Case "number"
            If cellText = "" Then
                SetValue block, "Value", Empty
            ElseIf IsNumeric(cellText) Then
                SetValue block, "Value", CDbl(cellText)
            Else
                Common.LogProblem "数値として読めないため、文字列で書き込みました: " & cellText, node.xml
                SetValue block, "Value", "'" & cellText
            End If
        Case "date"
            If cellText = "" Then
                SetValue block, "Value", Empty
            ElseIf IsDate(cellText) Then
                SetValue block, "Value", CDate(cellText)
            Else
                Common.LogProblem "日付として読めないため、文字列で書き込みました: " & cellText, node.xml
                SetValue block, "Value", "'" & cellText
            End If
        Case "formula", "formula-r1c1"
            ' 関数名と区切り文字は英語版の書き方(例: =SUM(A1:A3))。formula-r1c1は、R1C1形式(例: =RC[-3]*RC[-1])
            ' formatがない数式には、Excelが参照先の表示形式を付けることがあるので、前のセルの後、次のセルの前に書き込む
            If formatText = "" Then ApplyValues
            If cellType = "formula" Then SetValue block, "Formula", cellText Else SetValue block, "FormulaR1C1", cellText
            If formatText = "" Then ApplyValues
        Case Else
            If cellType <> "" Then Common.LogProblem "対応していないtypeです: " & cellType, node.xml
            ' 数式はtype="formula"のときだけにして、= で始まる文字列が意図せず数式になるのを防ぐ
            If Left(cellText, 1) = "=" Then
                SetValue block, "Value", "'" & cellText
            Else
                SetValue block, "Value", cellText
            End If
    End Select

    ' 表示形式はExcelの「セルの書式設定」の「ユーザー定義」と同じ書き方(例: #,##0)
    If formatText <> "" Then SetStyle block, "NumberFormatLocal", formatText

    If InStr(cellText, vbLf) > 0 Then SetStyle block, "WrapText", True
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' 値を1つ覚える。kindは書き込み方で、text（文字列の書式にしてから書き込む）、Value、Formula、FormulaR1C1 のどれか
Private Sub SetValue(block As Variant, kind As String, cellValue As Variant)
    If Not m_values.Exists(kind) Then m_values.Add kind, New Collection
    m_values(kind).Add Array(block(0), block(1), block(2), block(3), block(4), block(5), cellValue)
End Sub

' 覚えた値とリンクを書き込んでから、覚えたスタイルを設定する
Private Sub ApplyValues()
    Dim kind As Variant
    Dim block As Variant

    ' 文字列の書式は、値を入れる前に設定しないと効かない
    If m_values.Exists("text") Then ApplyStyleGroup "NumberFormat", "@", m_values("text")
    For Each kind In Array("text", "Value", "Formula", "FormulaR1C1")
        If m_values.Exists(kind) Then WriteValues m_values(kind), CStr(kind)
    Next

    ' リンクを付けるとExcelのリンクの書式になるので、表示形式とクラスより先に付ける
    For Each kind In m_values.Keys
        For Each block In m_values(kind)
            AddLink block
        Next
    Next
    m_values.RemoveAll
    ApplyStyles
End Sub

' 値を付けたブロックを書き込む。縦に続くブロックは、配列にして1回で書き込む（単体テストからも使う）
' kindは書き込み方で、text と Value は値、Formula と FormulaR1C1 は数式として書き込む
' まとめて書き込めないときは1つずつ書き込み、書き込めなかったタグをログに残す
Public Sub WriteValues(ByVal blocks As Collection, kind As String)
    Dim run As Variant
    Dim block As Variant
    Dim values() As Variant
    Dim rowIndex As Long
    Dim columnIndex As Long
    Dim reason As String

    For Each run In JoinBlocks(blocks)
        reason = ""
        If run(4).Count > 1 Then
            ReDim values(1 To run(2), 1 To run(3))
            For Each block In run(4)
                For rowIndex = 1 To block(4)
                    For columnIndex = 1 To block(5)
                        values(block(2) - run(0) + rowIndex, columnIndex) = block(6)
                    Next
                Next
            Next
            TryWriteValue run(4)(1)(0).Cells(1, 1).Resize(run(2), run(3)), values, kind, reason
        End If
        If run(4).Count = 1 Or reason <> "" Then
            For Each block In run(4)
                If Not TryWriteValue(block(0), block(6), kind, reason) Then Common.LogProblem reason, block(1).xml
            Next
        End If
    Next
End Sub

' 値か数式を、Excelに書き込む。書き込めないときはFalseを返し、理由をreasonに入れる
Private Function TryWriteValue(ByVal target As Range, cellValue As Variant, kind As String, reason As String) As Boolean
    On Error GoTo Failed
    Select Case kind
        Case "Formula"
            target.Formula = cellValue
        Case "FormulaR1C1"
            target.FormulaR1C1 = cellValue
        Case Else
            target.Value = cellValue
    End Select
    TryWriteValue = True
    Exit Function

Failed:
    reason = Err.Description
    If reason = "" Then reason = "値を書き込めませんでした。"
End Function

' スタイルを1つ覚える。同じブロックに同じ設定をもう一度すると、後のほうを使う
' styleNameは、RangeのプロパティをFont.Boldのように書いたもの。入力規則はruleで、値は<rule>の名前
' 罫線はborder.位置.列で、値は "種類|太さ|色"
Private Sub SetStyle(block As Variant, styleName As String, styleValue As Variant)
    If Not m_styles.Exists(styleName) Then m_styles.Add styleName, CreateObject("Scripting.Dictionary")
    m_styles(styleName)(block(2) & "," & block(3)) = Array(styleValue, block)
End Sub

' 覚えたスタイルを、設定と値が同じブロックごとにまとめて設定する
Private Sub ApplyStyles()
    Dim styleName As Variant
    Dim entry As Variant
    Dim groups As Object  ' 値 → Array(値, ブロックのCollection)
    Dim group As Variant

    For Each entry In m_borders.Items
        SetStyle entry(0), "border." & entry(1) & "." & entry(0)(3), entry(2)
    Next
    m_borders.RemoveAll

    For Each styleName In m_styles.Keys
        Set groups = CreateObject("Scripting.Dictionary")
        For Each entry In m_styles(styleName).Items
            If Not groups.Exists(CStr(entry(0))) Then groups.Add CStr(entry(0)), Array(entry(0), New Collection)
            groups(CStr(entry(0)))(1).Add entry(1)
        Next
        For Each group In groups.Items
            ApplyStyleGroup CStr(styleName), group(0), group(1)
        Next
    Next
    m_styles.RemoveAll
End Sub

' 同じスタイルのブロックを、まとめて設定する（単体テストからも使う）
' まとめて設定できないときは1つずつ設定し、設定できなかったタグをログに残す
Public Sub ApplyStyleGroup(styleName As String, styleValue As Variant, ByVal blocks As Collection)
    Dim sheet As Worksheet
    Dim areaText As Variant
    Dim block As Variant
    Dim reason As String

    Set sheet = blocks(1)(0).Worksheet
    For Each areaText In JoinAddresses(sheet, blocks)
        If Not TryApplyStyle(sheet.Range(areaText), styleName, styleValue, reason) Then Exit For
    Next
    If reason = "" Then Exit Sub

    For Each block In blocks
        If Not TryApplyStyle(block(0), styleName, styleValue, reason) Then Common.LogProblem reason, block(1).xml
    Next
End Sub

' スタイルを1つ、Excelに設定する。設定できないときはFalseを返し、理由をreasonに入れる
Private Function TryApplyStyle(ByVal target As Range, styleName As String, styleValue As Variant, reason As String) As Boolean
    Dim dotPosition As Long
    Dim owner As Object

    On Error GoTo Failed
    dotPosition = InStr(styleName, ".")
    If styleName = "rule" Then
        AddValidation target, m_rules(styleValue)
    ElseIf Left(styleName, 7) = "border." Then
        DrawJoinedBorders target, CLng(Split(styleName, ".")(1)), Split(styleValue, "|")
    ElseIf dotPosition > 0 Then
        ' Font.Bold → target.Font の Bold
        Set owner = CallByName(target, Left(styleName, dotPosition - 1), VbGet)
        CallByName owner, Mid(styleName, dotPosition + 1), VbLet, styleValue
    Else
        CallByName target, styleName, VbLet, styleValue
    End If
    TryApplyStyle = True
    Exit Function

Failed:
    reason = Err.Description
    If styleName = "NumberFormatLocal" Then reason = "表示形式(format)が正しくありません: " & styleValue
    If reason = "" Then reason = "スタイルを設定できませんでした: " & styleName
End Function

' 縦に続くブロックを1つの範囲にまとめ、Array(行, 列, 行数, 列数, まとめたブロックのCollection) を並べて返す
Private Function JoinBlocks(blocks As Collection) As Collection
    Dim runs As Object  ' "列,列数" → 縦に続いている範囲
    Dim areas As Collection
    Dim block As Variant
    Dim run As Variant
    Dim key As String

    Set runs = CreateObject("Scripting.Dictionary")
    Set areas = New Collection
    For Each block In blocks
        key = block(3) & "," & block(5)
        run = Array(block(2), block(3), block(4), block(5), New Collection)
        If runs.Exists(key) Then
            If runs(key)(0) + runs(key)(2) = block(2) Then
                run = runs(key)
                run(2) = run(2) + block(4)
            Else
                areas.Add runs(key)
            End If
        End If
        run(4).Add block
        runs(key) = run
    Next
    For Each run In runs.Items
        areas.Add run
    Next
    Set JoinBlocks = areas
End Function

' ブロックの番地を "A1:A3,C1" のようにカンマでつないで返す（単体テストからも使う）
' Rangeに渡せる長さを超えるときは、いくつかに分ける
Public Function JoinAddresses(sheet As Worksheet, blocks As Collection) As Collection
    Dim run As Variant
    Dim areaText As String
    Dim joined As String
    Dim result As Collection

    Set result = New Collection
    For Each run In JoinBlocks(blocks)
        areaText = sheet.Cells(run(0), run(1)).Resize(run(2), run(3)).Address(False, False)
        If joined = "" Then
            joined = areaText
        ElseIf Len(joined) + 1 + Len(areaText) > MAX_ADDRESS_LENGTH Then
            result.Add joined
            joined = areaText
        Else
            joined = joined & "," & areaText
        End If
    Next
    If joined <> "" Then result.Add joined
    Set JoinAddresses = result
End Function

' link属性のリンクを、セル全体に付ける。空なら付けない
' #で始まるものは、ブックの中の場所(例: #'シート名'!A1)
Private Sub AddLink(block As Variant)
    Dim target As Range
    Dim linkText As String

    linkText = block(1).getAttribute("link") & ""
    If linkText = "" Then Exit Sub

    On Error GoTo Failed
    Set target = block(0)

    ' 表示する文字は、書き込んだセルの値をそのまま使う
    If Left(linkText, 1) = "#" Then
        target.Worksheet.Hyperlinks.Add Anchor:=target, Address:="", SubAddress:=Mid(linkText, 2)
    Else
        target.Worksheet.Hyperlinks.Add Anchor:=target, Address:=linkText
    End If
    Exit Sub

Failed:
    Common.LogProblem Err.Description, block(1).xml
End Sub

' ウィンドウ枠を固定する。targetのセルより上の行と左の列が固定される
' 固定はウィンドウの設定なので、シートを開いてから設定する
Private Sub FreezeAt(target As Range)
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

' <print>を読み、Excel の「ページ設定」の設定を返す。キーは PageSetup のプロパティの名前（単体テストからも使う）
' 書いていない属性は入れない（Excel の初期設定のまま）。値に誤りがあればエラーにし、どの設定もしない
'   area="A1:F40"  orientation="portrait|landscape"  paper="a3|a4|a5|b4|b5|letter|legal"
'   scale="10から400"（%）、または fit-width / fit-height（ページ数。片方だけなら、もう一方は自動）
'   title-rows="1:3"  title-columns="A:B"  center="horizontal vertical"（スペース区切り）
'   margin-top / margin-bottom / margin-left / margin-right / margin-header / margin-footer（cm。「余白」タブと同じ数値）
'   子の<header>と<footer>に<left>・<center>・<right>を書くと、ヘッダーとフッター（ReadHeaderText）
Public Function ReadPrint(node As Object, sheet As Worksheet) As Object
    Dim settings As Object
    Dim text As String
    Dim word As Variant
    Dim sectionNode As Object
    Dim partNode As Object
    Dim key As String

    Set settings = CreateObject("Scripting.Dictionary")

    text = node.getAttribute("area") & ""
    If text <> "" Then settings.Add "PrintArea", sheet.Range(text).Address

    Select Case node.getAttribute("orientation") & ""
        Case ""
        Case "portrait"
            settings.Add "Orientation", xlPortrait
        Case "landscape"
            settings.Add "Orientation", xlLandscape
        Case Else
            Err.Raise ERROR_INVALID_INPUT, , "<print>の対応していないorientationです: " & node.getAttribute("orientation")
    End Select

    Select Case node.getAttribute("paper") & ""
        Case ""
        Case "a3": settings.Add "PaperSize", xlPaperA3
        Case "a4": settings.Add "PaperSize", xlPaperA4
        Case "a5": settings.Add "PaperSize", xlPaperA5
        Case "b4": settings.Add "PaperSize", xlPaperB4
        Case "b5": settings.Add "PaperSize", xlPaperB5
        Case "letter": settings.Add "PaperSize", xlPaperLetter
        Case "legal": settings.Add "PaperSize", xlPaperLegal
        Case Else
            Err.Raise ERROR_INVALID_INPUT, , "<print>の対応していないpaperです: " & node.getAttribute("paper")
    End Select

    ' 「拡大/縮小」と「次のページ数に合わせて印刷」は、どちらか一方だけ
    If node.getAttribute("scale") & "" <> "" Then
        If node.getAttribute("fit-width") & "" <> "" Or node.getAttribute("fit-height") & "" <> "" Then
            Err.Raise ERROR_INVALID_INPUT, , "<print>のscaleとfit-width / fit-heightは、どちらか一方だけ書けます。"
        End If
        settings.Add "Zoom", ReadWholeNumber(node, "scale", 10, 400)
    ElseIf node.getAttribute("fit-width") & "" <> "" Or node.getAttribute("fit-height") & "" <> "" Then
        settings.Add "Zoom", False
        settings.Add "FitToPagesWide", ReadFitPages(node, "fit-width")
        settings.Add "FitToPagesTall", ReadFitPages(node, "fit-height")
    End If

    text = node.getAttribute("title-rows") & ""
    If text <> "" Then settings.Add "PrintTitleRows", sheet.Rows(text).Address
    text = node.getAttribute("title-columns") & ""
    If text <> "" Then settings.Add "PrintTitleColumns", sheet.Columns(text).Address

    ' margin-top → TopMargin。Excel にはポイントで渡す
    For Each word In Array("top", "bottom", "left", "right", "header", "footer")
        text = node.getAttribute("margin-" & word) & ""
        If text <> "" Then
            If Not IsNumeric(text) Then Err.Raise ERROR_INVALID_INPUT, , "margin-" & word & "は0以上の数値で書いてください: " & text
            If CDbl(text) < 0 Then Err.Raise ERROR_INVALID_INPUT, , "margin-" & word & "は0以上の数値で書いてください: " & text
            settings.Add StrConv(word, vbProperCase) & "Margin", Application.CentimetersToPoints(CDbl(text))
        End If
    Next

    For Each word In Split(node.getAttribute("center") & "", " ")
        Select Case word
            Case ""
            Case "horizontal"
                If Not settings.Exists("CenterHorizontally") Then settings.Add "CenterHorizontally", True
            Case "vertical"
                If Not settings.Exists("CenterVertically") Then settings.Add "CenterVertically", True
            Case Else
                Err.Raise ERROR_INVALID_INPUT, , "<print>の対応していないcenterです: " & word
        End Select
    Next

    ' <footer>の<left> → LeftFooter
    For Each sectionNode In node.childNodes
        If sectionNode.nodeName <> "#comment" Then
            If sectionNode.nodeName <> "header" And sectionNode.nodeName <> "footer" Then
                Err.Raise ERROR_INVALID_INPUT, , "<print>の中には<header>と<footer>だけを書けます。"
            End If
            For Each partNode In sectionNode.childNodes
                If partNode.nodeName <> "#comment" Then
                    If InStr(" left center right ", " " & partNode.nodeName & " ") = 0 Then
                        Err.Raise ERROR_INVALID_INPUT, , "<" & sectionNode.nodeName & ">の中には<left>、<center>、<right>だけを書けます。"
                    End If
                    key = StrConv(partNode.nodeName, vbProperCase) & StrConv(sectionNode.nodeName, vbProperCase)
                    If Not settings.Exists(key) Then settings.Add key, ReadHeaderText(partNode)
                End If
            Next
        End If
    Next

    Set ReadPrint = settings
End Function

' <header>・<footer>の<left>・<center>・<right>の中身を、Excel のヘッダーの書き方にする
' <pagenumber/> などは Excel の記号（&P など）にし、文字の & は && にする
' 前後のスペースを残すため、文字は .Text ではなく nodeValue で読む
Private Function ReadHeaderText(node As Object) As String
    Dim childNode As Object
    Dim text As String

    For Each childNode In node.childNodes
        Select Case childNode.nodeName
            Case "#text"
                text = text & Replace(childNode.nodeValue, "&", "&&")
            Case "#comment"
            Case "pagenumber"
                text = text & "&P"
            Case "pagecount"
                text = text & "&N"
            Case "printdate"
                text = text & "&D"
            Case "printtime"
                text = text & "&T"
            Case "filename"
                text = text & "&F"
            Case "filepath"
                text = text & "&Z"
            Case "sheetname"
                text = text & "&A"
            Case Else
                Err.Raise ERROR_INVALID_INPUT, , "<" & node.nodeName & ">の中には書けないタグです: <" & childNode.nodeName & ">"
        End Select
    Next
    ReadHeaderText = text
End Function

' fit-width / fit-height のページ数を読む。書いていなければ False（Excel で空欄にしたときと同じ「自動」）
Private Function ReadFitPages(node As Object, attributeName As String) As Variant
    If node.getAttribute(attributeName) & "" = "" Then
        ReadFitPages = False
    Else
        ReadFitPages = ReadWholeNumber(node, attributeName, 1, 32767)
    End If
End Function

' 属性を minValue から maxValue までの整数として読む
Private Function ReadWholeNumber(node As Object, attributeName As String, minValue As Long, maxValue As Long) As Long
    Dim text As String

    text = node.getAttribute(attributeName) & ""
    If text = "" Or text Like "*[!0-9]*" Or Len(text) > 5 Then
        Err.Raise ERROR_INVALID_INPUT, , attributeName & "は" & minValue & "から" & maxValue & "までの整数で書いてください: " & text
    End If
    If CLng(text) < minValue Or CLng(text) > maxValue Then
        Err.Raise ERROR_INVALID_INPUT, , attributeName & "は" & minValue & "から" & maxValue & "までの整数で書いてください: " & text
    End If
    ReadWholeNumber = CLng(text)
End Function

' ページ設定をまとめて設定する。1つずつだとプリンターと通信するたびに遅くなるので、通信を止めて設定する
' プリンターが対応していない用紙などで設定できないときは、エラーにする
Private Sub SetupPrint(sheet As Worksheet, settings As Object)
    Dim key As Variant
    Dim reason As String

    On Error GoTo Failed
    Application.PrintCommunication = False
    For Each key In settings.Keys
        CallByName sheet.PageSetup, CStr(key), VbLet, settings(key)
    Next
    Application.PrintCommunication = True
    Exit Sub

Failed:
    reason = Err.Description
    Application.PrintCommunication = True
    Err.Raise ERROR_INVALID_INPUT, , "<print>を設定できませんでした: " & reason
End Sub

' セルに入れる文字列を読み取る。<br>は改行にし、ほかのタグは中の文字にする（単体テストからも使う）
' spansには、classのある<span>の位置を Array(タグ, 何文字目からか, 文字数) の形で足す。入れ子なら内側が先
Public Function ReadCellText(node As Object, spans As Collection) As String
    Dim cellText As String
    Dim hasSpace As Boolean

    ReadTextNodes node, cellText, hasSpace, spans
    ReadCellText = cellText
End Function

' nodeの中の文字を、cellTextの後ろに足していく
' <span>の前後の空白や改行は、HTMLと同じようにスペース1つにする。hasSpaceは、次の文字の前にスペースを入れるか
Private Sub ReadTextNodes(ByVal node As Object, cellText As String, hasSpace As Boolean, spans As Collection)
    Dim childNode As Object
    Dim first As Long

    For Each childNode In node.childNodes
        Select Case childNode.nodeName
            Case "br"
                cellText = cellText & vbLf
                hasSpace = False
            Case "chart"
                ' 題名や単位の文字は、グラフのものなので読まない
            Case "span"
                AddSpace cellText, hasSpace
                first = Len(cellText) + 1
                ReadTextNodes childNode, cellText, hasSpace, spans
                If Len(cellText) >= first And childNode.getAttribute("class") & "" <> "" Then
                    spans.Add Array(childNode, first, Len(cellText) - first + 1)
                End If
            Case "#text"
                If childNode.Text = ChrW(SPACE_MARK_CODE) Then
                    hasSpace = True
                Else
                    ' .Textは前後の空白を取り除くので、空白があるかはnodeValueで調べる
                    If IsBesideSpan(childNode.previousSibling, node) And IsSpace(Left(childNode.nodeValue, 1)) Then hasSpace = True
                    AddSpace cellText, hasSpace
                    cellText = cellText & childNode.Text
                    hasSpace = IsBesideSpan(childNode.nextSibling, node) And IsSpace(Right(childNode.nodeValue, 1))
                End If
            Case Else
                AddSpace cellText, hasSpace
                cellText = cellText & Replace(childNode.Text, ChrW(SPACE_MARK_CODE), " ")
        End Select
    Next
End Sub

' hasSpaceがTrueなら、スペースを1つ足す。セルや行の先頭には足さない
Private Sub AddSpace(cellText As String, hasSpace As Boolean)
    If hasSpace And cellText <> "" And Right(cellText, 1) <> vbLf Then cellText = cellText & " "
    hasSpace = False
End Sub

' 文字の隣が<span>か。隣のタグがなければ、文字を囲んでいるタグ(parentNode)で決める
Private Function IsBesideSpan(ByVal sibling As Object, ByVal parentNode As Object) As Boolean
    If sibling Is Nothing Then
        IsBesideSpan = (parentNode.nodeName = "span")
    Else
        IsBesideSpan = (sibling.nodeName = "span")
    End If
End Function

' XMLの空白（スペース、タブ、改行）か
Private Function IsSpace(character As String) As Boolean
    IsSpace = (character = " " Or character = vbTab Or character = vbCr Or character = vbLf)
End Function

' </span> と <span> の間が空白だけのところに、目印を入れる（単体テストからも使う）
Public Function MarkSpanSpaces(xmlText As String) As String
    Dim pieces As Variant
    Dim index As Long
    Dim position As Long

    pieces = Split(xmlText, "</span>")
    For index = 1 To UBound(pieces)
        position = 1
        Do While IsSpace(Mid(pieces(index), position, 1))
            position = position + 1
        Loop
        If position > 1 And Mid(pieces(index), position, 5) = "<span" Then pieces(index) = ChrW(SPACE_MARK_CODE) & pieces(index)
    Next
    MarkSpanSpaces = Join(pieces, "</span>")
End Function

' 覚えた<span>のclassを、セルの中のその文字だけに設定する
Private Sub ApplySpans()
    Dim entry As Variant
    Dim spans As Collection
    Dim cell As Range
    Dim index As Long

    For Each entry In m_spans
        Set cell = entry(0)(0).Cells(1, 1)
        Set spans = entry(2)
        ' 数字や日付のセルには付けない
        If HasPlainText(cell, CStr(entry(1))) Then
            ' 入れ子のときに内側を優先するため、外側から設定する
            For index = spans.Count To 1 Step -1
                ApplySpan cell, spans(index)(0), CLng(spans(index)(1)), CLng(spans(index)(2))
            Next
        End If
    Next
    Set m_spans = New Collection
End Sub

' セルに、文字がそのまま入っているか。数値・日付・数式のセルは、Excelが文字の一部の書式に対応していない
Private Function HasPlainText(cell As Range, cellText As String) As Boolean
    If cell.HasFormula Then Exit Function
    If VarType(cell.Value2) = vbString Then HasPlainText = (cell.Value2 = cellText)
End Function

' <span>のclassを、セルのfirst文字目からlength文字に設定する。使えるのは文字のクラスだけ
Private Sub ApplySpan(cell As Range, ByVal node As Object, first As Long, length As Long)
    Dim className As Variant
    Dim styleName As String
    Dim styleValue As Variant

    On Error GoTo Failed
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        ReadFontClass CStr(className), styleName, styleValue
        If Not IsEmpty(styleValue) Then CallByName cell.Characters(first, length).Font, Mid(styleName, 6), VbLet, styleValue
    Next
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' 文字のクラスなら、設定の名前(Font.Boldなど)と値を入れる。文字のクラスでなければstyleNameは空
' 値が不正ならエラーにする（styleNameは入れ、styleValueはEmptyのまま）
Private Sub ReadFontClass(className As String, styleName As String, styleValue As Variant)
    styleName = ""
    styleValue = Empty

    Select Case True
        Case className = "font-bold"
            styleName = "Font.Bold"
            styleValue = True
        Case className = "font-normal"
            styleName = "Font.Bold"
            styleValue = False
        Case className = "italic"
            styleName = "Font.Italic"
            styleValue = True
        Case className = "not-italic"
            styleName = "Font.Italic"
            styleValue = False
        Case className = "underline"
            styleName = "Font.Underline"
            styleValue = xlUnderlineStyleSingle
        Case className = "no-underline"
            styleName = "Font.Underline"
            styleValue = xlUnderlineStyleNone
        Case className = "line-through"
            styleName = "Font.Strikethrough"
            styleValue = True
        ' フォント名の中のスペースは _ で書く（class はスペースで区切るため）
        Case Left(className, 6) = "font-[" And Right(className, 1) = "]" And Len(className) > 7
            styleName = "Font.Name"
            styleValue = Replace(Mid(className, 7, Len(className) - 7), "_", " ")
        Case ReadSizeText(className, "text-") <> ""
            styleName = "Font.Size"
            styleValue = ConvertFontSize(ReadSizeText(className, "text-"))
        Case Left(className, 6) = "text-["
            styleName = "Font.Color"
            styleValue = ConvertColor(Mid(className, 6))
    End Select
End Sub

' class属性のスタイルを、ブロックに適用する。スタイルはSetStyleで、罫線はDrawBordersで覚える
' 罫線は書いた順に適用する。太さ・種類・色は、直前に書いた位置(border, border-b など)に適用する
Private Sub ApplyClass(block As Variant)
    Dim node As Object
    Dim className As Variant
    ' 罫線は、位置と、その後ろの太さ・種類・色を覚えておき、次の位置かクラスの最後でまとめて引く
    Dim borderSides As Variant  ' 直前に書いた罫線の位置（xlEdgeTop などの配列）
    Dim borderStyle As Long
    Dim borderWeight As Long
    Dim borderColor As Variant  ' 色を書いていないときは Empty（自動の色）
    Dim styleName As String
    Dim styleValue As Variant

    On Error GoTo Failed

    Set node = block(1)

    ' class属性がないときはNullになるので、& "" で空文字にする
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        ReadFontClass CStr(className), styleName, styleValue
        Select Case True
            ' 文字のクラス。値が不正なときは、エラーをログに残してここに来るので、設定しない
            Case styleName <> ""
                If Not IsEmpty(styleValue) Then SetStyle block, styleName, styleValue
            Case className = "text-left"
                SetStyle block, "HorizontalAlignment", xlLeft
            Case className = "text-center"
                SetStyle block, "HorizontalAlignment", xlCenter
            Case className = "text-right"
                SetStyle block, "HorizontalAlignment", xlRight
            Case className = "wrap"
                SetStyle block, "WrapText", True
            Case className = "shrink"
                SetStyle block, "ShrinkToFit", True
            Case className = "align-top"
                SetStyle block, "VerticalAlignment", xlTop
            Case className = "align-middle"
                SetStyle block, "VerticalAlignment", xlCenter
            Case className = "align-bottom"
                SetStyle block, "VerticalAlignment", xlBottom

            ' 罫線の位置: 細い黒の実線にする
            ' 外側の4辺は、配列の先頭に並べる（DrawBordersでBorderAroundの1回で引くため）
            Case className = "border"
                StartBorders block, Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight, xlInsideVertical, xlInsideHorizontal), borderSides, borderStyle, borderWeight, borderColor
            Case className = "border-outer"
                StartBorders block, Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight), borderSides, borderStyle, borderWeight, borderColor
            Case className = "border-t"
                StartBorders block, Array(xlEdgeTop), borderSides, borderStyle, borderWeight, borderColor
            Case className = "border-b"
                StartBorders block, Array(xlEdgeBottom), borderSides, borderStyle, borderWeight, borderColor
            Case className = "border-l"
                StartBorders block, Array(xlEdgeLeft), borderSides, borderStyle, borderWeight, borderColor
            Case className = "border-r"
                StartBorders block, Array(xlEdgeRight), borderSides, borderStyle, borderWeight, borderColor
            Case className = "border-none"
                DrawBorders block, borderSides, borderStyle, borderWeight, borderColor
                borderSides = Empty
                ClearBorders block

            ' 罫線の太さ・種類・色: 直前に書いた位置の設定を変える
            Case className = "border-medium"
                If HasBorderPosition(borderSides, node) Then borderWeight = xlMedium
            Case className = "border-thick"
                If HasBorderPosition(borderSides, node) Then borderWeight = xlThick
            Case className = "border-dashed"
                If HasBorderPosition(borderSides, node) Then borderStyle = xlDash
            Case className = "border-dotted"
                If HasBorderPosition(borderSides, node) Then borderStyle = xlDot
            Case className = "border-double"
                If HasBorderPosition(borderSides, node) Then borderStyle = xlDouble
            Case Left(className, 8) = "border-["
                If HasBorderPosition(borderSides, node) Then borderColor = ConvertColor(Mid(className, 8))

            Case Left(className, 4) = "bg-["
                SetStyle block, "Interior.Color", ConvertColor(Mid(className, 4))
            ' 高さと幅は行と列のものなので、セルが広がるそれぞれの行と列に覚える
            Case ReadSizeText(CStr(className), "h-") <> ""
                KeepRowHeight block(0), CDbl(ReadSizeText(CStr(className), "h-"))
            Case ReadSizeText(CStr(className), "w-") <> ""
                KeepColumnWidth block(0), CDbl(ReadSizeText(CStr(className), "w-"))
            ' 改ページは、セルや表の一番上の行の前に入れる。1行目の前には入らないので、何もしない
            Case className = "break-before-page"
                If block(0).Row > 1 Then m_pageBreaks(block(0).Row) = True
            Case className <> ""
                Common.LogProblem "対応していないクラスです: " & className, node.xml
        End Select
    Next
    DrawBorders block, borderSides, borderStyle, borderWeight, borderColor
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' セル範囲を結合する。1つのセルのときは何もしない
Private Sub MergeRange(ByVal target As Range, ByVal node As Object)
    Dim previousAlerts As Boolean
    Dim mergeError As String

    ' colspan も rowspan も書いていなければ1セルなので、Excelに聞かずに終える
    If IsNull(node.getAttribute("colspan")) And IsNull(node.getAttribute("rowspan")) Then Exit Sub
    ' colspan="1" のように1を書いたときは、1セルなので結合しない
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
    If mergeError <> "" Then Common.LogProblem "セルを結合できませんでした: " & mergeError, node.xml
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

' 覚えておいた罫線を引いてから、新しい位置を覚える。線は細い黒の実線から始める
Private Sub StartBorders(block As Variant, newSides As Variant, sides As Variant, sideStyle As Long, sideWeight As Long, sideColor As Variant)
    DrawBorders block, sides, sideStyle, sideWeight, sideColor
    sides = newSides
    sideStyle = xlContinuous
    sideWeight = xlThin
    sideColor = Empty
End Sub

' 罫線を消す。隣のセルと共有する線も消えるように、辺ごとに消す
' （target.Bordersにまとめて設定すると、隣のセルの側に付いた線が残る）
Private Sub ClearBorders(block As Variant)
    Dim sides As Variant
    Dim side As Variant

    sides = Array(xlEdgeTop, xlEdgeBottom, xlEdgeLeft, xlEdgeRight, xlInsideVertical, xlInsideHorizontal)
    If CanJoinBorders(block) Then
        KeepBorders block, sides, xlLineStyleNone & "||"
        Exit Sub
    End If

    ForgetBorders block, sides
    For Each side In sides
        If HasBorderSide(block, side) Then block(0).Borders(side).LineStyle = xlLineStyleNone
    Next
End Sub

' 罫線をまとめて引けるか。まとめるのは、行と、広げていないセルだけ
' 表全体は1回で引けて、結合したセルは範囲の一部だけに引くと線が崩れることがあるので、まとめない
Private Function CanJoinBorders(block As Variant) As Boolean
    CanJoinBorders = (block(1).nodeName = "tr" Or block(4) * block(5) = 1)
End Function

' 罫線を覚える。隣のセルと共有する線は1本なので、後に書いたほうだけを残す
Private Sub KeepBorders(block As Variant, sides As Variant, lineText As String)
    Dim side As Variant
    Dim key As String

    For Each side In sides
        If HasBorderSide(block, side) Then
            key = BorderKey(block(2), block(3), block(4), block(5), side)
            If m_borders.Exists(key) Then m_borders.Remove key
            m_borders.Add key, Array(block, side, lineText)
        End If
    Next
End Sub

' 線の場所。上のセルの下の線と、下のセルの上の線は、同じ場所になる（左右も同じ）
Private Function BorderKey(ByVal rowIndex As Long, ByVal columnIndex As Long, ByVal rowCount As Long, ByVal columnCount As Long, ByVal side As Long) As String
    Select Case side
        Case xlEdgeTop: BorderKey = "横," & rowIndex & "," & columnIndex
        Case xlEdgeBottom: BorderKey = "横," & (rowIndex + rowCount) & "," & columnIndex
        Case xlEdgeLeft: BorderKey = "縦," & rowIndex & "," & columnIndex
        Case xlEdgeRight: BorderKey = "縦," & rowIndex & "," & (columnIndex + columnCount)
        Case Else: BorderKey = "内側," & rowIndex & "," & columnIndex
    End Select
End Function

' まとめずに引く範囲と共有する線を、覚えた罫線から除く。残すと、後から引いて上書きしてしまう
Private Sub ForgetBorders(block As Variant, sides As Variant)
    Dim side As Variant
    Dim index As Long
    Dim key As String

    If m_borders.Count = 0 Then Exit Sub
    For Each side In sides
        Select Case side
            Case xlEdgeTop, xlEdgeBottom
                For index = block(3) To block(3) + block(5) - 1
                    key = BorderKey(block(2), index, block(4), 1, side)
                    If m_borders.Exists(key) Then m_borders.Remove key
                Next
            Case xlEdgeLeft, xlEdgeRight
                For index = block(2) To block(2) + block(4) - 1
                    key = BorderKey(index, block(3), 1, block(5), side)
                    If m_borders.Exists(key) Then m_borders.Remove key
                Next
        End Select
    Next
End Sub

' 縦に続くブロックをつないだ範囲に、罫線を引く。linePartsは Array(種類, 太さ, 色)
' つないだブロックの間の線は、範囲の内側の線になる
' 隣り合う範囲に一度に引くと、Excelは間の線の片側しか変えないので、上から順に並んだ範囲でなければ1つずつ引く
Private Sub DrawJoinedBorders(target As Range, side As Long, lineParts As Variant)
    Dim area As Range
    Dim lastRow As Long
    Dim separate As Boolean

    For Each area In target.Areas
        If area.Row <= lastRow Then separate = True
        lastRow = area.Row + area.Rows.Count - 1
    Next
    If separate Then
        For Each area In target.Areas
            SetBorder area.Borders(side), lineParts
        Next
    Else
        SetBorder target.Borders(side), lineParts
    End If

    If side <> xlEdgeTop And side <> xlEdgeBottom Then Exit Sub
    For Each area In target.Areas
        If area.Rows.Count > 1 Then SetBorder area.Borders(xlInsideHorizontal), lineParts
    Next
End Sub

' 線の種類、太さ、色を設定する。linePartsは Array(種類, 太さ, 色) で、色が空なら自動の色
' 二重線に太さを設定すると線の種類が変わることがあるので、二重線には太さを設定しない
Private Sub SetBorder(border As Object, lineParts As Variant)
    border.LineStyle = CLng(lineParts(0))
    If CLng(lineParts(0)) = xlLineStyleNone Then Exit Sub
    If CLng(lineParts(0)) <> xlDouble Then border.Weight = CLng(lineParts(1))
    If lineParts(2) = "" Then border.ColorIndex = xlColorIndexAutomatic Else border.Color = CLng(lineParts(2))
End Sub

' 太さ・種類・色の前に、罫線の位置を書いたか
Private Function HasBorderPosition(sides As Variant, node As Object) As Boolean
    HasBorderPosition = Not IsEmpty(sides)
    If Not HasBorderPosition Then Common.LogProblem "罫線の太さ・種類・色は、border や border-b など線の位置の後ろに書いてください。", node.xml
End Function

' 1つの位置の罫線が決まったので、まとめて引けるものは覚え、ほかはすぐに引く
' すぐに引くときは、外側の4辺がそろっていれば、BorderAroundの1回で引く
' 二重線に太さを設定すると線の種類が変わることがあるので、二重線には太さを渡さない
Private Sub DrawBorders(block As Variant, sides As Variant, sideStyle As Long, sideWeight As Long, sideColor As Variant)
    Dim target As Range
    Dim lineText As String
    Dim index As Long
    Dim first As Long

    If IsEmpty(sides) Then Exit Sub

    lineText = sideStyle & "|" & sideWeight & "|" & sideColor
    If CanJoinBorders(block) Then
        KeepBorders block, sides, lineText
        Exit Sub
    End If

    ForgetBorders block, sides
    Set target = block(0)

    If UBound(sides) >= 3 Then
        If IsEmpty(sideColor) And sideStyle = xlDouble Then
            target.BorderAround LineStyle:=sideStyle, ColorIndex:=xlColorIndexAutomatic
        ElseIf IsEmpty(sideColor) Then
            target.BorderAround LineStyle:=sideStyle, Weight:=sideWeight, ColorIndex:=xlColorIndexAutomatic
        ElseIf sideStyle = xlDouble Then
            target.BorderAround LineStyle:=sideStyle, Color:=sideColor
        Else
            target.BorderAround LineStyle:=sideStyle, Weight:=sideWeight, Color:=sideColor
        End If
        first = 4
    End If

    For index = first To UBound(sides)
        If HasBorderSide(block, sides(index)) Then SetBorder target.Borders(sides(index)), Split(lineText, "|")
    Next
End Sub

' 1列の範囲には縦の内側の線が、1行の範囲には横の内側の線がない
Private Function HasBorderSide(block As Variant, side As Variant) As Boolean
    Select Case side
        Case xlInsideVertical
            HasBorderSide = (block(5) > 1)
        Case xlInsideHorizontal
            HasBorderSide = (block(4) > 1)
        Case Else
            HasBorderSide = True
    End Select
End Function

' <book><head>の<class name="別名" value="クラス …"/>と<var name="--名前" value="値"/>と<rule name="名前" …>と<condition name="名前">を読む
' 同じ名前が2つあるときは、後に書いたほうを使う
' <param>と<import>はテンプレートのためのものなので、ここでは読み飛ばす
Private Sub LoadHeadDefinitions(rootNode As Object)
    Dim node As Object

    Set m_classDefinitions = CreateObject("Scripting.Dictionary")
    Set m_variables = CreateObject("Scripting.Dictionary")
    Set m_rules = CreateObject("Scripting.Dictionary")
    Set m_conditions = CreateObject("Scripting.Dictionary")
    Common.ReadHeadDefinitions rootNode.selectNodes("head/*"), "book", m_classDefinitions, m_variables
    For Each node In rootNode.selectNodes("head/rule")
        LoadRule node
    Next
    ' <highlight>のclassで<class>と<var>を使うので、それらを読んだ後に読む
    For Each node In rootNode.selectNodes("head/condition")
        LoadCondition node
    Next
End Sub

' <rule>を1つ読んで、m_rulesに入れる。書き方の誤りはログに残し、その<rule>は使わない
Private Sub LoadRule(node As Object)
    Dim ruleName As String
    Dim settings As Variant

    On Error GoTo Failed
    ruleName = node.getAttribute("name") & ""
    If ruleName = "" Then
        Common.LogProblem "<rule>にはnameを書いてください。", node.xml
    Else
        settings = ReadRule(node)
        If m_rules.Exists(ruleName) Then Common.LogProblem "<rule>の「" & ruleName & "」が2回定義されています。後の定義を使います。", node.xml
        m_rules(ruleName) = settings
    End If
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
End Sub

' <rule>を読み、入力規則の設定 Array(種類, 比べ方, 値1, 値2, エラーのスタイル, エラーを出すか) を返す。値2を使わないときは空（単体テストからも使う）
' type="list" は子の<option>を選ぶリスト、type="number" と type="date" は min と max の範囲
' alert は、合わない値を入れたときのExcelの「エラー メッセージ」。書かなければExcelの初期設定と同じ stop
Public Function ReadRule(node As Object) As Variant
    Dim ruleType As String
    Dim minText As String
    Dim maxText As String
    Dim alertText As String
    Dim optionNode As Object
    Dim optionText As String
    Dim values As String
    Dim validationType As Long
    Dim minValue As Double
    Dim maxValue As Double
    Dim alertStyle As Long
    Dim showError As Boolean

    alertText = node.getAttribute("alert") & ""
    showError = True
    Select Case alertText
        Case "", "stop"
            alertStyle = xlValidAlertStop
        Case "warn"
            alertStyle = xlValidAlertWarning
        Case "info"
            alertStyle = xlValidAlertInformation
        Case "none"
            alertStyle = xlValidAlertStop
            showError = False
        Case Else
            Err.Raise ERROR_INVALID_INPUT, , "<rule>の対応していないalertです: " & alertText
    End Select

    ruleType = node.getAttribute("type") & ""
    minText = node.getAttribute("min") & ""
    maxText = node.getAttribute("max") & ""

    Select Case ruleType
        Case "list"
            ' Excelの「元の値」と同じく、カンマでつないで渡す
            For Each optionNode In node.selectNodes("option")
                optionText = optionNode.Text
                If optionText = "" Then Err.Raise ERROR_INVALID_INPUT, , "<option>が空です。"
                If InStr(optionText, ",") > 0 Then Err.Raise ERROR_INVALID_INPUT, , "<option>にカンマは使えません: " & optionText
                values = values & "," & optionText
            Next
            If values = "" Then Err.Raise ERROR_INVALID_INPUT, , "type=""list""の<rule>には<option>を書いてください。"
            values = Mid(values, 2)
            If Len(values) > MAX_LIST_LENGTH Then
                Err.Raise ERROR_INVALID_INPUT, , "<option>をつないだ長さが" & MAX_LIST_LENGTH & "文字を超えています。"
            End If
            ReadRule = Array(xlValidateList, xlBetween, values, "", alertStyle, showError)
        Case "number", "date"
            If minText = "" And maxText = "" Then Err.Raise ERROR_INVALID_INPUT, , "type=""" & ruleType & """の<rule>にはminかmaxを書いてください。"
            If ruleType = "number" Then validationType = xlValidateDecimal Else validationType = xlValidateDate
            If minText <> "" Then minValue = ReadLimit(ruleType, "min", minText)
            If maxText <> "" Then maxValue = ReadLimit(ruleType, "max", maxText)
            If minText = "" Then
                ReadRule = Array(validationType, xlLessEqual, CStr(maxValue), "", alertStyle, showError)
            ElseIf maxText = "" Then
                ReadRule = Array(validationType, xlGreaterEqual, CStr(minValue), "", alertStyle, showError)
            ElseIf minValue > maxValue Then
                Err.Raise ERROR_INVALID_INPUT, , "minはmax以下にしてください。"
            Else
                ReadRule = Array(validationType, xlBetween, CStr(minValue), CStr(maxValue), alertStyle, showError)
            End If
        Case ""
            Err.Raise ERROR_INVALID_INPUT, , "<rule>にはtypeを書いてください。"
        Case Else
            Err.Raise ERROR_INVALID_INPUT, , "<rule>の対応していないtypeです: " & ruleType
    End Select
End Function

' <rule>の min / max を数値にする。日付は、Excelの日付のシリアル値にする
Private Function ReadLimit(ruleType As String, attributeName As String, text As String) As Double
    If ruleType = "number" Then
        If Not IsNumeric(text) Then Err.Raise ERROR_INVALID_INPUT, , attributeName & "は数値で書いてください: " & text
        ReadLimit = CDbl(text)
    Else
        If Not IsDate(text) Then Err.Raise ERROR_INVALID_INPUT, , attributeName & "は日付で書いてください: " & text
        ReadLimit = CDbl(CDate(text))
    End If
End Function

' rule属性に書いた<rule>の入力規則を、ブロックに付ける（SetStyleで覚える）
Private Sub ApplyRule(block As Variant)
    Dim ruleName As String

    ruleName = block(1).getAttribute("rule") & ""
    If ruleName = "" Then Exit Sub
    If m_rules.Exists(ruleName) Then
        SetStyle block, "rule", ruleName
    Else
        Common.LogProblem "ルール「" & ruleName & "」は<rule>で定義されていません。", block(1).xml
    End If
End Sub

' 入力規則をExcelに設定する。ruleはReadRuleの結果
Private Sub AddValidation(target As Range, rule As Variant)
    target.Validation.Delete
    If rule(3) = "" Then
        target.Validation.Add Type:=rule(0), AlertStyle:=rule(4), Operator:=rule(1), Formula1:=rule(2)
    Else
        target.Validation.Add Type:=rule(0), AlertStyle:=rule(4), Operator:=rule(1), Formula1:=rule(2), Formula2:=rule(3)
    End If
    target.Validation.ShowError = rule(5)
End Sub

' <condition>を1つ読んで、m_conditionsに入れる。書き方の誤りがある<highlight>はログに残し、その<highlight>は使わない
Private Sub LoadCondition(node As Object)
    Dim conditionName As String
    Dim highlights As Collection
    Dim childNode As Object

    conditionName = node.getAttribute("name") & ""
    If conditionName = "" Then
        Common.LogProblem "<condition>にはnameを書いてください。", node.xml
        Exit Sub
    End If
    If m_conditions.Exists(conditionName) Then Common.LogProblem "<condition>の「" & conditionName & "」が2回定義されています。後の定義を使います。", node.xml

    Set highlights = New Collection
    For Each childNode In node.selectNodes("highlight")
        AddHighlight highlights, childNode
    Next
    Set m_conditions(conditionName) = highlights
End Sub

' <highlight>を1つ読んで、highlightsに足す。書き方に誤りがあればログに残し、足さない
Private Sub AddHighlight(highlights As Collection, node As Object)
    Dim settings As Variant

    On Error GoTo Failed
    settings = ReadHighlight(node)
    highlights.Add Array(settings, ReadHighlightStyles(node), node.xml)
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
End Sub

' <highlight>を読み、条件付き書式の条件 Array(種類, 比べ方, 値1, 値2, 文字, 文字の比べ方) を返す。使わないものは空（単体テストからも使う）
' match="OK" は等しい、"*OK*" は含む、"OK*" で始まる、"*OK" で終わる。* は前と後ろだけに書ける
' min と max は、<rule type="number">と同じく、以上・以下・その間
' formula-r1c1 は、R1C1形式の式（「数式を使用して、書式設定するセルを決定」）。式は Excel にそのまま渡す
Public Function ReadHighlight(node As Object) As Variant
    Dim matchValue As Variant
    Dim formulaValue As Variant
    Dim matchText As String
    Dim minText As String
    Dim maxText As String
    Dim minValue As Double
    Dim maxValue As Double
    Dim startsWithStar As Boolean
    Dim endsWithStar As Boolean

    ' match="" も書いたことにするので、属性がないとき（Null）と分ける
    matchValue = node.getAttribute("match")
    formulaValue = node.getAttribute("formula-r1c1")
    minText = node.getAttribute("min") & ""
    maxText = node.getAttribute("max") & ""

    ' 2つ以上書いたときは、formula-r1c1、match、minとmax の順に、先にあるものを使う
    If Not IsNull(formulaValue) Then
        If formulaValue = "" Then Err.Raise ERROR_INVALID_INPUT, , "formula-r1c1には式を書いてください。"
        ReadHighlight = Array(xlExpression, "", CStr(formulaValue), "", "", "")
        Exit Function
    End If

    If IsNull(matchValue) Then
        If minText = "" And maxText = "" Then Err.Raise ERROR_INVALID_INPUT, , "<highlight>にはmatchかminかmaxかformula-r1c1を書いてください。"
        If minText <> "" Then minValue = ReadLimit("number", "min", minText)
        If maxText <> "" Then maxValue = ReadLimit("number", "max", maxText)
        If minText = "" Then
            ReadHighlight = Array(xlCellValue, xlLessEqual, CStr(maxValue), "", "", "")
        ElseIf maxText = "" Then
            ReadHighlight = Array(xlCellValue, xlGreaterEqual, CStr(minValue), "", "", "")
        ElseIf minValue > maxValue Then
            Err.Raise ERROR_INVALID_INPUT, , "minはmax以下にしてください。"
        Else
            ReadHighlight = Array(xlCellValue, xlBetween, CStr(minValue), CStr(maxValue), "", "")
        End If
        Exit Function
    End If

    matchText = matchValue
    startsWithStar = (Left(matchText, 1) = "*")
    If startsWithStar Then matchText = Mid(matchText, 2)
    endsWithStar = (Right(matchText, 1) = "*")
    If endsWithStar Then matchText = Left(matchText, Len(matchText) - 1)
    If matchText = "" Then Err.Raise ERROR_INVALID_INPUT, , "matchには比べる文字を書いてください: " & matchValue
    If InStr(matchText, "*") > 0 Then Err.Raise ERROR_INVALID_INPUT, , "matchの * は、前と後ろだけに書けます: " & matchValue

    If startsWithStar And endsWithStar Then
        ReadHighlight = Array(xlTextString, "", "", "", matchText, xlContains)
    ElseIf startsWithStar Then
        ReadHighlight = Array(xlTextString, "", "", "", matchText, xlEndsWith)
    ElseIf endsWithStar Then
        ReadHighlight = Array(xlTextString, "", "", "", matchText, xlBeginsWith)
    ElseIf IsPlainNumber(matchText) Then
        ReadHighlight = Array(xlCellValue, xlEqual, matchText, "", "", "")
    Else
        ' 文字は ="OK" の形で渡す。中の " は "" にする
        ReadHighlight = Array(xlCellValue, xlEqual, "=""" & Replace(matchText, """", """""") & """", "", "", "")
    End If
End Function

' 符号と数字と小数点だけで書いた数か。1,000 や \100 のように、IsNumericが数とみなす書き方は、文字として比べる
Private Function IsPlainNumber(text As String) As Boolean
    If text Like "*[!0-9.-]*" Then Exit Function
    IsPlainNumber = IsNumeric(text)
End Function

' <highlight>のclassを、条件付き書式の設定 Array(設定の名前, 値) のCollectionにする
' 使えるのは、Excelの条件付き書式で変えられるもの（文字の色・太さ・斜体・下線・取り消し線と、背景色）だけ
Private Function ReadHighlightStyles(node As Object) As Collection
    Dim styles As Collection
    Dim className As Variant
    Dim styleName As String
    Dim styleValue As Variant

    Set styles = New Collection
    On Error GoTo Failed
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        ReadFontClass CStr(className), styleName, styleValue
        If Left(className, 4) = "bg-[" Then
            styles.Add Array("Interior.Color", ConvertColor(Mid(className, 4)))
        ElseIf Not IsEmpty(styleValue) And styleName <> "Font.Size" And styleName <> "Font.Name" Then
            styles.Add Array(styleName, styleValue)
        End If
    Next
    Set ReadHighlightStyles = styles
    Exit Function

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Function

' condition属性に書いた<condition>を、シートの最後にまとめて付けるために覚える
Private Sub KeepCondition(block As Variant)
    Dim conditionName As String

    conditionName = block(1).getAttribute("condition") & ""
    If conditionName = "" Then Exit Sub
    If Not m_conditions.Exists(conditionName) Then
        Common.LogProblem "条件付き書式「" & conditionName & "」は<condition>で定義されていません。", block(1).xml
        Exit Sub
    End If
    If Not m_conditionBlocks.Exists(conditionName) Then m_conditionBlocks.Add conditionName, New Collection
    m_conditionBlocks(conditionName).Add block
End Sub

' 覚えた条件付き書式を、<condition>ごとに、使ったセルをまとめた1つの範囲に付ける
' <highlight>は書いた順に優先する（Excelの「ルールの管理」で、先に書いたものが上）
Private Sub ApplyConditions(sheet As Worksheet)
    Dim conditionName As Variant
    Dim target As Range
    Dim areaText As Variant
    Dim highlight As Variant

    For Each conditionName In m_conditionBlocks.Keys
        Set target = Nothing
        For Each areaText In JoinAddresses(sheet, m_conditionBlocks(conditionName))
            If target Is Nothing Then
                Set target = sheet.Range(areaText)
            Else
                Set target = Union(target, sheet.Range(areaText))
            End If
        Next
        For Each highlight In m_conditions(conditionName)
            AddFormatCondition target, highlight
        Next
    Next
    m_conditionBlocks.RemoveAll
End Sub

' 条件付き書式を1つ、一番下の優先にして付ける。highlightは Array(ReadHighlightの結果, スタイルのCollection, <highlight>のXML)
' 「条件を満たす場合は停止」は、Excelの画面で足したときと同じくオフにする（当てはまるものの書式を重ねる）
' 式の条件は、ExcelをR1C1形式に切り替えてから足す。A1形式で足すと、相対の番地が、選んでいるセルから見た番地として読まれるため
' Excelが式を受け付けないときは、Excelのエラーの文ではなく、その式をログに残す
Private Sub AddFormatCondition(target As Range, highlight As Variant)
    Dim settings As Variant
    Dim added As Object
    Dim entry As Variant
    Dim previousStyle As Long

    previousStyle = Application.ReferenceStyle
    On Error GoTo Failed
    settings = highlight(0)
    If settings(0) = xlExpression Then
        Application.ReferenceStyle = xlR1C1
        Set added = target.FormatConditions.Add(Type:=xlExpression, Formula1:=settings(2))
        Application.ReferenceStyle = previousStyle
    ElseIf settings(0) = xlTextString Then
        Set added = target.FormatConditions.Add(Type:=xlTextString, String:=settings(4), TextOperator:=settings(5))
    ElseIf settings(3) = "" Then
        Set added = target.FormatConditions.Add(Type:=xlCellValue, Operator:=settings(1), Formula1:=settings(2))
    Else
        Set added = target.FormatConditions.Add(Type:=xlCellValue, Operator:=settings(1), Formula1:=settings(2), Formula2:=settings(3))
    End If
    added.SetLastPriority
    added.StopIfTrue = False

    ' 条件付き書式の色は、CallByNameで設定するとOverflowになるので、プロパティに直接書く
    For Each entry In highlight(1)
        Select Case entry(0)
            Case "Interior.Color"
                added.Interior.Color = entry(1)
            Case "Font.Color"
                added.Font.Color = entry(1)
            Case "Font.Bold"
                added.Font.Bold = entry(1)
            Case "Font.Italic"
                added.Font.Italic = entry(1)
            Case "Font.Underline"
                added.Font.Underline = entry(1)
            Case "Font.Strikethrough"
                added.Font.Strikethrough = entry(1)
        End Select
    Next
    Exit Sub

Failed:
    Application.ReferenceStyle = previousStyle
    If IsArray(settings) Then
        If settings(0) = xlExpression And added Is Nothing Then
            Common.LogProblem "Excelが受け付けない式です: " & settings(2), CStr(highlight(2))
            Exit Sub
        End If
    End If
    Common.LogProblem Err.Description, CStr(highlight(2))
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
        Common.LogProblem "変数「" & variableName & "」は<var>で定義されていません: " & className, node.xml
    End If
End Function

' カラーコード(例: [#DDEBF7])をExcelの色に変換する（単体テストからも使う）
Public Function ConvertColor(colorCode As String) As Long
    ' Likeでは # が「数字1文字」の意味になるので、文字の # は [#] と書く
    If Not colorCode Like "[[][#][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]]" Then
        Err.Raise ERROR_INVALID_INPUT, , "不正な値です: " & colorCode
    End If
    ConvertColor = RGB(CLng("&H" & Mid(colorCode, 3, 2)), _
                       CLng("&H" & Mid(colorCode, 5, 2)), _
                       CLng("&H" & Mid(colorCode, 7, 2)))
End Function

' 文字の大きさ(例: text-11 の 11)を、Excelのフォントサイズと同じポイントの数値にする（単体テストからも使う）
Public Function ConvertFontSize(sizeText As String) As Double
    ConvertFontSize = CDbl(sizeText)
    ' Excelの文字の大きさは1ポイントから409ポイントまで
    If ConvertFontSize < 1 Or ConvertFontSize > MAX_FONT_SIZE Then
        Err.Raise ERROR_INVALID_INPUT, , "文字の大きさは1から" & MAX_FONT_SIZE & "までにしてください: " & sizeText
    End If
End Function

' text-12、w-20、h-45 の数を返す。変数を置き換えた後の text-[12] も同じに読む（単体テストからも使う）
' prefixの後ろが数でなければ空を返す
Public Function ReadSizeText(className As String, prefix As String) As String
    Dim sizeText As String

    If Left(className, Len(prefix)) <> prefix Then Exit Function
    sizeText = Mid(className, Len(prefix) + 1)
    If Left(sizeText, 1) = "[" And Right(sizeText, 1) = "]" Then sizeText = Mid(sizeText, 2, Len(sizeText) - 2)
    If sizeText = "" Or sizeText Like "*[!0-9.]*" Then Exit Function
    If Not IsNumeric(sizeText) Then Exit Function
    ReadSizeText = sizeText
End Function

' 覚えておいた画像と、セルの中のグラフを置く。セルの中のものは、行の高さを合わせて広げる
Private Sub InsertImages(imageFolder As String)
    Dim entry As Variant
    Dim cell As Range
    Dim image As Object
    Dim cellImages As Collection

    Set cellImages = New Collection
    For Each entry In m_cellImages
        Set cell = entry(0)
        If entry(1).nodeName = "chart" Then
            Set image = InsertChart(cell, entry(1))
        Else
            Set image = InsertImage(cell, entry(1), imageFolder)
        End If
        If Not image Is Nothing Then
            ' 行の高さを広げている間は、同じ行に先に置いた画像が伸びないようにする
            image.Placement = xlMove
            cellImages.Add image
            ' rowspanのセルは、どの行を広げるか決められないので、そのままにする
            If cell.Rows.Count = 1 Then
                If cell.RowHeight < image.Height Then cell.RowHeight = WorksheetFunction.Min(-Int(-image.Height), MAX_ROW_HEIGHT)
            End If
        End If
    Next

    ' フィルターで行を隠したときに、画像も一緒に隠れるようにする
    For Each image In cellImages
        image.Placement = xlMoveAndSize
    Next

    For Each entry In m_images
        InsertImage entry(0), entry(1), imageFolder
    Next
End Sub

' 画像をセルの左上に合わせて挿入する。幅と高さは、Excelの「図の書式設定」のサイズと同じcm。置けなければログに残して、Nothingを返す
Private Function InsertImage(ByVal target As Range, ByVal node As Object, imageFolder As String) As Shape
    Dim imagePath As String
    Dim image As Shape
    Dim imageWidth As String
    Dim imageHeight As String

    On Error GoTo Failed

    imagePath = Common.ResolvePath(imageFolder, ReadAttribute(node, "src"))
    If Not CreateObject("Scripting.FileSystemObject").FileExists(imagePath) Then
        Err.Raise ERROR_INVALID_INPUT, , "画像が見つかりません: " & imagePath
    End If

    imageWidth = node.getAttribute("width") & ""
    imageHeight = node.getAttribute("height") & ""
    If imageWidth <> "" And Not IsNumeric(imageWidth) Then Err.Raise ERROR_INVALID_INPUT, , "widthは数値で書いてください: " & imageWidth
    If imageHeight <> "" And Not IsNumeric(imageHeight) Then Err.Raise ERROR_INVALID_INPUT, , "heightは数値で書いてください: " & imageHeight

    ' 幅と高さの -1 は、元の大きさで挿入する指定
    Set image = target.Worksheet.Shapes.AddPicture(imagePath, msoFalse, msoTrue, target.Left, target.Top, -1, -1)

    ' 幅と高さの両方が指定されたときだけ、縦横比の固定を外す
    If imageWidth <> "" And imageHeight <> "" Then image.LockAspectRatio = msoFalse
    If imageWidth <> "" Then image.Width = CDbl(imageWidth) * POINTS_PER_CM
    If imageHeight <> "" Then image.Height = CDbl(imageHeight) * POINTS_PER_CM
    Set InsertImage = image
    Exit Function

Failed:
    Common.LogProblem Err.Description, node.xml
End Function

' シートに直接書いたグラフを置く。セルの中のもので行の高さが広がるので、その後に置く
Private Sub InsertCharts()
    Dim entry As Variant

    For Each entry In m_charts
        InsertChart entry(0), entry(1)
    Next
End Sub

' 覚えておいた吹き出しを置く。指すセルの位置が決まるように、画像で行の高さが広がった後に置く
Private Sub InsertCallouts()
    Dim entry As Variant

    For Each entry In m_callouts
        InsertCallout entry(0), entry(1), entry(2)
    Next
End Sub

' 吹き出しを置き、しっぽの先を、toのセルの縁の、吹き出しに一番近い所に合わせる。幅と高さはcm
' placeがNothingなら、toのセルからgapだけ離して、positionの側（書かなければ、Excelのメモと同じ右）に置く。大きさを書かなければ、文字に合わせ、max-widthより広くなるときだけ折り返す
Private Sub InsertCallout(ByVal sheet As Worksheet, ByVal place As Range, ByVal node As Object)
    Dim target As Range
    Dim calloutWidth As Double
    Dim maxWidth As Double
    Dim calloutHeight As Double
    Dim position As String
    Dim gap As Double
    Dim newCallout As Shape

    On Error GoTo Failed

    Set target = sheet.Range(ReadAttribute(node, "to"))
    ' 結合したセルは、どのセルの番地で書いても、結合した範囲の全体を指す
    If target.CountLarge = 1 Then Set target = target.MergeArea
    If node.getAttribute("width") & "" <> "" Then calloutWidth = ReadNumber(node, "width")
    If node.getAttribute("max-width") & "" <> "" Then maxWidth = ReadNumber(node, "max-width")
    If node.getAttribute("height") & "" <> "" Then calloutHeight = ReadNumber(node, "height")
    position = node.getAttribute("position") & ""
    If position = "" Then position = "right"
    If InStr(" right left top bottom ", " " & position & " ") = 0 Then Err.Raise ERROR_INVALID_INPUT, , "positionは right、left、top、bottom のどれかで書いてください: " & position
    gap = CALLOUT_GAP
    If node.getAttribute("gap") & "" <> "" Then gap = ReadNumber(node, "gap")
    gap = gap * POINTS_PER_CM

    Set newCallout = sheet.Shapes.AddShape(msoShapeRectangularCallout, 0, 0, IIf(calloutWidth > 0, calloutWidth, 1) * POINTS_PER_CM, POINTS_PER_CM)
    newCallout.TextFrame2.TextRange.Text = ReadCellText(node, New Collection)
    ApplyFontClass node, newCallout.TextFrame.Characters.Font
    ApplyCalloutClass newCallout, node

    ' 折り返すときは高さだけ、折り返さないときは幅と高さが、文字に合う
    With newCallout.TextFrame2
        .WordWrap = IIf(calloutWidth > 0, msoTrue, msoFalse)
        .AutoSize = msoAutoSizeShapeToFitText
        If calloutWidth = 0 And maxWidth > 0 And newCallout.Width > maxWidth * POINTS_PER_CM Then
            ' 自動のまま幅を変えても高さが合わないので、止めてから幅を決め、もう一度合わせる
            .AutoSize = msoAutoSizeNone
            .WordWrap = msoTrue
            newCallout.Width = maxWidth * POINTS_PER_CM
            .AutoSize = msoAutoSizeShapeToFitText
        End If
        ' 後で大きさが変わると、しっぽの先がずれるので、合わせた後は自動にしない
        .AutoSize = msoAutoSizeNone
    End With
    If calloutHeight > 0 Then newCallout.Height = calloutHeight * POINTS_PER_CM

    If place Is Nothing Then
        newCallout.Left = target.Left
        newCallout.Top = target.Top
        ' シートの左や上の端より外には置けないので、端で止める
        Select Case position
            Case "right"
                newCallout.Left = target.Left + target.Width + gap
            Case "left"
                newCallout.Left = WorksheetFunction.Max(target.Left - gap - newCallout.Width, 0)
            Case "top"
                newCallout.Top = WorksheetFunction.Max(target.Top - gap - newCallout.Height, 0)
            Case "bottom"
                newCallout.Top = target.Top + target.Height + gap
        End Select
    Else
        newCallout.Left = place.Left
        newCallout.Top = place.Top
    End If

    ' しっぽの先は、吹き出しの中心からの距離を、吹き出しの大きさで割った数で決まる
    newCallout.Adjustments.Item(1) = MeasureTail(newCallout.Left, newCallout.Width, target.Left, target.Width)
    newCallout.Adjustments.Item(2) = MeasureTail(newCallout.Top, newCallout.Height, target.Top, target.Height)
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
End Sub

' 吹き出しの中心から、指すセルの一番近い所までの距離を、吹き出しの大きさで割った数を返す。横と縦で1回ずつ使う（単体テストからも使う）
Public Function MeasureTail(ByVal calloutStart As Double, ByVal calloutSize As Double, ByVal targetStart As Double, ByVal targetSize As Double) As Double
    Dim center As Double
    Dim tip As Double

    center = calloutStart + calloutSize / 2
    tip = center
    If tip < targetStart Then tip = targetStart
    If tip > targetStart + targetSize Then tip = targetStart + targetSize
    MeasureTail = (tip - center) / calloutSize
End Function

' <callout>のclassのうち、背景、線、文字の位置を設定する。文字のクラスはApplyFontClassで設定する
Private Sub ApplyCalloutClass(ByVal target As Shape, ByVal node As Object)
    Dim className As Variant

    On Error GoTo Failed
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        Select Case True
            Case Left(className, 4) = "bg-["
                target.Fill.ForeColor.RGB = ConvertColor(Mid(className, 4))
            Case Left(className, 8) = "border-["
                target.Line.ForeColor.RGB = ConvertColor(Mid(className, 8))
            Case className = "border-none"
                target.Line.Visible = msoFalse
            Case className = "text-left"
                target.TextFrame2.TextRange.ParagraphFormat.Alignment = msoAlignLeft
            Case className = "text-center"
                target.TextFrame2.TextRange.ParagraphFormat.Alignment = msoAlignCenter
            Case className = "text-right"
                target.TextFrame2.TextRange.ParagraphFormat.Alignment = msoAlignRight
            Case className = "align-top"
                target.TextFrame2.VerticalAnchor = msoAnchorTop
            Case className = "align-middle"
                target.TextFrame2.VerticalAnchor = msoAnchorMiddle
            Case className = "align-bottom"
                target.TextFrame2.VerticalAnchor = msoAnchorBottom
        End Select
    Next
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' グラフシートを作って返す。中の<chart>を仮のシートの上に作り、Excelの「グラフの移動」と同じように、新しいシートへ移す。作れなければログに残して、Nothingを返す
' 移した後も、元の場所にグラフが残ることがあるので、仮のシートごと消す
Private Function InsertChartSheet(book As Workbook, sheetNode As Object) As Object
    Dim node As Object
    Dim chartNode As Object
    Dim chartShape As Shape
    Dim host As Worksheet
    Dim previousAlerts As Boolean

    On Error GoTo Failed
    For Each node In sheetNode.selectNodes("*[not(self::chart)]")
        Common.LogProblem "<" & node.nodeName & ">はここには書けません。", node.xml
    Next
    Set chartNode = sheetNode.selectSingleNode("chart")
    If chartNode Is Nothing Then Err.Raise ERROR_INVALID_INPUT, , "<sheet type=""chart"">に<chart>がありません。"
    If InStr(chartNode.getAttribute("data") & "", "!") = 0 Then
        Err.Raise ERROR_INVALID_INPUT, , "<sheet type=""chart"">のdataは、データ!sales のように、シートの名前を付けて書いてください: " & chartNode.getAttribute("data")
    End If

    Set host = book.Worksheets.Add
    Set chartShape = InsertChart(host.Range("A1"), chartNode)
    If Not chartShape Is Nothing Then Set InsertChartSheet = chartShape.Chart.Location(xlLocationAsNewSheet)

RemoveHost:
    If Not host Is Nothing Then
        previousAlerts = Application.DisplayAlerts
        Application.DisplayAlerts = False
        host.Delete
        Application.DisplayAlerts = previousAlerts
    End If
    Exit Function

Failed:
    Common.LogProblem Err.Description, sheetNode.xml
    Resume RemoveHost
End Function

' グラフをセルの左上に合わせて置く。幅と高さはcmで、書かないほうはExcelの初めの大きさ。dataは番地か表の名前で、1行目を系列の名前、1列目を横軸の名前として読む（transposed="true" なら逆）。置けなければログに残して、Nothingを返す
' SetSourceDataは、1列目が数値（2025年など）だと系列にしてしまうので、系列を1つずつ足す
Private Function InsertChart(ByVal target As Range, ByVal node As Object) As Shape
    Dim chartKind As Long
    Dim titleNode As Object
    Dim legendNode As Object
    Dim source As Range
    Dim lines As Range
    Dim chartWidth As Double
    Dim chartHeight As Double
    Dim chartShape As Shape
    Dim newChart As Chart
    Dim seriesNodes As Object
    Dim seriesNode As Object
    Dim newSeries As Series
    Dim addedSeries As Collection
    Dim entry As Variant
    Dim axisNodes As Object
    Dim axisNumber As Long
    Dim categoryNode As Object

    On Error GoTo Failed

    Set source = FindChartData(target.Worksheet, ReadAttribute(node, "data"))
    If source.Rows.Count < 2 Or source.Columns.Count < 2 Then
        Err.Raise ERROR_INVALID_INPUT, , "dataは、見出しの行と列を入れて、A3:C8 の形で書いてください: " & node.getAttribute("data")
    End If
    Set seriesNodes = node.selectNodes("bar|line|pie")
    If seriesNodes.Length = 0 Then Err.Raise ERROR_INVALID_INPUT, , "<bar>、<line>、<pie>がありません。グラフに出す列を書いてください。"
    chartKind = GetChartKind(seriesNodes(0))
    ' 系列になる並び。lines(1)が横軸の名前、lines(2)からが系列で、どれも最初のセルが見出し
    Set lines = source.Columns
    If node.getAttribute("transposed") & "" = "true" Then Set lines = source.Rows

    If node.getAttribute("width") & "" <> "" Then chartWidth = ReadNumber(node, "width") * POINTS_PER_CM
    If node.getAttribute("height") & "" <> "" Then chartHeight = ReadNumber(node, "height") * POINTS_PER_CM

    ' -1 は、Excelの初めの見た目。選んでいるセルの表が自動で入ることがあるので、先に空にする
    Set chartShape = target.Worksheet.Shapes.AddChart2(-1, chartKind, target.Left, target.Top)
    If chartWidth > 0 Then chartShape.Width = chartWidth
    If chartHeight > 0 Then chartShape.Height = chartHeight
    Set newChart = chartShape.Chart
    Do While newChart.SeriesCollection.Count > 0
        newChart.SeriesCollection(1).Delete
    Loop

    ' 全部の系列を2つ目の目盛りにはできないので、目盛りと色は、全部を足した後に決める
    Set addedSeries = New Collection
    For Each seriesNode In seriesNodes
        Set newSeries = AddSeries(newChart, lines, FindHeader(lines, ReadAttribute(seriesNode, "header")))
        chartKind = GetChartKind(seriesNode)
        If newSeries.ChartType <> chartKind Then newSeries.ChartType = chartKind
        addedSeries.Add Array(newSeries, seriesNode)
    Next
    For Each entry In addedSeries
        Set newSeries = entry(0)
        Set seriesNode = entry(1)
        If seriesNode.getAttribute("axis") & "" = "2" Then newSeries.AxisGroup = xlSecondary
        ApplySeriesClass newSeries, seriesNode
        ApplyLabel newSeries, seriesNode.selectSingleNode("label")
    Next
    ' 項目の並びを逆にする。数字の目盛りも一緒に反対側へ移るので、元の側に戻す
    If node.getAttribute("reversed") & "" = "true" And newChart.HasAxis(xlCategory) Then
        newChart.Axes(xlCategory).ReversePlotOrder = True
        newChart.Axes(xlCategory).Crosses = xlMaximum
        ' 2つ目の目盛りを使う系列は、隠れている2つ目の項目の軸に並ぶ。その軸を出さないと逆にできないので、出してから見えなくする
        If newChart.HasAxis(xlValue, xlSecondary) Then
            newChart.HasAxis(xlCategory, xlSecondary) = True
            With newChart.Axes(xlCategory, xlSecondary)
                .ReversePlotOrder = True
                .Crosses = xlAxisCrossesAutomatic
                .TickLabelPosition = xlTickLabelPositionNone
                .MajorTickMark = xlTickMarkNone
                .Format.Line.Visible = msoFalse
            End With
        End If
    End If
    ' <axis>は、書いた順に1つ目（xlPrimary = 1）と2つ目（xlSecondary = 2）の数字の目盛り。type="category" は項目の軸で、順番に数えない
    Set axisNodes = node.selectNodes("axis[not(@type='category')]")
    For axisNumber = 1 To WorksheetFunction.Min(axisNodes.Length, 2)
        ApplyAxis newChart, axisNodes(axisNumber - 1), xlValue, axisNumber
    Next
    Set categoryNode = node.selectSingleNode("axis[@type='category']")
    If Not categoryNode Is Nothing Then ApplyAxis newChart, categoryNode, xlCategory, xlPrimary

    ' 系列が1つだと、Excelが系列の名前を題名にするので、<title>がないか空なら消す
    Set titleNode = node.selectSingleNode("title[normalize-space()]")
    newChart.HasTitle = Not titleNode Is Nothing
    If newChart.HasTitle Then
        newChart.ChartTitle.Text = titleNode.Text
        ApplyFontClass titleNode, newChart.ChartTitle.Font
    End If
    Set legendNode = node.selectSingleNode("legend")
    newChart.HasLegend = node.selectSingleNode("legend[@hidden='true']") Is Nothing
    If newChart.HasLegend Then newChart.Legend.Position = xlLegendPositionBottom
    If newChart.HasLegend And Not legendNode Is Nothing Then
        Select Case legendNode.getAttribute("position") & ""
            Case "top"
                newChart.Legend.Position = xlLegendPositionTop
            Case "left"
                newChart.Legend.Position = xlLegendPositionLeft
            Case "right"
                newChart.Legend.Position = xlLegendPositionRight
        End Select
        ApplyFontClass legendNode, newChart.Legend.Font
    End If
    Set InsertChart = chartShape
    Exit Function

Failed:
    Common.LogProblem Err.Description, node.xml
    If Not chartShape Is Nothing Then chartShape.Delete
End Function

' dataに書いた範囲か表の名前を、セルの範囲にする。シート!A1:B5 や '4月 実績'!sales のように書くと、別のシートから探す
Private Function FindChartData(sheet As Worksheet, dataText As String) As Range
    Dim position As Long
    Dim sheetName As String

    On Error GoTo Failed
    position = InStrRev(dataText, "!")
    If position = 0 Then
        Set FindChartData = sheet.Range(dataText)
    Else
        sheetName = Left(dataText, position - 1)
        If sheetName Like "'*'" Then sheetName = Replace(Mid(sheetName, 2, Len(sheetName) - 2), "''", "'")
        Set FindChartData = sheet.Parent.Worksheets(sheetName).Range(Mid(dataText, position + 1))
    End If
    Exit Function

Failed:
    Err.Raise ERROR_INVALID_INPUT, , "dataの表が見つかりません: " & dataText
End Function

' 表の1列（transposedなら1行）を、グラフの系列として足す
Private Function AddSeries(ByVal newChart As Chart, ByVal lines As Range, ByVal lineIndex As Long) As Series
    Dim newSeries As Series

    Set newSeries = newChart.SeriesCollection.NewSeries
    With newSeries
        .Name = "=" & lines(lineIndex).Cells(1).Address(External:=True)
        .Values = SkipHeader(lines(lineIndex))
        .XValues = SkipHeader(lines(1))
    End With
    Set AddSeries = newSeries
End Function

' <bar>・<line>・<pie>のclassを設定する。使えるのは、塗る色の bg-[…] と、線の色の border-[…]
Private Sub ApplySeriesClass(ByVal target As Series, ByVal node As Object)
    Dim className As Variant

    On Error GoTo Failed
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        If Left(className, 4) = "bg-[" Then
            target.Format.Fill.ForeColor.RGB = ConvertColor(Mid(className, 4))
        ElseIf Left(className, 8) = "border-[" Then
            target.Format.Line.Visible = msoTrue
            target.Format.Line.ForeColor.RGB = ConvertColor(Mid(className, 8))
        End If
    Next
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' <label>があれば、棒や線や扇に数字を出す
Private Sub ApplyLabel(ByVal target As Series, ByVal node As Object)
    If node Is Nothing Then Exit Sub

    target.HasDataLabels = True
    If node.getAttribute("type") & "" = "percent" Then
        target.DataLabels.ShowPercentage = True
        target.DataLabels.ShowValue = False
    End If
    ApplyFontClass node, target.DataLabels.Font

    ' 折れ線や、積み上げた棒の外側のように、Excelが置けない場所は無視する
    On Error Resume Next
    If node.getAttribute("position") & "" = "inside" Then target.DataLabels.Position = xlLabelPositionInsideEnd
    If node.getAttribute("position") & "" = "outside" Then target.DataLabels.Position = xlLabelPositionOutsideEnd
End Sub

' <axis>の題名（単位）と、文字のクラスと、出す場所と、最小と最大を設定する。axisTypeは、数字の目盛りならxlValue、項目の軸ならxlCategory。その軸がグラフになければ、何もしない
Private Sub ApplyAxis(ByVal target As Chart, ByVal node As Object, ByVal axisType As Long, ByVal axisNumber As Long)
    Dim titleFont As Object

    On Error GoTo Failed
    If Not target.HasAxis(axisType, axisNumber) Then Exit Sub

    ' 数字の目盛りを、反対側に移す。目盛りが2つのときは、向かい合わせのままにする
    If axisType = xlValue And (node.getAttribute("position") & "" = "right" Or node.getAttribute("position") & "" = "top") Then
        If Not target.HasAxis(xlValue, xlSecondary) Then
            With target.Axes(xlCategory)
                .Crosses = IIf(.ReversePlotOrder, xlAxisCrossesAutomatic, xlMaximum)
            End With
        End If
    End If

    With target.Axes(axisType, axisNumber)
        If axisType = xlValue Then
            If node.getAttribute("min") & "" <> "" Then .MinimumScale = ReadNumber(node, "min")
            If node.getAttribute("max") & "" <> "" Then .MaximumScale = ReadNumber(node, "max")
        End If
        If node.Text <> "" Then
            .HasTitle = True
            .AxisTitle.Text = node.Text
        End If
        If .HasTitle Then Set titleFont = .AxisTitle.Font
        ApplyFontClass node, .TickLabels.Font, titleFont
    End With
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' classの文字のクラスを、グラフの文字に設定する。軸は、並んでいる文字と題名の2つに同じものを付ける
Private Sub ApplyFontClass(ByVal node As Object, ByVal target As Object, Optional ByVal secondTarget As Object)
    Dim className As Variant
    Dim styleName As String
    Dim styleValue As Variant

    On Error GoTo Failed
    For Each className In Split(ExpandClassNames(node.getAttribute("class") & ""), " ")
        className = ExpandVariable(CStr(className), node)
        ReadFontClass CStr(className), styleName, styleValue
        If Not IsEmpty(styleValue) Then
            CallByName target, Mid(styleName, 6), VbLet, styleValue
            If Not secondTarget Is Nothing Then CallByName secondTarget, Mid(styleName, 6), VbLet, styleValue
        End If
    Next
    Exit Sub

Failed:
    Common.LogProblem Err.Description, node.xml
    Resume Next
End Sub

' 1列か1行の範囲から、最初の見出しを除く
Private Function SkipHeader(ByVal target As Range) As Range
    Set SkipHeader = target.Worksheet.Range(target.Cells(2), target.Cells(target.Cells.Count))
End Function

' 見出しを探し、何番目の系列かを返す
Private Function FindHeader(ByVal lines As Range, headerText As String) As Long
    Dim lineIndex As Long

    For lineIndex = 2 To lines.Count
        If lines(lineIndex).Cells(1).Value & "" = headerText Then
            FindHeader = lineIndex
            Exit Function
        End If
    Next
    Err.Raise ERROR_INVALID_INPUT, , "見出しが表にありません: " & headerText
End Function

' <bar>・<line>・<pie>と、<chart>のstackedとhorizontalから、Excelのグラフの種類を決める
Private Function GetChartKind(ByVal node As Object) As Long
    Dim isStacked As Boolean

    isStacked = (node.parentNode.getAttribute("stacked") & "" = "true")
    Select Case node.nodeName
        Case "line"
            GetChartKind = xlLine
        Case "pie"
            GetChartKind = xlPie
        Case Else
            If node.parentNode.getAttribute("horizontal") & "" = "true" Then
                GetChartKind = IIf(isStacked, xlBarStacked, xlBarClustered)
            Else
                GetChartKind = IIf(isStacked, xlColumnStacked, xlColumnClustered)
            End If
    End Select
End Function
