with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Remove all debug statements from New() method
old_new = """METHOD New() CLASS UIStudioMainWindow
   LOCAL hTest
   
   // Debug: New() entry - simple test
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_new_entry.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "New() ENTRY at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug after first assignment
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_aopeneditors.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After aOpenEditors at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::aOpenEditors := {}
   
   // Debug after second assignment
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_nactiveeditor.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After nActiveEditor at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::nActiveEditor := 0
   
   // Debug after third assignment
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_llayoutready.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After lLayoutReady at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::lLayoutReady := .F.
   
   // Debug after fourth assignment
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_nconfigtimerid.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After nConfigTimerID at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::nConfigTimerID := 0
   
   // Debug: before Super:New
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_new_before_super.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before Super:New at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Llamar al constructor padre TMDIFrame para crear oWndClient (MDI client con scrollbars)
   // TMDIFrame:New( nTop, nLeft, nBottom, nRight, cTitle, nStyle, oMenu, oBrush,;
   //                oIcon, nClrFore, nClrBack, lVScroll, lHScroll, nMenuInfo,;
   //                cBorder, oWnd, lPixel, cVarName, nHelpID, lUnicode, nWidth, nHeight )
   ::Super:New( 0, 0, 900, 1400, HBIDE_NAME + " " + HBIDE_VERSION,;
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPSIBLINGS ),;
                oMenu, NIL, NIL,;
                GetSysColor( 8 ), GetSysColor( 12 ),;  // COLOR_WINDOWTEXT=8, COLOR_APPWORKSPACE=12;
                .F., .F., NIL,;
                NIL, NIL, .F., NIL, NIL, FW_SetUnicode(), 1400, 900 )
   
   // Debug: after Super:New
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_new_after_super.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After Super:New at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
RETURN Self"""

new_new = """METHOD New() CLASS UIStudioMainWindow
   ::aOpenEditors := {}
   ::nActiveEditor := 0
   ::lLayoutReady := .F.
   ::nConfigTimerID := 0
   ::lInOnLostFocus := .F.
   
   // Llamar al constructor padre TMDIFrame para crear oWndClient (MDI client con scrollbars)
   // TMDIFrame:New( nTop, nLeft, nBottom, nRight, cTitle, nStyle, oMenu, oBrush,;
   //                oIcon, nClrFore, nClrBack, lVScroll, lHScroll, nMenuInfo,;
   //                cBorder, oWnd, lPixel, cVarName, nHelpID, lUnicode, nWidth, nHeight )
   ::Super:New( 0, 0, 900, 1400, HBIDE_NAME + " " + HBIDE_VERSION,;
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPSIBLINGS ),;
                oMenu, NIL, NIL,;
                GetSysColor( 8 ), GetSysColor( 12 ),;  // COLOR_WINDOWTEXT=8, COLOR_APPWORKSPACE=12;
                .F., .F., NIL,;
                NIL, NIL, .F., NIL, NIL, FW_SetUnicode(), 1400, 900 )
   
RETURN Self"""

content = content.replace(old_new, new_new)

# Remove debug statements from Initialize()
old_init = """METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   LOCAL hTest
   
   // Debug: write test file to verify Initialize is called
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_initialize.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Initialize called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // 1. El menú ya está definido via preprocesador y asociado a la ventana
   // No necesitamos BuildMainMenu()
   
   // 2. Crear toolbar
   IF !::CreateToolBar()
      lSuccess := .F.
   ENDIF
   
   // Debug after CreateToolBar
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_toolbar.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateToolBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF
   
   // 3. Crear statusbar
   IF !::CreateStatusBar()
      lSuccess := .F.
   ENDIF
   
   // Debug after CreateStatusBar
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_statusbar.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateStatusBar at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   ENDIF
   
   // Debug after CreateLayout
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_layout.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After CreateLayout at " + Time() + " lSuccess=" + If(lSuccess,"T","F") + CRLF )
      FClose( hTest )
   ENDIF
   
   // Conectar eventos
   ::ConnectEvents()
   
   ::lLayoutReady := .T.
   
   // Guardar configuración inicial para probar que funciona
   GetAppState():SaveConfig()
   
RETURN lSuccess"""

new_init = """METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   
   // 1. El menú ya está definido via preprocesador y asociado a la ventana
   // No necesitamos BuildMainMenu()
   
   // 2. Crear toolbar
   IF !::CreateToolBar()
      lSuccess := .F.
   ENDIF
   
   // 3. Crear statusbar
   IF !::CreateStatusBar()
      lSuccess := .F.
   ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   ENDIF
   
   // Conectar eventos
   ::ConnectEvents()
   
   ::lLayoutReady := .T.
   
   // Guardar configuración inicial
   GetAppState():SaveConfig()
   
RETURN lSuccess"""

content = content.replace(old_init, new_init)

# Remove debug from ConnectEvents
old_connect = """METHOD ConnectEvents() CLASS UIStudioMainWindow
   // Debug: ConnectEvents called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_start.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents started at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug before bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_before_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bQueryClose: called before close, return .T. to allow or .F. to cancel
   // bLostFocus: no params - window deactivation (save config here as fallback)
   // bGotFocus: no params - window activation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   
   // Debug after bResized
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bresized.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bResized at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bValid := {|oSelf| 
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_bqueryclose.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "bQueryClose called at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
       ::OnClose() 
    }
   
   // Debug after bQueryClose
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bvalid.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bValid at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bLostFocus := {|| ::OnLostFocus() }
   
   // Debug after bLostFocus
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_blostfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bLostFocus at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::bGotFocus := {|| ::OnActivate() }
   
   // Debug after bGotFocus
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_bgotfocus.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "After bGotFocus at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug: ConnectEvents completed
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_connectevents_end.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ConnectEvents completed at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
RETURN NIL"""

new_connect = """METHOD ConnectEvents() CLASS UIStudioMainWindow
   // FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bValid: called before close, return .T. to allow or .F. to cancel
   // bGotFocus: no params - window activation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }
   ::bValid := {|oSelf| ::OnClose() }
   ::bGotFocus := {|| ::OnActivate() }
   ::bLostFocus := {|| ::OnLostFocus() }
RETURN NIL"""

content = content.replace(old_connect, new_connect)

# Clean up OnLostFocus
old_lostfocus = """METHOD OnLostFocus() CLASS UIStudioMainWindow
   // Guardar configuración al perder foco (fallback si OnClose no se ejecuta)
   IF ::lInOnLostFocus
      RETURN NIL
   ENDIF
   ::lInOnLostFocus := .T.
   GetAppState():SaveConfig()
   ::lInOnLostFocus := .F.
RETURN NIL"""

new_lostfocus = """METHOD OnLostFocus() CLASS UIStudioMainWindow
   // Guardar configuración al perder foco (fallback si OnClose no se ejecuta)
   GetAppState():SaveConfig()
RETURN NIL"""

content = content.replace(old_lostfocus, new_lostfocus)

# Clean up OnClose
old_close = """METHOD OnClose() CLASS UIStudioMainWindow
   LOCAL i
   
   // Debug: write test file to verify OnClose is called
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onclose.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "OnClose called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   FOR i := 1 TO Len( ::aOpenEditors )"""

new_close = """METHOD OnClose() CLASS UIStudioMainWindow
   LOCAL i
   
   FOR i := 1 TO Len( ::aOpenEditors )"""

content = content.replace(old_close, new_close)

# Remove lInOnLostFocus DATA member (no longer needed)
content = content.replace("""   DATA lInOnLostFocus   // Flag para evitar recursión en OnLostFocus
   
   //----------------------------------------------------------------------------//
   // Constructor""", """   DATA lInOnLostFocus   // Flag para evitar recursión en OnLostFocus (ya no se usa, se mantiene por compatibilidad)

   //----------------------------------------------------------------------------//
   // Constructor""")

# Remove OnActivate debug
content = content.replace("""METHOD OnActivate() CLASS UIStudioMainWindow
   ::UpdateStatusBar()
   
   // Crear timer para auto-guardado de configuración (solo la primera vez)
   IF ::nConfigTimerID == 0
      ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 30000, 0 )
      IF ::nConfigTimerID != 0
         LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_onactivate.txt", 0 )
         IF hTest >= 0
            FWrite( hTest, "Timer created in OnActivate with ID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
            FClose( hTest )
         ENDIF
      ENDIF
   ENDIF
RETURN NIL""", """METHOD OnActivate() CLASS UIStudioMainWindow
   ::UpdateStatusBar()
RETURN NIL""")

# Remove nConfigTimerID DATA member (no longer needed for timer)
content = content.replace("""   DATA nConfigTimerID    // Timer ID para auto-guardado de configuración

    //----------------------------------------------------------------------------//
    // Constructor""", """    DATA nConfigTimerID    // Timer ID para auto-guardado de configuración (pendiente implementación)

    //----------------------------------------------------------------------------//
    // Constructor""")

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')