with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old_text = '''    // Crear aplicación FiveWin
    oApp := TApplication():New( cAppName )
    oApp:SetMain( NIL )  // Se asignará después
    
    // Configurar DPI awareness para Windows 10+
    hb_CallDLL( "user32.dll", "SetProcessDPIAware" )'''

new_text = '''    // Crear aplicación FiveWin
    oApp := TApplication():New( cAppName )
    oApp:SetMain( NIL )  // Se asignará después
    
    // Configurar DPI awareness para Windows 10+
    // Usar pragma para llamar a Windows API directamente (hb_CallDLL no disponible en 3.2.0dev)
    #pragma BEGINDUMP
    #include <windows.h>
    HB_FUNC( SETPROCESSDPIAWARE )
    {
       SetProcessDPIAware();
    }
    #pragma ENDDUMP
    
    SETPROCESSDPIAWARE()'''

content = content.replace(old_text, new_text)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')