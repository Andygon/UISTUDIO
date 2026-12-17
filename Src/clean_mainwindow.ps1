$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw

# Remove lToolBarBgSet from CLASS DATA section
$content = $content -replace "   DATA lToolBarBgSet     // \.T\. cuando fondo de toolbar ya establecido\s*`r`n", ""

# Remove ::lToolBarBgSet := .F. from New()
$content = $content -replace "`r`n   ::lToolBarBgSet := \.F\.", ""

# Remove all FCreate/FWrite diagnostic blocks - pattern: hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_*.txt", 0 )...ENDIF
# This regex removes blocks like:
# hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_*.txt", 0 )
# IF hTest >= 0
#    FWrite( hTest, "..." + Time() + CRLF )
#    FClose( hTest )
# ENDIF

# First, remove single-line debug writes
$content = $content -replace "`r`n   // Debug:.*?`r`n", "`r`n"
$content = $content -replace "`r`n   // Debug after.*?`r`n", "`r`n"
$content = $content -replace "`r`n   // Debug before.*?`r`n", "`r`n"

# Remove FCreate/FWrite/ENDIF blocks (multi-line)
$pattern = 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_.*?\.txt", 0 \)`r`n   IF hTest >= 0`r`n      FWrite\( hTest, ".*?" \+ Time\(\) \+ CRLF \)`r`n      FClose\( hTest \)`r`n   ENDIF`r`n'
$content = $content -replace $pattern, ""

# Also remove FCreate blocks with different text patterns
$pattern2 = 'LOCAL hTest`r`n   hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_.*?\.txt", 0 \)`r`n   IF hTest >= 0`r`n      FWrite\( hTest, ".*?" \+ Time\(\) \+ CRLF \)`r`n      FClose\( hTest \)`r`n   ENDIF`r`n'
$content = $content -replace $pattern2, ""

# Remove standalone FCreate blocks
$pattern3 = 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_.*?\.txt", 0 \)`r`n   IF hTest >= 0`r`n      FWrite\( hTest, ".*?" \+ Time\(\) \+ CRLF \)`r`n      FClose\( hTest \)`r`n   ENDIF`r`n'
$content = $content -replace $pattern3, ""

# Remove ::lToolBarBgSet := .F. from New()
$content = $content -replace "`r`n   ::lToolBarBgSet := \.F\.", ""

# Remove lToolBarBgSet from CLASS DATA section
$content = $content -replace "   DATA lToolBarBgSet     // \.T\. cuando fondo de toolbar ya establecido`r`n", ""

# Clean up extra blank lines
$content = $content -replace "`r`n`r`n`r`n", "`r`n`r`n"

$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'