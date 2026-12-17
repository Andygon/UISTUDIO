$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove METHOD InputDialog from CLASS declaration
$content = $content -replace '    METHOD InputDialog\( cPrompt, cTitle, cDefault \)`r`n', ''

# Change METHOD implementation to FUNCTION
$content = $content -replace 'METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl', 'FUNCTION InputDialog( cPrompt, cTitle, cDefault )'

# Update call sites from ::InputDialog to InputDialog
$content = $content -replace '::InputDialog\(', 'InputDialog('

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline