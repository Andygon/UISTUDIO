$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove indentation before first LOCAL in InputDialog function
$old = @"
FUNCTION InputDialog( cPrompt, cTitle, cDefault )
   LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
"

$new = @"
FUNCTION InputDialog( cPrompt, cTitle, cDefault )
LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
"

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$content = $content -replace [regex]::Escape($old), $new

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline