$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Fix the CLASS declaration section
# Replace the corrupted lines 113-120
$old = @"
    // Tab title
    METHOD GetTabTit()


    
    
()
    // Diálogo personalizado para entrada de texto
ENDCLASS
"@

$new = @"
    // Tab title
    METHOD GetTabTitle()
    
    // Diálogo personalizado para entrada de texto
ENDCLASS
"@

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII
$content = $content -replace [regex]::Escape($old), $new

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII