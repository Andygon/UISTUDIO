$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'
$new = @()
for ($i = 0; $i -lt $content.Count; $i++) {
    $new += $content[$i]
    # After "RETURN NIL" following "METHOD SetFocus() CLASS EditorControl"
    if ($content[$i] -match '^ RETURN NIL$' -and $i -gt 0 -and $content[$i-1] -match '::oScintilla:SetFocus\(\)') {
        $new += ""
        $new += "//----------------------------------------------------------------------------//"
        $new += "// Tab title"
        $new += "//----------------------------------------------------------------------------//"
        $new += ""
        $new += "METHOD GetTabTitle() CLASS EditorControl"
        $new += "    LOCAL cTitle := ::cFileTitle"
        $new += "    IF ::lModified"
        $new += "       cTitle += `"*`""
        $new += "   ENDIF"
        $new += "   IF ::lReadOnly"
        $new += "       cTitle += `"* [RO]*`""
        $new += "   ENDIF"
        $new += "RETURN cTitle"
    }
}
$new | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg'