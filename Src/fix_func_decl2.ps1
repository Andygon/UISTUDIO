$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

$old = "//----------------------------------------------------------------------------//`r`n// Diálogo personalizado para entrada de texto (reemplaza InputBox)`r`n//----------------------------------------------------------------------------//`r`n`r`n    LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )"

$new = "//----------------------------------------------------------------------------//`r`n// Diálogo personalizado para entrada de texto (reemplaza InputBox)`r`n//----------------------------------------------------------------------------//`r`n`r`nFUNCTION InputDialog( cPrompt, cTitle, cDefault )`r`n   LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )"

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$content = $content -replace [regex]::Escape($old), $new

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline