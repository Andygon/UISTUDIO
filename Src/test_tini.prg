#include "FiveWin.ch"

FUNCTION Main()
   LOCAL oIni
   LOCAL cVal
   
   oIni := TINI():New( "test.ini" )
   
   // Check what methods are available
   ?? "TINI created"
   ?? "Type:", ValType( oIni )
   
   // Test methods
   oIni:Write( "Test", "Key", "Value" )
   ?? "Write OK"
   
   cVal := oIni:Read( "Test", "Key", "Default" )
   ?? "Read:", cVal
   
RETURN NIL