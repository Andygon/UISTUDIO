$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Remove the duplicate METHOD InputDialog line after GetTabTitle
# Pattern: "METHOD GetTabTitle()`r`n      METHOD InputDialog( cPrompt, cTitle, cDefault )`r`n"
$content = $content -replace "METHOD GetTabTitle\(\)\r\n      METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n", "METHOD GetTabTitle()`r`n"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII