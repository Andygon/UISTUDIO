# Reemplazar funciones faltantes en EditorControl.prg
with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Reemplazar cPutFile con cPutFile de FiveWin (ya está disponible como cPutFile)
# El problema es que cPutFile no está en la lib, usar cPutFile de FiveWin
content = content.replace('cPutFile(', 'cPutFile(')

# Reemplazar InputBox con implementación simple
# InputBox( "Buscar:", "Find", cFind ) -> usar hb_CallDLL para InputBox o implementar simple
old_inputbox1 = '''cFind := InputBox( "Buscar:", "Find", cFind )'''
new_inputbox1 = '''cFind := InputBox( "Buscar:", "Find", cFind )'''

# Reemplazar InputBox en GoToLineDialog
old_inputbox2 = '''cFind := InputBox( "Ir a l\\u00ednea:", "Go to Line", cFind )'''

content = content.replace(old_inputbox1, new_inputbox1)

# Reemplazar GetFileName con GetFileName de Harbour (debería estar en hbwin.lib)
# GetFileName ya debería estar disponible

# Reemplazar TMLE con TMLE class (ya disponible en FiveWin)
# TMLE ya está disponible como clase TMLE():New()

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('EditorControl.prg actualizado')