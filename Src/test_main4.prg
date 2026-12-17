// UIStudio IDE - Main Entry Point
// Harbour + FiveWin 64-bit IDE for Harbour/FiveWin development
//
// Compilar: hbmk2 uistudio.hbp -comp=msvc -cpu=x86_64 -gui -mt -winuni -inc
//
// Requiere: FiveWin fwh2605 x64, Harbour 3.2+ MSVC22 x64

#require "hbgtgui"
#require "hbwin"

#include "FiveWin.ch"
#include "hbide.ch"
#include "scintilla.ch"

//----------------------------------------------------------------------------//
// Variables globales de la aplicación
//----------------------------------------------------------------------------//

PUBLIC oApp              // TApplication
PUBLIC oMainWindow       // MainWindow (TMDIFrame)
PUBLIC oAppState         // AppState singleton
PUBLIC cAppVersion := "0.1.0-alpha"
PUBLIC cAppName := "UIStudio"

//----------------------------------------------------------------------------//
// Function Main() - Punto de entrada
//----------------------------------------------------------------------------//

FUNCTION Main()
   LOCAL lSuccess := .T.
   LOCAL cErrorMsg := ""
   
   // Configurar handler de errores global
   ErrorBlock( {|oErr| App_ErrorHandler( oErr ) } )
   
   ? "Main started"
   RETURN 0

//----------------------------------------------------------------------------//
// Verificar dependencias críticas
//----------------------------------------------------------------------------//

PUBLIC FUNCTION CheckDependencies( cErrorMsg )
   LOCAL lOk := .T.
   LOCAL cMsg := ""
   
   cErrorMsg := cMsg
RETURN lOk

PUBLIC FUNCTION CheckMSVC()
RETURN .F.

PUBLIC FUNCTION ProcessCommandLine()
RETURN NIL

PUBLIC FUNCTION App_ErrorHandler( oErr )
   LOCAL cMsg := "Error en UIStudio:" + CRLF + CRLF
   ? cMsg
RETURN NIL