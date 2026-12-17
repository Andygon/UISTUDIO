$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg'
$new = @()
for ($i = 0; $i -lt $content.Count; $i++) {
    $new += $content[$i]
    $line = $content[$i]
    if ($line -match 'EXIT' -and $i -gt 0 -and $content[$i-1] -match 'File\( cPathItem') {
        $new += ""
        $new += '       // Debug: write detected path'
        $new += '       LOCAL hDebug := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\debug_autodetect.txt", 0 )'
        $new += '       IF hDebug >= 0'
        $new += '          FWrite( hDebug, "Detected ScintillaDLL: " + ::cScintillaDLL + CRLF )'
        $new += '          FClose( hDebug )'
        $new += '       ENDIF'
    }
}
$new | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg'