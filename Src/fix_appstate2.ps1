$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg' -Raw

# Find the LoadConfig method and replace everything from "METHOD LoadConfig() CLASS CUIAppState" 
# to "// Parsear INI manualmente" with a clean version

$pattern = 'METHOD LoadConfig\(\) CLASS CUIAppState\s*[\s\S]*?// Parsear INI manualmente'
$replacement = @"
METHOD LoadConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL cContent, aLines, i, cLine, cSection, cKey, cValue
   LOCAL nPos
   
   IF !File( cIni )
      RETURN .F.  // Primera ejecuci??n, usar defaults
   ENDIF
   
   cContent := MemoRead( cIni )
   
   IF Empty( cContent )
      RETURN .F.
   ENDIF
   
   // Parsear INI manualmente
"@

$content = $content -replace $pattern, $replacement
$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg'