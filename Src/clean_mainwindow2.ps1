$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw

# Remove all lines containing test_*.txt and FCreate/FWrite debug patterns
$lines = $content -split "`r`n"
$newLines = @()
$skipBlock = $false
$braceCount = 0

for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    $trimmed = $line.Trim()
    
    # Skip lines with test_*.txt
    if ($line -match 'test_.*\.txt') {
        continue
    }
    
    # Skip lines with FCreate for test files
    if ($line -match 'FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_') {
        continue
    }
    
    # Skip lines with ::lToolBarBgSet
    if ($line -match 'lToolBarBgSet') {
        continue
    }
    
    # Skip debug comment lines
    if ($trimmed -match '^// Debug:') {
        continue
    }
    
    # Skip debug comment lines with "Debug:"
    if ($trimmed -match '^// Debug') {
        continue
    }
    
    $newLines += $line
}

$newContent = $newLines -join "`r`n"
$newContent | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'