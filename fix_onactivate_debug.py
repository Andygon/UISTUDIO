with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """METHOD OnActivate() CLASS UIStudioMainWindow
   LOCAL hTest
   
   ::UpdateStatusBar()
   
   // Crear timer para auto-guardado de configuración (solo la primera vez)
   IF ::nConfigTimerID == 0
      ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 30000, 0 )
      IF ::nConfigTimerID != 0
         hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_onactivate.txt", 0 )
         IF hTest >= 0
            FWrite( hTest, "Timer created in OnActivate with ID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
            FClose( hTest )
         ENDIF
      ENDIF
   ENDIF
RETURN NIL"""

new = """METHOD OnActivate() CLASS UIStudioMainWindow
   LOCAL hTest
   
   ::UpdateStatusBar()
   
   // Debug: check hWnd
   hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_onactivate_hwnd.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "OnActivate: hWnd=" + Str(Self:hWnd) + " nConfigTimerID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::UpdateStatusBar()
   
   // Crear timer para auto-guardado de configuración (solo la primera vez)
   IF ::nConfigTimerID == 0
      ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 30000, 0 )
      
      // Debug: check SetTimer result
      hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_settimer_result.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "SetTimer result=" + Str(::nConfigTimerID) + " hWnd=" + Str(Self:hWnd) + " at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      IF ::nConfigTimerID != 0
         hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_onactivate.txt", 0 )
         IF hTest >= 0
            FWrite( hTest, "Timer created in OnActivate with ID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
            FClose( hTest )
         ENDIF
      ENDIF
   ENDIF
RETURN NIL"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')