$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$lines = $content -split "`r`n"
$newLines = @()

foreach ($line in $lines) {
    $trimmed = $line.Trim()
    
    # Remove stray ENDIF lines that are not part of a valid IF block
    # These are ENDIF lines that appear without a corresponding IF
    if ($trimmed -eq 'ENDIF' -and $newLines.Count -gt 0) {
        # Check if the previous non-comment, non-empty line is an IF statement
        $hasMatchingIf = $false
        for ($j = $newLines.Count - 1; $j -ge 0; $j--) {
            $prevTrimmed = $newLines[$j].Trim()
            if ($prevTrimmed -match '^IF ') {
                $hasMatchingIf = $true
                break
            }
            if ($prevTrimmed -ne '' -and $prevTrimmed -notmatch '^//') {
                break
            }
        }
        if (-not $hasMatchingIf) {
            continue  # Skip this stray ENDIF
        }
    }
    
    # Also remove stray ENDIF lines that are alone on a line with just whitespace
    if ($trimmed -eq 'ENDIF' -and $newLines.Count -gt 0) {
        # Check if previous meaningful line is an IF
        $prevMeaningful = ""
        for ($j = $newLines.Count - 1; $j -ge 0; $j--) {
            $pt = $newLines[$j].Trim()
            if ($pt -ne '' -and $pt -notmatch '^//') {
                $prevMeaningful = $pt
                break
            }
        }
        if ($prevMeaningful -notmatch '^IF ') {
            continue  # Skip stray ENDIF
        }
    }
    
    $newLines += $line
}

$newContent = $newLines -join "`r`n"
$newContent | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'