// Test mínimo para verificar linkado de funciones Harbour
// Usando Windows API directo en lugar de funciones Harbour faltantes
#include "hbide.ch"
#include "fivewin.ch"

FUNCTION Main()
   LOCAL cFile, cBuffer := Space( 260 ), cIniFile := "test.ini"
   LOCAL ofn := OPENFILENAME()
   
   // Probar GETFILENAME usando Windows API GetOpenFileName
   ofn:lStructSize := Len( ofn )
   ofn:hwndOwner := 0
   ofn:lpstrFilter := "Archivos PRG\0*.prg\0Todos\0*.*\0"
   ofn:lpstrFile := cBuffer
   ofn:nMaxFile := Len( cBuffer )
   ofn:lpstrTitle := "Seleccionar archivo"
   ofn:Flags := OFN_FILEMUSTEXIST + OFN_PATHMUSTEXIST
   
   IF GetOpenFileName( @ofn )
      cFile := Left( cBuffer, At( Chr(0), cBuffer ) - 1 )
      ? "Archivo: " + cFile
   ELSE
      ? "Cancelado"
   ENDIF
   
   // Probar INIREAD/INIWRITE usando Windows API
   WritePrivateProfileString( "Test", "Key", "Value", cIniFile )
   cBuffer := Space( 255 )
   GetPrivateProfileString( "Test", "Key", "Default", @cBuffer, 255, cIniFile )
   ? "INIREAD: " + AllTrim( cBuffer )
   
   // HB_GETARGS - usar hb_GetArgs() de hbrtl.lib
   ? "HB_GETARGS: " + hb_GetArgs()
   
   // HB_GETEXITCODE - usar hb_GetExitCode() de hbvm.lib
   ? "HB_GETEXITCODE: " + hb_GetExitCode()
   
   // W32_SETDPIAWARE - usar Windows API SetProcessDPIAware
   SetProcessDPIAware()
   ? "W32_SETDPIAWARE OK"
   
RETURN 0