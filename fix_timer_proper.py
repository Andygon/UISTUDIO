with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """// Guardar configuración inicial para probar que funciona
   GetAppState():SaveConfig()
   
RETURN lSuccess

//----------------------------------------------------------------------------//"""

new = """// Guardar configuración inicial para probar que funciona
   GetAppState():SaveConfig()
   
   // Timer para guardar configuración periódicamente (cada 10 segundos)
   LOCAL hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_create.txt", 0 )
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
   
RETURN lSuccess

//----------------------------------------------------------------------------//"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')