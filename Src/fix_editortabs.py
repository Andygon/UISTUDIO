content = open('EditorTabs.prg', 'r', encoding='latin-1').read()

old = """    // Eventos
    METHOD OnTabClick()
    
    // Resize
    METHOD OnSize( nW, nH )

ENDCLASS"""

new = """    // Eventos
    METHOD OnTabClick()
    
    // Navegación de tabs
    METHOD SwitchToTab( nIndex )
    
    // Resize
    METHOD OnSize( nW, nH )

ENDCLASS"""

content = content.replace(old, new)

open('EditorTabs.prg', 'w', encoding='latin-1').write(content)
print("Fixed EditorTabs CLASS declaration!")