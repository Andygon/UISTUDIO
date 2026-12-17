content = open('MainWindow.prg', 'r', encoding='latin-1').read()

old = """    METHOD OnEditorTabChange( nTab )
    
    // Proyecto y Build
    METHOD OpenProject( cFile )"""

new = """    METHOD OnEditorTabChange( nTab )
    METHOD OnProjectTreeSelectionChange( oTree )
    METHOD OnProjectTreeFileActivate( cFile )
    
    // Proyecto y Build
    METHOD OpenProject( cFile )"""

content = content.replace(old, new)

open('MainWindow.prg', 'w', encoding='latin-1').write(content)
print("Fixed MainWindow CLASS declaration!")