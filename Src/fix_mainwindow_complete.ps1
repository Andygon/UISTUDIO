$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg' -Raw

# Fix OnClose method - add missing ENDIFs and remove stray "// ENDIF"
$content = $content -replace 'METHOD OnClose\(\) CLASS UIStudioMainWindow\s*[\s\S]*?RETURN \.T\.', @"
METHOD OnClose() CLASS UIStudioMainWindow
   LOCAL i
   
   FOR i := 1 TO Len( ::aOpenEditors )
      IF ::aOpenEditors[i]:IsModified()
         IF !MsgYesNo( "Hay archivos sin guardar. ¿Salir de todos modos?", HBIDE_NAME )
            RETURN .F.
         ENDIF
         EXIT
      ENDIF
   NEXT
   
   // Guardar configuración al cerrar
   GetAppState():SaveConfig()
   
RETURN .T.
"@

# Fix OnActivate method - add missing ENDIFs
$content = $content -replace 'METHOD OnActivate\(\) CLASS UIStudioMainWindow\s*[\s\S]*?RETURN NIL', @"
METHOD OnActivate() CLASS UIStudioMainWindow
   LOCAL hTest
   
   ::UpdateStatusBar()
   
   // Debug: check hWnd
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_onactivate_hwnd.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "OnActivate: hWnd=" + Str(Self:hWnd) + " nConfigTimerID=" + Str(::nConfigTimerID) + " aCmdLineArgs=" + Str(Len(::aCmdLineArgs)) + " at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::UpdateStatusBar()
   
   // Crear timer para auto-guardado de configuración (solo la primera vez)
   IF ::nConfigTimerID == 0
      ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 30000, 0 )
      
      // Debug: check SetTimer result
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_settimer_result.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "SetTimer result=" + Str(::nConfigTimerID) + " hWnd=" + Str(Self:hWnd) + " at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      IF ::nConfigTimerID != 0
         hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_timer_onactivate.txt", 0 )
         IF hTest >= 0
            FWrite( hTest, "Timer created in OnActivate with ID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
            FClose( hTest )
         ENDIF
      ENDIF
   ENDIF
   
   // Procesar argumentos de línea de comandos (solo la primera vez que se activa la ventana)
   IF !Empty( ::aCmdLineArgs )
      // Debug: before ProcessCmdLineArgs
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_onactivate_before_process.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "OnActivate: calling ProcessCmdLineArgs at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      ::ProcessCmdLineArgs()
      ::aCmdLineArgs := {}
      
      // Debug: after ProcessCmdLineArgs
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_onactivate_after_process.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "OnActivate: after ProcessCmdLineArgs at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
   ENDIF
RETURN NIL
"@

# Fix OnSize method - add missing ENDIFs
$content = $content -replace 'METHOD OnSize\( nSizeType, nW, nH \) CLASS UIStudioMainWindow\s*[\s\S]*?RETURN NIL', @"
METHOD OnSize( nSizeType, nW, nH ) CLASS UIStudioMainWindow
   LOCAL nBarH := 0
   LOCAL nStatusH := 24
   LOCAL nClientW, nClientH
   LOCAL nTreeW := ::oProjectTree:nRight - ::oProjectTree:nLeft
   LOCAL nOutH := ::oOutputPanel:nBottom - ::oOutputPanel:nTop
   LOCAL nSplitterV := ::oSplitterV:nLeft
   LOCAL nSplitterH := ::oSplitterH:nTop
   
   IF ::oToolBar:hWnd != 0
      nBarH := ::oToolBar:nBottom - ::oToolBar:nTop
   ENDIF
   
   ::oToolBar:SetPos( 0, 0, nW, nBarH )
   
   nClientW := nW
   nClientH := nH - nBarH - 24
   
   ::oProjectTree:SetPos( 0, 0, nSplitterV, nClientH - nOutH - 4 )
   ::oSplitterV:SetPos( nSplitterV, 0, 4, nClientH )
   ::oEditorTabs:SetPos( nSplitterV + 4, 0, nClientW - nSplitterV - 4, nClientH - nOutH - 4 )
   ::oSplitterH:SetPos( 0, nClientH - nOutH, nClientW, 4 )
   ::oOutputPanel:SetPos( 0, nClientH - nOutH + 4, nClientW, nOutH )
   ::oStatusBar:SetPos( 0, nH - 24, nW, 24 )
   
   IF ::nActiveEditor > 0 .and. ::nActiveEditor <= Len( ::aOpenEditors )
      ::aOpenEditors[ ::nActiveEditor ]:OnResize()
   ENDIF
   
RETURN NIL
"@

# Fix OnActivate method - remove stray diagnostic code
$content = $content -replace 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onactivate_hwnd\.txt", 0 \)', ''
$content = $content -replace 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_settimer_result\.txt", 0 \)', ''
$content = $content -replace 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_onactivate\.txt", 0 \)', ''
$content = $content -replace 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onactivate_before_process\.txt", 0 \)', ''
$content = $content -replace 'hTest := FCreate\( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onactivate_after_process\.txt", 0 \)', ''

$content | Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg'