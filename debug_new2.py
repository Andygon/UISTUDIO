with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """METHOD New() CLASS UIStudioMainWindow
   ::aOpenEditors := {}
   ::nActiveEditor := 0
   ::lLayoutReady := .F.
   ::nConfigTimerID := 0
   
   // Debug: before Super:New
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_new_before_super.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Before Super:New at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Llamar al constructor padre TMDIFrame para crear oWndClient (MDI client con scrollbars)
   // TMDIFrame:New( nTop, nLeft, nBottom, nRight, cTitle, nStyle, oMenu, oBrush,;
   //                oIcon, nClrFore, nClrBack, lVScroll, lHScroll, nMenuInfo,;
   //                cBorder, oWnd, lPixel, cVarName, nHelpID, lUnicode, nWidth, nHeight )
   ::Super:New( 0, 0, 900, 1400, HBIDE_NAME + " " + HBIDE_VERSION,;
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPCHILDREN ),;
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

new = """METHOD New() CLASS UIStudioMainWindow
   LOCAL hTest
   
   ::aOpenEditors := {}
   ::nActiveEditor := 0
   ::lLayoutReady := .F.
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
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPCHILDREN ),;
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

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')