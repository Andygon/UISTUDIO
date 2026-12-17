with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Fix Initialize() - remove timer creation
old_init = """// Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()
    
    // Timer para guardar configuración periódicamente (cada 10 segundos)
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_create.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "Creating timer at " + Time() + CRLF )
       FClose( hTest )
    ENDIF
    
    ::oConfigTimer := TTimer():New( 10000, {|| GetAppState():SaveConfig() }, Self )
    IF ::oConfigTimer != NIL
       ::oConfigTimer:Activate()
       
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_activate.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "Timer activated at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
    ELSE
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_null.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "Timer is NIL at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
    ENDIF
    
RETURN lSuccess"""

new_init = """// Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()
    
RETURN lSuccess"""

content = content.replace(old_init, new_init)

# Fix OnActivate() - add timer creation
old_activate = """METHOD OnActivate() CLASS UIStudioMainWindow
   ::UpdateStatusBar()
   
   // Crear timer para auto-guardado de configuración (solo la primera vez)
   IF ::nConfigTimerID == 0
      ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 30000, 0 )
   ENDIF
RETURN NIL"""

new_activate = """METHOD OnActivate() CLASS UIStudioMainWindow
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
RETURN NIL"""

content = content.replace(old_activate, new_activate)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')