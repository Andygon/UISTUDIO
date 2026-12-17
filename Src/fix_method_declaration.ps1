$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Fix CLASS declaration - should be METHOD InputDialog, not Self:InputDialog
$content = $content -replace 'METHOD Self:InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD InputDialog( cPrompt, cTitle, cDefault )'

# Fix implementation - should be METHOD InputDialog CLASS EditorControl
$content = $content -replace 'FUNCTION Self:InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl'
$content = $content -replace 'METHOD GetTabTitle\(\)`r`n    METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl', 'METHOD GetTabTitle()`r`n    METHOD InputDialog( cPrompt, cTitle, cDefault )'

# Fix call sites - should be ::InputDialog( or Self:InputDialog( (without extra Self:)
$content = $content -replace 'Self:Self:InputDialog\(', 'Self:InputDialog('

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline