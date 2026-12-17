$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw
$lines = $content -split "`r`n"
$newLines = @()

foreach ($line in $lines) {
    $trimmed = $line.Trim()
    
    # Skip lines containing diagnostic patterns
    if ($line -match 'test_.*\.txt') { continue }
    if ($line -match 'FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_') { continue }
    if ($line -match 'FWrite\( hTest') { continue }
    if ($line -match 'FClose\( hTest \)') { continue }
    if ($line -match 'hTest := FCreate') { continue }
    if ($line -match 'hTest := ') { continue }
    if ($line -match 'LOCAL hTest') { continue }
    if ($line -match 'lToolBarBgSet') { continue }
    if ($trimmed -match '^// Debug') { continue }
    if ($trimmed -match '^// Debug:') { continue }
    if ($line -match 'test_.*\.txt') { continue }
    if ($line -match 'hTest :=') { continue }
    if ($line -match 'hTest =') { continue }
    if ($line -match 'FWrite\( hTest') { continue }
    if ($line -match 'FClose\( hTest') { continue }
    if ($trimmed -eq 'IF hTest >= 0') { continue }
    if ($trimmed -eq 'ENDIF' -and ($newLines[-1] -match 'IF hTest >= 0')) { continue }
    if ($line -match 'hTest >=') { continue }
    
    $newLines += $line
}

$newContent = $newLines -join "`r`n"
$newContent | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'