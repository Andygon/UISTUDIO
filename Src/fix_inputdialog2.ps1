$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove METHOD InputDialog from CLASS declaration (keep only the FUNCTION)
$content = $content -replace '    METHOD InputDialog\( cPrompt, cTitle, cDefault \)`r`n', ''

# Remove duplicate FUNCTION InputDialog (keep only the first one)
$content = $content -replace 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)`r`n(?:.*?`r`n)*?FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)', 'FUNCTION InputDialog( cPrompt, cTitle, cDefault )'

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline