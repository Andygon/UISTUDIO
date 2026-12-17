// UIStudio IDE - Main Entry Point
// Harbour + FiveWin 64-bit IDE for Harbour/FiveWin development
//
// Compilar: hbmk2 uistudio.hbp -comp=msvc -cpu=x86_64 -gui -mt -winuni -inc
//
// Requiere: FiveWin fwh2605 x64, Harbour 3.2+ MSVC22 x64

// Variables globales de la aplicación (STATIC para acceso en módulo único)
// Deben declararse ANTES de cualquier include que genere código
// STATIC sin inicialización es solo declaración (no ejecutable)
STATIC oMainWindow       // UIStudioMainWindow (TMDIFrame)
STATIC cAppVersion       // Versión de la aplicación
STATIC cAppName          // Nombre de la aplicación
// lInErrorHandler ahora es PUBLIC (definido en App_ErrorHandler)

#define HBIDE_DEBUG

#include <hbclass.ch>
#include "FiveWinWrapper.ch"
#include "hbide.ch"
#include "scintilla_wrap.ch"
#include "HarbourCompat.ch"

// Función para acceder al singleton UIAppState (evita problema de accessor STATIC)
// Definida DESPUÉS de los includes para evitar error "STATIC declaration follows executable statement"
FUNCTION GetAppState()
   STATIC oInstance
   
   // Debug: write test file to verify GetAppState is called
   LOCAL hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_getappstate.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "GetAppState called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   IF oInstance == NIL
      oInstance := CUIAppState():New()
   ENDIF
   RETURN oInstance

//----------------------------------------------------------------------------//
// Configurar DPI awareness para Windows 10+
//----------------------------------------------------------------------------//

#pragma BEGINDUMP
#include <windows.h>
HB_FUNC( SETPROCESSDPIAWARE )
{
   SetProcessDPIAware();
}
#pragma ENDDUMP

//----------------------------------------------------------------------------//
// Funciones para obtener argumentos de línea de comandos usando hb_cmdarg API
//----------------------------------------------------------------------------//

#pragma BEGINDUMP
#include <hbapi.h>

// Get argument count (excluding program name)
HB_FUNC( HB_GETARGC )
{
   int argc = hb_cmdargARGC();
   hb_retni( argc > 1 ? argc - 1 : 0 );
}

// Get argument by index (1-based for real arguments, i.e., argv[1] is first real arg)
HB_FUNC( HB_GETARGV )
{
   int nIndex = hb_parni( 1 );
   int argc = hb_cmdargARGC();
   
   if( nIndex >= 1 && nIndex < argc )
   {
      const char * pszArg = hb_cmdargARGVN( nIndex );
      if( pszArg )
         hb_retc( pszArg );
      else
         hb_retc( "" );
   }
   else
   {
      hb_retc( "" );
   }
}
#pragma ENDDUMP

//----------------------------------------------------------------------------//
// Verificar MSVC instalado
//----------------------------------------------------------------------------//

FUNCTION CheckMSVC()
   LOCAL cVSWhere := GetEnv( "ProgramFiles(x86)" ) + "\Microsoft Visual Studio\Installer\vswhere.exe"
   LOCAL cOutput := ""
   LOCAL cQuotedVSWhere
   
   // Comillas para rutas con espacios
   cQuotedVSWhere := '"' + cVSWhere + '"'
   
   // Intentar vswhere.exe
   IF File( cVSWhere )
      cOutput := GetCmdOutput( cQuotedVSWhere + " -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath" )
      IF !Empty( cOutput )
         RETURN .T.
      ENDIF
   ENDIF
   
   // Fallback: buscar en PATH
   cOutput := GetCmdOutput( "where cl.exe" )
   IF !Empty( cOutput )
      RETURN .T.
   ENDIF
   
RETURN .F.

//----------------------------------------------------------------------------//
// Function Main() - Punto de entrada
//----------------------------------------------------------------------------//

FUNCTION Main()
   LOCAL lSuccess := .T.
   LOCAL cErrorMsg := ""
   LOCAL hTest
   LOCAL hTest2
   LOCAL hTest3
   LOCAL i
   LOCAL nArgc
   
   // Debug: write test file to verify Main is called
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_main.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "Main called at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Debug: before GetAppState
   hTest3 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_before_getappstate.txt", 0 )
   IF hTest3 >= 0
      FWrite( hTest3, "Before GetAppState at " + Time() + CRLF )
      FClose( hTest3 )
   ENDIF
   
   // Inicializar variables globales
   cAppVersion := "0.1.0-alpha"
   cAppName := "UIStudio"
   
   // Configurar DPI awareness para Windows 10+
   SETPROCESSDPIAWARE()
   
   // Inicializar estado de la aplicación (con handler de errores por defecto de Harbour)
   GetAppState():LoadConfig()
   
   // Debug: after LoadConfig
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_after_loadconfig.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "After LoadConfig at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   // Verificar dependencias críticas
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_before_checkdeps.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "Before CheckDependencies at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   IF !CheckDependencies( @cErrorMsg )
      MsgStop( cErrorMsg, cAppName + " - Error de dependencias" )
      RETURN 1
   ENDIF
   
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_after_checkdeps.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "After CheckDependencies at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   // Crear ventana principal MDI
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_before_new.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "Before New() at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   oMainWindow := UIStudioMainWindow():New()
   
   // Debug: after window creation
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_after_new.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "After New() at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   // Inicializar componentes UI
   IF !oMainWindow:Initialize()
      MsgStop( "Error inicializando ventana principal", cAppName )
      RETURN 1
   ENDIF
   
   // Debug: after Initialize
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_after_initialize.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "After Initialize at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   // Guardar argumentos de línea de comandos para procesar después de activar la ventana
   nArgc := HB_GETARGC()
   oMainWindow:aCmdLineArgs := {}
   FOR i := 1 TO nArgc
      AAdd( oMainWindow:aCmdLineArgs, HB_GETARGV( i ) )
   NEXT
   
   // Restaurar layout guardado
   GetAppState():RestoreLayout( oMainWindow )
   
   // Debug: after RestoreLayout
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_after_restorelayout.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "After RestoreLayout at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   // Mostrar y activar ventana principal (inicia el message loop de FiveWin)
   ACTIVATE WINDOW oMainWindow MAXIMIZED
   
   // Debug: after ACTIVATE WINDOW (should only reach here on close)
   hTest2 := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_after_activate.txt", 0 )
   IF hTest2 >= 0
      FWrite( hTest2, "After ACTIVATE at " + Time() + CRLF )
      FClose( hTest2 )
   ENDIF
   
   // Guardar configuración al salir
   GetAppState():SaveConfig()
   GetAppState():SaveLayout( oMainWindow )
   
RETURN 0

//----------------------------------------------------------------------------//
// Verificar dependencias críticas
//----------------------------------------------------------------------------//

FUNCTION CheckDependencies( cErrorMsg )
   LOCAL lOk := .T.
   LOCAL cMsg := ""
   LOCAL cHBRoot := GetAppState():GetHBRoot()
   LOCAL cFWRoot := GetAppState():GetFWRoot()
   LOCAL cScintillaDLL
   LOCAL hTest
   
   // Debug: write test file to verify CheckDependencies is called
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_checkdeps_start.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "CheckDependencies started at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Verificar Harbour
   IF Empty( cHBRoot ) .or. !File( cHBRoot + "\bin\win\msvc64\harbour.exe" )
      cMsg += "Harbour 64-bit MSVC no encontrado en: " + cHBRoot + CRLF
      lOk := .F.
   ENDIF
   
   IF Empty( cHBRoot ) .or. !File( cHBRoot + "\bin\win\msvc64\hbmk2.exe" )
      cMsg += "hbmk2 no encontrado en: " + cHBRoot + "\bin\win\msvc64\" + CRLF
      lOk := .F.
   ENDIF
   
   // Verificar FiveWin
   IF Empty( cFWRoot ) .or. !File( cFWRoot + "\include\fivewin.ch" )
      cMsg += "FiveWin 64-bit no encontrado en: " + cFWRoot + CRLF
      lOk := .F.
   ENDIF
   
   IF Empty( cFWRoot ) .or. !File( cFWRoot + "\lib\FiveH64.lib" )
      cMsg += "FiveWin libs (FiveH64.lib) no encontradas en: " + cFWRoot + "\lib\" + CRLF
      lOk := .F.
   ENDIF
   
   // Verificar Scintilla DLL x64 (FiveWin las provee en dll/ o resources/)
   cScintillaDLL := cFWRoot + "\dll\SciLexer64.dll"
   IF !File( cScintillaDLL )
      // Buscar en recursos de HarbourBuilder como fallback
      cScintillaDLL := HB_DirBase() + "..\resources\x64\SciLexer64.dll"
      IF !File( cScintillaDLL )
         cMsg += "ADVERTENCIA: SciLexer64.dll no encontrada. " + ;
                 "El editor usará RichEdit como fallback." + CRLF
         // No es error fatal, solo advertencia
      ENDIF
   ENDIF
   GetAppState():SetScintillaDLL( cScintillaDLL )
   
   // Verificar MSVC (cl.exe, link.exe)
   IF !CheckMSVC()
      cMsg += "ADVERTENCIA: MSVC22 (cl.exe, link.exe) no detectado. " + ;
              "La compilación requerirá configuración manual." + CRLF
      // No es error fatal
   ENDIF
   
   cErrorMsg := cMsg
RETURN lOk

//----------------------------------------------------------------------------//
// Procesar argumentos de línea de comandos
//----------------------------------------------------------------------------//

FUNCTION ProcessCommandLine()
   LOCAL aArgs := {}
   LOCAL i, nArgc, cFile
   
   // Debug: write test file to verify ProcessCommandLine is called
   LOCAL hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ProcessCommandLine START at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   // Get argument count
   nArgc := HB_GETARGC()
   
   // Debug: after HB_GETARGC
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_after_getargc.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ProcessCommandLine after HB_GETARGC at " + Time() + " argc=" + Str(nArgc) + CRLF )
      FClose( hTest )
   ENDIF
   
   // Get each argument
   FOR i := 1 TO nArgc
      cFile := HB_GETARGV( i )
      
      // Debug: each argument
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_arg_" + StrZero(i,2) + ".txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "Arg " + Str(i) + " = '" + cFile + "' at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      // Debug: condition check
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_cond_" + StrZero(i,2) + ".txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "Cond check: Empty=" + If(Empty(cFile),"T","F") + " File=" + If(File(cFile),"T","F") + " at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      IF !Empty( cFile ) .and. File( cFile )
         AAdd( aArgs, cFile )
         
         // Debug: added to array
         hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_added_" + StrZero(i,2) + ".txt", 0 )
         IF hTest >= 0
            FWrite( hTest, "Added to array, Len=" + Str(Len(aArgs)) + " at " + Time() + CRLF )
            FClose( hTest )
         ENDIF
      ENDIF
   NEXT
   
   // Debug: after getting args
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_after_loop.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ProcessCommandLine after loop at " + Time() + " args=" + Str(Len(aArgs)) + CRLF )
      FClose( hTest )
   ENDIF
   
   // Open each file
   FOR i := 1 TO Len( aArgs )
      cFile := aArgs[ i ]
      
      // Debug: before OpenFile
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_before_open.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "Before OpenFile: " + cFile + " at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      IF File( cFile )
         oMainWindow:OpenFile( cFile )
      ENDIF
      
      // Debug: after OpenFile
      hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_after_open.txt", 0 )
      IF hTest >= 0
         FWrite( hTest, "After OpenFile: " + cFile + " at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
   NEXT
   
   // Debug: after opening files
   hTest := FCreate( "C:\PRG\XDCODE\PRJ\UISTUDIO\test_processcmdline_end.txt", 0 )
   IF hTest >= 0
      FWrite( hTest, "ProcessCommandLine END at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Global Error Handler - DESHABILITADO: FiveWin genera error.log automáticamente
//----------------------------------------------------------------------------//

// Error handler personalizado deshabilitado para evitar recursión con FiveWin
// FiveWin maneja errores y genera error.log automáticamente