$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix the CLASS declaration - remove the stray ")" after METHOD GetTabTitle()
# Pattern: "METHOD GetTabTitle()\r\n  )" -> "METHOD GetTabTitle()"
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n  \)', 'METHOD GetTabTitle()'

# Also fix any remaining literal \r\n sequences
$content = $content -replace '`r`n', "`r`n"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII