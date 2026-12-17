$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Add FUNCTION declaration before the first LOCAL in the InputDialog function
$old = @"
//----------------------------------------------------------------------------//
// Diálogo personalizado para entrada de texto (reemplaza InputBox)
//----------------------------------------------------------------------------//


    LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
"

$new = @"
//----------------------------------------------------------------------------//
// Diálogo personalizado para entrada de texto (reemplaza InputBox)
//----------------------------------------------------------------------------//

FUNCTION InputDialog( cPrompt, cTitle, cDefault )
   LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
"

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$content = $content -replace [regex]::Escape($old), $new

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline