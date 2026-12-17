with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """::lLayoutReady := .T.
    
    // Guardar configuración inicial para probar que funciona
    GetAppState():SaveConfig()
    
RETURN lSuccess"""

new = """::lLayoutReady := .T.
    
    // Guardar configuración inicial
    GetAppState():SaveConfig()
    
    // Timer para auto-guardado periódico (cada 30 segundos) usando Windows API SetTimer
    ::nAutoSaveTimerID := SetTimer( Self:hWnd, 9998, 30000, 0 )
    
RETURN lSuccess"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')