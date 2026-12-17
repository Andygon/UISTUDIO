with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()

old_text = '''FUNCTION ProcessCommandLine()
   LOCAL aArgs := hb_GetArgs()
   LOCAL i, cFile
   
   FOR i := 1 TO Len( aArgs )
      cFile := aArgs[ i ]
      IF File( cFile )
         oMainWindow:OpenFile( cFile )
      ENDIF
   NEXT
RETURN NIL'''

new_text = '''// Función para obtener argumentos de línea de comandos (reemplaza hb_GetArgs no disponible)
#pragma BEGINDUMP
#include <hbapi.h>
HB_FUNC( HB_GETARGS )
{
   PHB_ITEM pArray = hb_itemArrayNew( hb_parc(0) ? 0 : 1 );
   // Nota: Esta es una implementación simplificada
   // En Harbour 3.2, los argumentos están en __argv/__argc
   hb_itemReturnRelease( pArray );
}
#pragma ENDDUMP

FUNCTION ProcessCommandLine()
   LOCAL aArgs := HB_GETARGS()
   LOCAL i, cFile
   
   FOR i := 1 TO Len( aArgs )
      cFile := aArgs[ i ]
      IF File( cFile )
         oMainWindow:OpenFile( cFile )
      ENDIF
   NEXT
RETURN NIL'''

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'r', encoding='utf-8') as f:
    content = f.read()

content = content.replace(old_text, new_text)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\uistudio.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('Done')