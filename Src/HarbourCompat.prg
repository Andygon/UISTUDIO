// HarbourCompat.prg
// Compatibilidad para funciones Harbour faltantes en 3.2.0dev
// Implementa funciones faltantes usando FiveWin classes y Windows API

#include "FiveWinWrapper.ch"
#include "hbide.ch"

//----------------------------------------------------------------------------//
// INI Functions - usando TIni class de FiveWin
//----------------------------------------------------------------------------//

FUNCTION IniRead( cSection, cKey, cDefault, cIniFile )
   LOCAL oIni := TIni():New( cIniFile )
   LOCAL cValue := oIni:Get( cSection, cKey, cDefault )
RETURN cValue

FUNCTION IniWrite( cSection, cKey, cValue, cIniFile )
   LOCAL oIni := TIni():New( cIniFile )
   oIni:Set( cSection, cKey, cValue )
RETURN .T.

//----------------------------------------------------------------------------//
// File Dialog Functions - usando FiveWin cGetFile/cPutFile
//----------------------------------------------------------------------------//
// NOTA: cPutFile existe en FiveWin/hbwin.lib como cPutFile()
// GetFileName es una función nativa de Harbour

//----------------------------------------------------------------------------//
// InputBox - implementación usando FiveWin cGetFile como fallback
//----------------------------------------------------------------------------//

FUNCTION InputBox( cPrompt, cTitle, cDefault )
   LOCAL cResult := Space( 255 )
   
   // Usar diálogo de Windows simple via cGetFile con filtro vacío no funciona bien
   // Implementar diálogo simple usando TEdit en ventana modal
   LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
   LOCAL oEdit := TEdit():New( 20, 20, 360, 24, oDialog )
   LOCAL oBtnOK := TButton():New( 240, 60, 70, 30, "OK", oDialog, {|| oDialog:End( 1 ) } )
   LOCAL oBtnCancel := TButton():New( 320, 60, 70, 30, "Cancel", oDialog, {|| oDialog:End( 0 ) } )
   LOCAL oSay := TSay():New( 20, 0, cPrompt, oDialog )
   
   oEdit:VALUE := cDefault
   oBtnOK:DEFAULT := .T.
   oBtnCancel:CANCEL := .T.
   
   IF oDialog:Activate() == 1
      RETURN oEdit:VALUE
   ENDIF
RETURN cDefault

//----------------------------------------------------------------------------//
// File Path Functions
//----------------------------------------------------------------------------//

FUNCTION GetFileExt( cFileName )
   LOCAL cExt := ""
   LOCAL nPos := RAt( ".", cFileName )
   IF nPos > 0
      cExt := SubStr( cFileName, nPos + 1 )
   ENDIF
RETURN Lower( cExt )

FUNCTION GetFileName( cFilePath )
   LOCAL nPos := RAt( "\", cFilePath )
   LOCAL nPos2 := RAt( "/", cFilePath )
   nPos := Max( nPos, nPos2 )
   IF nPos > 0
      RETURN SubStr( cFilePath, nPos + 1 )
   ENDIF
RETURN cFilePath

FUNCTION GetFilePath( cFilePath )
   LOCAL nPos := RAt( "\", cFilePath )
   LOCAL nPos2 := RAt( "/", cFilePath )
   nPos := Max( nPos, nPos2 )
   IF nPos > 0
      RETURN Left( cFilePath, nPos )
   ENDIF
RETURN ""

//----------------------------------------------------------------------------//
// TMLE - usar clase TMLE de FiveWin (ya disponible)
//----------------------------------------------------------------------------//
// TMLE class ya está disponible en FiveWin como TMLE():New()

// TCOLUMN - usar clase TColumn de FiveWin (ya disponible)
//----------------------------------------------------------------------------//
// TColumn class ya está disponible en FiveWin como TColumn():New()

//----------------------------------------------------------------------------//
// Process/Exit Code Functions
//----------------------------------------------------------------------------//

FUNCTION RunShell( cCommand )
RETURN hb_Run( cCommand )

//----------------------------------------------------------------------------//
// Directory Functions - using Windows API
//----------------------------------------------------------------------------//

#pragma BEGINDUMP
#include <windows.h>
#include <fileapi.h>
#include <hbapi.h>
HB_FUNC( MYDIREXISTS )
{
   const char* cDir = hb_parc( 1 );
   if( cDir )
   {
      DWORD dwAttrib = GetFileAttributesA( cDir );
      hb_retl( dwAttrib != INVALID_FILE_ATTRIBUTES && ( dwAttrib & FILE_ATTRIBUTE_DIRECTORY ) );
   }
   else
   {
      hb_retl( 0 );
   }
}
#pragma ENDDUMP

// Funciones que SÍ están en las librerías:
// hb_GetArgs() - en hbrtl.lib
// hb_GetExitCode() - en hbvm.lib
// hb_Run() - en hbrtl.lib