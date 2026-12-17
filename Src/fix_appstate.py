content = open('AppState.prg', 'r', encoding='latin-1').read()

# Fix the CLASS declaration - add missing DATA cCurrentProject
old = """   // Proyecto actual
   DATA oProject   // Objeto Project actual (renamed to avoid accessor conflict)
   DATA cCurrentDir       // Directorio de trabajo actual"""

new = """   // Proyecto actual
   DATA oProject          // Objeto Project actual
   DATA cCurrentProject   // Ruta al archivo .uip del proyecto actual
   DATA cCurrentDir       // Directorio de trabajo actual"""

content = content.replace(old, new)

open('AppState.prg', 'w', encoding='latin-1').write(content)
print("Fixed CLASS declaration - added DATA cCurrentProject!")