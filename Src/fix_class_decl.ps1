$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Replace the CLASS declaration event methods
$content = $content -replace 'METHOD OnCharAdded\( nChar \)', 'METHOD OnUpdateUI()'
$content = $content -replace 'METHOD OnModifyAttempt\(\)', 'METHOD OnKeyDown( nKey, nFlags )'
$content = $content -replace 'METHOD OnDwellStart\( nPos, nLine \)', 'METHOD OnESC()'
$content = $content -replace 'METHOD OnCharAdded\( nChar \)`r`n    METHOD OnUpdateUI\(\)`r`n    METHOD OnModifyAttempt\(\)`r`n    METHOD OnMarginClick\( nMargin, nPos \)`r`n    METHOD OnDwellStart\( nPos, nLine \)`r`n    METHOD OnKeyDown\( nKey, nFlags \)', 'METHOD OnUpdateUI()`r`n    METHOD OnKeyDown( nKey, nFlags )`r`n    METHOD OnMarginClick( nMargin, nPos )`r`n    METHOD OnESC()`r`n    METHOD OnDropFiles( nRow, nCol, uDropInfo )'

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline