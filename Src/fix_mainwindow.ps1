$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw

# Fix Initialize method - remove stray ENDIFs
$content = $content -replace "`r`n   ENDIF`r`n`r`n   // 1\. El men", "`r`n   // 1. El men"
$content = $content -replace "`r`n   ENDIF`r`n`r`n   // 2\. Crear toolbar", "`r`n   // 2. Crear toolbar"
$content = $content -replace "`r`n   ENDIF`r`n`r`n   // 3\. Crear statusbar", "`r`n   // 3. Crear statusbar"
$content = $content -replace "`r`n   ENDIF`r`n`r`n   // 3\. Crear layout principal", "`r`n   // 3. Crear layout principal"
$content = $content -replace "`r`n   ENDIF`r`n`r`n   // ENDIF", "`r`n"

# Remove stray ENDIFs in OnActivate method
$content = $content -replace "`r`n      ENDIF`r`n`r`n       ::UpdateStatusBar\(\)", "      ::UpdateStatusBar()"
$content = $content -replace "`r`n      ENDIF`r`n`r`n       IF ::nConfigTimerID == 0", "      IF ::nConfigTimerID == 0"
$content = $content -replace "`r`n      ENDIF`r`n`r`n       IF ::nConfigTimerID != 0", "      IF ::nConfigTimerID != 0"
$content = $content -replace "`r`n      ENDIF`r`n`r`n   ENDIF", "   ENDIF"
$content = $content -replace "`r`n      ENDIF`r`n`r`n   RETURN NIL", "   RETURN NIL"

# Fix OnSize method - remove stray ENDIFs
$content = $content -replace "`r`n    ENDIF`r`n`r`n    nClientW := nW", "   nClientW := nW"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oProjectTree:SetPos", "   ::oProjectTree:SetPos"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oSplitterV:SetPos", "   ::oSplitterV:SetPos"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oEditorTabs:SetPos", "   ::oEditorTabs:SetPos"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oSplitterH:SetPos", "   ::oSplitterH:SetPos"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oOutputPanel:SetPos", "   ::oOutputPanel:SetPos"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oStatusBar:SetPos", "   ::oStatusBar:SetPos"

# Fix OnClose method - remove stray ENDIF
$content = $content -replace "`r`n   ENDIF`r`n`r`n    // Guardar configuraci", "   // Guardar configur"

# Fix OnActivate method - remove stray ENDIFs
$content = $content -replace "`r`n    ENDIF`r`n`r`n       IF ::nConfigTimerID == 0", "      IF ::nConfigTimerID == 0"
$content = $content -replace "`r`n      ENDIF`r`n`r`n      IF ::nConfigTimerID != 0", "      IF ::nConfigTimerID != 0"
$content = $content -replace "`r`n      ENDIF`r`n`r`n       ENDIF", "      ENDIF"
$content = $content -replace "`r`n    ENDIF`r`n`r`n       ENDIF", "    ENDIF"

# Fix OnSize method - remove stray ENDIFs around nBarH calculation
$content = $content -replace "`r`n    ENDIF`r`n`r`n    ::oToolBar:SetPos", "   ::oToolBar:SetPos"
$content = $content -replace "`r`n    ENDIF`r`n`r`n    nClientW := nW", "   nClientW := nW"

# Fix OnActivate method - remove stray ENDIFs
$content = $content -replace "`r`n    ENDIF`r`n`r`n       ::UpdateStatusBar\(\)", "      ::UpdateStatusBar()"
$content = $content -replace "`r`n      ENDIF`r`n`r`n       IF ::nConfigTimerID == 0", "      IF ::nConfigTimerID == 0"
$content = $content -replace "`r`n      ENDIF`r`n`r`n       IF ::nConfigTimerID != 0", "      IF ::nConfigTimerID != 0"
$content = $content -replace "`r`n      ENDIF`r`n`r`n       ENDIF", "      ENDIF"
$content = $content -replace "`r`n    ENDIF`r`n`r`n       ENDIF", "    ENDIF"

# Fix OnClose method - remove stray ENDIF
$content = $content -replace "`r`n   ENDIF`r`n`r`n    // Guardar configuraci", "   // Guardar configur"

$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'