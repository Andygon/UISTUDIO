with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old = """    // Estado
    DATA aOpenEditors      // Array de EditorControl abiertos
    DATA nActiveEditor     // Índice del editor activo (1-based)
    DATA lLayoutReady      // .T. cuando layout inicializado

    //----------------------------------------------------------------------------//
    // Constructor"""

new = """    // Estado
    DATA aOpenEditors      // Array de EditorControl abiertos
    DATA nActiveEditor     // Índice del editor activo (1-based)
    DATA lLayoutReady      // .T. cuando layout inicializado
    DATA nConfigTimerID    // Timer ID para auto-guardado de configuración

    //----------------------------------------------------------------------------//
    // Constructor"""

content = content.replace(old, new)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\MainWindow.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')