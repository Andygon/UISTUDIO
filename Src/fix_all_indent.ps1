$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove all leading whitespace before LOCAL in the InputDialog function
$content = $content -replace 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)\r?\n\s+LOCAL', 'FUNCTION InputDialog( cPrompt, cTitle, cDefault )`r`nLOCAL'
$content = $content -replace '(\r?\n)\s+(LOCAL oEdit :=)', "`$1LOCAL oEdit :="
$content = $content -replace '(\r?\n)\s+(LOCAL oBtnOK :=)', "`$1LOCAL oBtnOK :="
$content = $content -replace '(\r?\n)\s+(LOCAL oBtnCancel :=)', "`$1LOCAL oBtnCancel :="
$content = $content -replace '(\r?\n)\s+(LOCAL oSay :=)', "`$1LOCAL oSay :="

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline