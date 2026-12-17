content = open('BuildEngine.prg', 'r', encoding='latin-1').read()

old = """METHOD RunCommand( cCmd ) CLASS BuildEngine
   LOCAL cOutput := ""
   LOCAL nExit
   LOCAL cLine
   LOCAL cCmdWithEnv := ::GetEnvironmentSetup() + " " + cCmd
   LOCAL cTempFile := hb_FTempName( "uistudio_build_" )
   LOCAL aLines := {}
   LOCAL i := 0
   
   HBIDE_LOG( "Executing: " + cCmdWithEnv )
   
   // Ejecutar redirigiendo salida a archivo temporal para capturar stdout/stderr
   cCmdWithEnv += " > " + cTempFile + " 2>&1"
   
   // Usar hb_Run para ejecutar - con .T. retorna el exit code
   nExit := hb_Run( cCmdWithEnv, .T. )
   
   ::nExitCode := nExit
   
   // Leer salida del archivo temporal
   IF File( cTempFile )
      cOutput := MemoRead( cTempFile )
      FErase( cTempFile )
   ENDIF
   
   // Procesar línea por línea para parsing de errores (usar hb_Split para dividir por CRLF)
   IF !Empty( cOutput )
      aLines := hb_Split( cOutput, CRLF )
      FOR i := 1 TO Len( aLines )
         cLine := aLines[ i ]
         ::ProcessOutputLine( cLine )
      NEXT
   ENDIF
   
   ::lSuccess := ( nExit == 0 )
   
   HBIDE_LOG( "Exit code: " + Str( nExit ) + ", Success: " + If(::lSuccess,"YES","NO") )
   
RETURN ::lSuccess"""

new = """METHOD RunCommand( cCmd ) CLASS BuildEngine
   LOCAL cOutput := ""
   LOCAL nExit
   LOCAL cLine
   LOCAL cCmdWithEnv := ::GetEnvironmentSetup() + " " + cCmd
   LOCAL cTempFile := hb_TempName( "uistudio_build_" )
   
   HBIDE_LOG( "Executing: " + cCmdWithEnv )
   
   // Ejecutar redirigiendo salida a archivo temporal para capturar stdout/stderr
   cCmdWithEnv += " > " + cTempFile + " 2>&1"
   
   // Usar hb_Run para ejecutar - con .T. retorna el exit code
   nExit := hb_Run( cCmdWithEnv, .T. )
   
   ::nExitCode := nExit
   
   // Leer salida del archivo temporal
   IF File( cTempFile )
      cOutput := MemoRead( cTempFile )
      FErase( cTempFile )
   ENDIF
   
   // Procesar línea por línea para parsing de errores (usar función propia para dividir por CRLF)
   IF !Empty( cOutput )
      LOCAL aLines := StrSplitLines( cOutput )
      LOCAL i
      FOR i := 1 TO Len( aLines )
         cLine := aLines[ i ]
         ::ProcessOutputLine( cLine )
      NEXT
   ENDIF
   
   ::lSuccess := ( nExit == 0 )
   
   HBIDE_LOG( "Exit code: " + Str( nExit ) + ", Success: " + If(::lSuccess,"YES","NO") )
   
RETURN ::lSuccess


//----------------------------------------------------------------------------//
// Función auxiliar: dividir string por CRLF
//----------------------------------------------------------------------------//

FUNCTION StrSplitLines( cStr )
   LOCAL aLines := {}
   LOCAL nPos := 1
   LOCAL nLen := Len( cStr )
   LOCAL cLine := ""
   
   IF Empty( cStr )
      RETURN aLines
   ENDIF
   
   WHILE nPos <= nLen
      LOCAL nEnd := At( CRLF, SubStr( cStr, nPos ) )
      IF nEnd == 0
         cLine := SubStr( cStr, nPos )
         nPos := nLen + 1
      ELSE
         cLine := SubStr( cStr, nPos, nEnd - 1 )
         nPos := nPos + nEnd + 1
      ENDIF
      AAdd( aLines, cLine )
   ENDDO
   
RETURN aLines"""

content = content.replace(old, new)

open('BuildEngine.prg', 'w', encoding='latin-1').write(content)
print("Fixed BuildEngine.prg!")