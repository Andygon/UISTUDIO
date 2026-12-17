$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix the corrupted CLASS declaration section
# Replace the corrupted lines 114-115
$content = $content -replace "METHOD GetTabTit\(\)\r\n  \)\r\n", "METHOD GetTabTitle()\r\n"

# Also fix any remaining literal \r\n sequences
$content = $content -replace '`r`n', "`r`n"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII