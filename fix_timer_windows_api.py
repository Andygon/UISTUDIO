with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """// Timer para guardar configuración periódicamente (cada 10 segundos)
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

new = """// Timer para guardar configuración periódicamente (cada 10 segundos) usando Windows API SetTimer
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_create.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "Creating timer at " + Time() + CRLF )
       FClose( hTest )
    ENDIF
    
    // Usar SetTimer de Windows API directamente
    // SetTimer( hWnd, nIDEvent, uElapse, lpTimerFunc )
    ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 10000, 0 )
    IF ::nConfigTimerID != 0
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_activate.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "Timer activated with ID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
    ELSE
       hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_null.txt", 0 )
       IF hTest >= 0
          FWrite( hTest, "SetTimer failed at " + Time() + CRLF )
          FClose( hTest )
       ENDIF
    ENDIF
    
RETURN lSuccess"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')