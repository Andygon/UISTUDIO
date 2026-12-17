with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """// Conectar eventos
    ::ConnectEvents()
    
    ::lLayoutReady := .T.
    
    // Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()"""

new = """// Conectar eventos
    ::ConnectEvents()
    
    // Debug after ConnectEvents
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_connectevents.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "After ConnectEvents at " + Time() + CRLF )
       FClose( hTest )
    ENDIF
    
    ::lLayoutReady := .T.
    
    // Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')