$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$lines = $content -split "`r`n"
$newLines = @()
$inClassMethod = $false
$ifDepth = 0

for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    $trimmed = $line.Trim()
    
    # Detect class method start
    if ($trimmed -match '^METHOD\s+\w+\s*\(.*\)\s*CLASS\s+\w+') {
        $inClassMethod = $true
        $ifDepth = 0
    }
    
    # Track IF/ENDIF depth in class methods
    if ($trimmed -match '^METHOD\s+\w+') {
        # This could be a method definition or a callback
        if ($trimmed -notmatch '^METHOD\s+\w+_CB') {
            $inClassMethod = $true
            $ifDepth = 0
        }
    }
    
    # Detect RETURN that ends a class method
    if ($trimmed -eq 'RETURN .T.' -or $trimmed -eq 'RETURN .F.' -or $trimmed -eq 'RETURN NIL' -or $trimmed -eq 'RETURN lSuccess' -or $trimmed -eq 'RETURN oEditor' -or $trimmed -eq 'RETURN oProject' -or $trimmed -eq 'RETURN Self' -or $trimmed -match '^RETURN\s') {
        # Check if we're in a class method and need to close IFs
        # We'll handle this by checking the next line for METHOD or ENDCLASS
    }
    
    $newLines += $line
}

$newContent = $newLines -join "`r`n"
$newContent | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'