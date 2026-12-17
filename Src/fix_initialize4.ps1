$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$lines = $content -split "`r`n"
$newLines = @()

for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    $lineNum = $i + 1
    
    # Fix Initialize method - replace "// ENDIF" comments with actual ENDIF statements
    # Line 857: "   // ENDIF" after first IF
    # Line 864: "   // ENDIF" after second IF
    # Line 871: "   // ENDIF" after third IF
    if ($line -match '^\s*// ENDIF$' -and ($i -ge 855 -and $i -le 875)) {
        $newLines += "   ENDIF"
        continue
    }
    
    $newLines += $line
}

$newContent = $newLines -join "`r`n"
$newContent | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'