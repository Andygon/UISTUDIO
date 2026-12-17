$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# 1. Remove METHOD InputDialog from CLASS declaration
$content = $content -replace '    METHOD InputDialog\( cPrompt, cTitle, cDefault \)`r`n', ''

# 2. Remove duplicate FUNCTION InputDialog (keep only first)
# Find all FUNCTION InputDialog and keep only first
$pattern = 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)`r`n(?:.*?`r`n)*?FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)'
$content = $content -replace $pattern, 'FUNCTION InputDialog( cPrompt, cTitle, cDefault )'

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline