$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$lines = $content -split "`r`n"
$newLines = @()
$inFunction = $false
$functionName = ""
$ifDepth = 0

for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    $trimmed = $line.Trim()
    
    # Detect function start
    if ($trimmed -match '^FUNCTION\s+(\w+)_CB\(\)') {
        $inFunction = $true
        $functionName = $matches[1]
        $ifDepth = 0
    }
    
    # Track IF/ENDIF depth within callback functions
    if ($inFunction) {
        if ($trimmed -match '^IF ') {
            $ifDepth++
        } elseif ($trimmed -eq 'ENDIF') {
            $ifDepth--
        }
        
        # Check if we're at RETURN NIL (end of callback function)
        if ($trimmed -eq 'RETURN NIL') {
            # Add missing ENDIFs before RETURN NIL
            while ($ifDepth -gt 0) {
                $newLines += "   ENDIF"
                $ifDepth--
            }
            $inFunction = $false
        }
    }
    
    $newLines += $line
}

$newContent = $newLines -join "`r`n"
$newContent | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'