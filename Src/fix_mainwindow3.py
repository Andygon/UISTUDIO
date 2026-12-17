content = open('MainWindow.prg', 'r', encoding='latin-1').read()

old = "    METHOD OnEditorTabChange( nTab )\n   \n   // Proyecto y Build\n   METHOD OpenProject( cFile )"

new = "    METHOD OnEditorTabChange( nTab )\n    METHOD OnProjectTreeSelectionChange( oTree )\n    METHOD OnProjectTreeFileActivate( cFile )\n   \n   // Proyecto y Build\n   METHOD OpenProject( cFile )"

content = content.replace(old, new)

open('MainWindow.prg', 'w', encoding='latin-1').write(content)
print("Fixed MainWindow CLASS declaration!")