# excellent-dev.xlsm に src の .bas を取り込み直し、RunTests を実行して、結果をターミナルに出す
# 実行:  powershell -ExecutionPolicy Bypass -File test\run-tests.ps1
# 名前を書くと、そのテストだけを実行する（いくつでも書ける。* も使える。単体テストは unit）
#        powershell -ExecutionPolicy Bypass -File test\run-tests.ps1 cell-problems component* unit
# NG が1件でもあれば、終了コードを 1 にする
# 先に Excel の「トラスト センター」→「マクロの設定」で、
# 「VBA プロジェクト オブジェクト モデルへのアクセスを信頼する」をオンにしておく（.bas を取り込むのに必要）

param([Parameter(ValueFromRemainingArguments = $true)][string[]]$TestNames)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$bookPath = Join-Path $root "excellent-dev.xlsm"

# まれに Excel がテストの途中で落ちるので、そのときは1回だけやり直す
foreach ($attempt in 1, 2) {
    $otherIds = @(Get-Process EXCEL -ErrorAction SilentlyContinue | ForEach-Object { $_.Id })
    $excel = New-Object -ComObject Excel.Application
    $excelId = Get-Process EXCEL | Where-Object { $otherIds -notcontains $_.Id } | ForEach-Object { $_.Id }
    # <freeze>（ウィンドウ枠の固定）は、Excel を画面に出していないと設定できないので、実行中は画面に出す
    $excel.Visible = $true
    $excel.DisplayAlerts = $false
    $exitCode = 1
    $running = $false
    try {
        # 読み取り専用で開くので、取り込んだモジュールは excellent-dev.xlsm に保存されない
        $book = $excel.Workbooks.Open($bookPath, 0, $true)

        try {
            $components = $book.VBProject.VBComponents
        } catch {
            throw "VBA のモジュールを取り込めません。Excel の「トラスト センター」→「マクロの設定」で、「VBA プロジェクト オブジェクト モデルへのアクセスを信頼する」をオンにしてください。"
        }
        # 同じ名前のモジュールを先にすべて消してから取り込む（残っていると「TestRunner1」のような名前で入る）
        $files = Get-ChildItem (Join-Path $root "src") -Filter *.bas
        foreach ($file in $files) {
            foreach ($component in @($components)) {
                if ($component.Name -eq $file.BaseName) { $components.Remove($component) }
            }
        }
        foreach ($file in $files) { [void]$components.Import($file.FullName) }

        $running = $true
        $excel.Run("'" + $book.Name + "'!TestRunner.RunTestsWithoutMessage", ($TestNames -join " "))
        $running = $false

        $sheet = $book.Worksheets.Item("テスト")
        $ngCount = 0
        $row = 5
        while ($sheet.Cells.Item($row, 1).Text -ne "") {
            $status = $sheet.Cells.Item($row, 4).Text
            $line = "{0,-4} {1,-6} {2} / {3}" -f $status, $sheet.Cells.Item($row, 1).Text, $sheet.Cells.Item($row, 2).Text, $sheet.Cells.Item($row, 3).Text
            if ($status -eq "NG") {
                $ngCount++
                Write-Host $line -ForegroundColor Red
                Write-Host ("     " + ($sheet.Cells.Item($row, 5).Text -replace "`n", "`n     "))
            } else {
                Write-Host $line
            }
            $row++
        }
        Write-Host ""
        Write-Host $sheet.Range("A2").Text
        if ($ngCount -eq 0) { $exitCode = 0 }
    } catch {
        Write-Host $_.Exception.Message -ForegroundColor Red
    } finally {
        if ($running) {
            # Excel が落ちたか、返事をしない。残っていれば、ここで開いた Excel だけを強制的に終わらせる
            Stop-Process -Id $excelId -Force -ErrorAction SilentlyContinue
        } else {
            # テストで作ったブックも、保存せずに閉じる
            foreach ($openBook in @($excel.Workbooks)) { $openBook.Close($false) }
            $excel.Quit()
        }
        [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($excel)
    }
    if (-not $running) { break }
    if ($attempt -eq 1) { Write-Host "Excel がテストの途中で止まったので、開き直して、もう一度だけ実行します。" -ForegroundColor Yellow }
}
exit $exitCode
