$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove METHOD InputDialog from CLASS declaration
$content = $content -replace '    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r?\n', ''

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline