$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix CLASS declaration - remove duplicate METHOD InputDialog after GetTabTitle
# The pattern is: "METHOD GetTabTitle()`r`n      METHOD InputDialog( cPrompt, cTitle, cDefault )"
$content = $content -replace "METHOD GetTabTitle\(\)\r\n      METHOD InputDialog\( cPrompt, cTitle, cDefault \)", "METHOD GetTabTitle()"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII