$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg' -Raw

# Fix the LoadConfig method - replace the broken section
$old = @"
METHOD LoadConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL cContent, aLines, i, cLine, cSection, cKey, cValue
   LOCAL nPos
   
   ENDIF
   
   ENDIF
   
   ENDIF
   
   IF !File( cIni )
      ENDIF
      RETURN .F.  // Primera ejecución, usar defaults
   ENDIF
   
   ENDIF
   
   cContent := MemoRead( cIni )
   
   ENDIF
   
   IF Empty( cContent )
      RETURN .F.
   ENDIF
   
   ENDIF
   
   cContent := MemoRead( cIni )
   IF Empty( cContent )
      RETURN .F.
   ENDIF
   
   ENDIF
   
   // Parsear INI manualmente
   aLines := StrSplitLines( cContent )
   cSection := ""
"@

$new = @"
METHOD LoadConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL cContent, aLines, i, cLine, cSection, cKey, cValue
   LOCAL nPos
   
   IF !File( cIni )
      RETURN .F.  // Primera ejecución, usar defaults
   ENDIF
   
   cContent := MemoRead( cIni )
   
   IF Empty( cContent )
      RETURN .F.
   ENDIF
   
   // Parsear INI manualmente
   aLines := StrSplitLines( cContent )
   cSection := ""
"@

$content = $content -replace [regex]::Escape($old), $new
$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg'