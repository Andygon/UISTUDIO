with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """// Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()
    
    // Timer para guardar configuración periódicamente (cada 10 segundos)
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_create.txt", 0 )"""

new = """// Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()
    
    // Debug after SaveConfig
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_after_saveconfig.txt", 0 )
    IF hTest >= 0
       FWrite( hTest, "After SaveConfig at " + Time() + CRLF )
       FClose( hTest )
    ENDIF
    
    // Timer para guardar configuración periódicamente (cada 10 segundos)
    hTest := FCreate( "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_timer_create.txt", 0 )"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')