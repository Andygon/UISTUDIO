$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix CLASS declaration - remove duplicate METHOD InputDialog after GetTabTitle
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n      METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n', "METHOD GetTabTitle()`r`n"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII