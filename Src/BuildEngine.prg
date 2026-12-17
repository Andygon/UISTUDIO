// UIStudio IDE - BuildEngine
// Motor de compilación usando hbmk2 para proyectos Harbour/FiveWin x64

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

#ifndef CRLF
#define CRLF Chr(13)+Chr(10)
#endif

CLASS BuildEngine
   
   // Configuración
   DATA cProjectFile      // Ruta al .uip o .hbp
   DATA cProfile          // Debug, Release, Profile
   DATA cCompiler         // msvc, bcc, clang
   DATA cArch             // x64, x86
   DATA lIncremental      // Build incremental
   DATA nThreads          // Hilos (-jobs)
   DATA cHarbourRoot      // HB_ROOT
   DATA cFiveWinRoot      // FWDIR
   DATA cMSVCRoot         // MSVC root
   DATA cWorkingDir       // Directorio de trabajo
   DATA cOutputDir        // Directorio de salida
   DATA cIntermediateDir  // Directorio intermedio
   
   // Estado
   DATA lRunning          // .T. si build en progreso
   DATA lSuccess          // Resultado último build
   DATA aOutputLines      // Líneas de salida capturadas
   DATA aErrors           // Errores parseados { {file, line, type, code, msg}, ... }
   DATA nExitCode         // Código de salida del proceso
   DATA cLastCommand      // Último comando ejecutado
   
   // Callbacks
   DATA bOnOutput         // Callback por línea de salida: bOnOutput( cLine )
   DATA bOnComplete       // Callback al terminar: bOnComplete( lSuccess )
   DATA bOnError          // Callback por error parseado: bOnError( aError )
   
   // Proceso
   DATA nProcessHandle    // Handle del proceso hijo
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( cProjectFile, cProfile ) 
   
   // Build execution
   METHOD Run()
   METHOD RunRebuild()
   METHOD RunCommand( cCmd )
   METHOD GetEnvironmentSetup()
   METHOD GetBuildCommand( lRebuild )
   METHOD GetCleanCommand()
   
   // Helpers
   METHOD GetHBPFile()
   METHOD GetProfileFlags()
   METHOD GetArchFlags()
   METHOD GetOutputName()
   METHOD FindMainPRG()
   
   // Parsing
   METHOD ProcessOutputLine( cLine )
   METHOD ParseErrorLine( cLine )
   METHOD GetErrors()
   
   // Cancel
   METHOD Cancel()

ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New( cProjectFile, cProfile ) CLASS BuildEngine
   ::cProjectFile := cProjectFile
   ::cProfile := cProfile
   ::cCompiler := "msvc"
   ::cArch := "x64"
   ::lIncremental := .T.
   ::nThreads := 4
   ::aOutputLines := {}
   ::aErrors := {}
   ::lRunning := .F.
   ::lSuccess := .F.
   ::nExitCode := 0
   
   // Obtener paths de AppState
   IF ValType( GetAppState() ) == "O"
      ::cHarbourRoot := GetAppState():GetHBRoot()
      ::cFiveWinRoot := GetAppState():GetFWRoot()
      ::cMSVCRoot := GetAppState():GetMSVCRoot()
   ENDIF
   
   ::cWorkingDir := GetFilePath( cProjectFile )
   ::cOutputDir := ::cWorkingDir + "bin\"
   ::cIntermediateDir := ::cWorkingDir + "obj\"
   
RETURN Self

//----------------------------------------------------------------------------//
// Ejecutar build (síncrono)
//----------------------------------------------------------------------------//

METHOD Run() CLASS BuildEngine
   ::lRunning := .T.
   ::aOutputLines := {}
   ::aErrors := {}
   ::lSuccess := .F.
   
   ::cLastCommand := ::GetBuildCommand( .F. )
   HBIDE_LOG( "Build command: " + ::cLastCommand )
   
   // Ejecutar via hb_Run (síncrono)
   ::RunCommand( ::cLastCommand )
   
   ::lRunning := .F.
   
   IF ValType( ::bOnComplete ) == "B"
      Eval( ::bOnComplete, ::lSuccess )
   ENDIF
   
RETURN ::lSuccess

//----------------------------------------------------------------------------//
// Ejecutar rebuild (clean + build)
//----------------------------------------------------------------------------//

METHOD RunRebuild() CLASS BuildEngine
   ::lRunning := .T.
   ::aOutputLines := {}
   ::aErrors := {}
   ::lSuccess := .F.
   
   // Clean first
   ::cLastCommand := ::GetCleanCommand()
   HBIDE_LOG( "Clean command: " + ::cLastCommand )
   ::RunCommand( ::cLastCommand )
   
   // Then build
   ::cLastCommand := ::GetBuildCommand( .T. )
   HBIDE_LOG( "Rebuild command: " + ::cLastCommand )
   ::RunCommand( ::cLastCommand )
   
   ::lRunning := .F.
   
   IF ValType( ::bOnComplete ) == "B"
      Eval( ::bOnComplete, ::lSuccess )
   ENDIF
   
RETURN ::lSuccess

//----------------------------------------------------------------------------//
// Ejecutar comando y capturar salida
//----------------------------------------------------------------------------//

METHOD RunCommand( cCmd ) CLASS BuildEngine
   LOCAL cOutput := ""
   LOCAL nExit
   LOCAL cLine
   LOCAL cCmdWithEnv := ::GetEnvironmentSetup() + " " + cCmd
   LOCAL cTempFile := ::GetTempFileName( "uistudio_build_" )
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
      aLines := StrSplitLines( cOutput )
      FOR i := 1 TO Len( aLines )
         cLine := aLines[ i ]
         ::ProcessOutputLine( cLine )
      NEXT
   ENDIF
   
   ::lSuccess := ( nExit == 0 )
   
   HBIDE_LOG( "Exit code: " + Str( nExit ) + ", Success: " + If(::lSuccess,"YES","NO") )
   
RETURN ::lSuccess

//----------------------------------------------------------------------------//
// Configurar entorno (vcvarsall, paths, etc.)
//----------------------------------------------------------------------------//

METHOD GetEnvironmentSetup() CLASS BuildEngine
   LOCAL cSetup := ""
   LOCAL cVCVars
   
   // vcvarsall para MSVC x64
   IF ::cCompiler == "msvc" .and. !Empty( ::cMSVCRoot )
      cVCVars := ::cMSVCRoot + "\..\..\VC\Auxiliary\Build\vcvarsall.bat"
      IF File( cVCVars )
         cSetup += 'call "' + cVCVars + '" amd64 && '
      ELSE
         // Fallback: buscar en ubicaciones estándar
         cSetup += 'call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64 && '
      ENDIF
   ENDIF
   
   // Set environment variables
   IF !Empty( ::cHarbourRoot )
      cSetup += 'set HB_ROOT=' + ::cHarbourRoot + ' && '
      cSetup += 'set PATH=' + ::cHarbourRoot + '\bin\win\msvc64;%PATH% && '
   ENDIF
   
   IF !Empty( ::cFiveWinRoot )
      cSetup += 'set FWDIR=' + ::cFiveWinRoot + ' && '
      cSetup += 'set PATH=' + ::cFiveWinRoot + '\dll;%PATH% && '
   ENDIF
   
   // Directorio de trabajo
   cSetup += 'cd /d "' + ::cWorkingDir + '" && '
   
RETURN cSetup

//----------------------------------------------------------------------------//
// Generar comando de build
//----------------------------------------------------------------------------//

METHOD GetBuildCommand( lRebuild ) CLASS BuildEngine
   LOCAL cCmd := ""
   LOCAL cHBPFile := ::GetHBPFile()
   LOCAL cProfileFlag := ::GetProfileFlags()
   LOCAL cArchFlag := ::GetArchFlags()
   LOCAL cIncFlag := If( ::lIncremental, "-inc", "" )
   LOCAL cJobsFlag := "-jobs=" + Str( ::nThreads )
   LOCAL cHBMK2, cMain
   
   // hbmk2 path
   cHBMK2 := ::cHarbourRoot + "\bin\win\msvc64\hbmk2.exe"
   IF !File( cHBMK2 )
      cHBMK2 := "hbmk2"  // Confiar en PATH
   ENDIF
   
   cCmd := '"' + cHBMK2 + '" '
   
   IF !Empty( cHBPFile )
      cCmd += '"' + cHBPFile + '" '
   ELSE
      // Buscar .prg principal
      cMain := ::FindMainPRG()
      IF !Empty( cMain )
         cCmd += '"' + cMain + '" '
      ENDIF
   ENDIF
   
   // Flags
   cCmd += cProfileFlag + " " + cArchFlag + " " + cIncFlag + " " + cJobsFlag + " "
   
   // Includes
   IF !Empty( ::cFiveWinRoot )
      cCmd += '-i"' + ::cFiveWinRoot + '\include" '
   ENDIF
   IF !Empty( ::cHarbourRoot )
      cCmd += '-i"' + ::cHarbourRoot + '\include" '
   ENDIF
   
   // Output
   cCmd += '-o"' + ::GetOutputName() + '" '
   
   // Verbose para parsing
   cCmd += "-v "
   
   // Rebuild flag
   IF lRebuild
      cCmd += "-rebuild "
   ENDIF
   
RETURN cCmd

METHOD GetCleanCommand() CLASS BuildEngine
   LOCAL cCmd := ""
   LOCAL cHBPFile := ::GetHBPFile()
   LOCAL cHBMK2 := ::cHarbourRoot + "\bin\win\msvc64\hbmk2.exe"
   
   IF !File( cHBMK2 )
      cHBMK2 := "hbmk2"
   ENDIF
   
   cCmd := '"' + cHBMK2 + '" '
   
   IF !Empty( cHBPFile )
      cCmd += '"' + cHBPFile + '" '
   ENDIF
   
   cCmd += "-clean "
   
RETURN cCmd

//----------------------------------------------------------------------------//
// Helpers para flags
//----------------------------------------------------------------------------//

METHOD GetHBPFile() CLASS BuildEngine
   LOCAL cBase := ::cProjectFile
   LOCAL cHBP, cDir, aFiles
   
   // Si es .uip, buscar .hbp correspondiente
   IF Lower( GetFileExt( cBase ) ) == ".uip"
      cHBP := GetFilePath( cBase ) + GetFileName( cBase ) + ".hbp"
      IF File( cHBP )
         RETURN cHBP
      ENDIF
   ENDIF
   
   // Si ya es .hbp
   IF Lower( GetFileExt( cBase ) ) == ".hbp"
      RETURN cBase
   ENDIF
   
   // Buscar .hbp en el directorio
   cDir := GetFilePath( cBase )
   aFiles := Directory( cDir + "*.hbp" )
   IF Len( aFiles ) > 0
      RETURN cDir + aFiles[1][1]
   ENDIF
   
RETURN ""

METHOD GetProfileFlags() CLASS BuildEngine
   DO CASE
      CASE Upper( ::cProfile ) == "DEBUG"
         RETURN "-debug -optim-"
      CASE Upper( ::cProfile ) == "RELEASE"
         RETURN "-optim"
      CASE Upper( ::cProfile ) == "PROFILE"
         RETURN "-debug -optim -pg"
      OTHERWISE
         RETURN "-debug -optim-"
   ENDCASE
RETURN "-debug -optim-"

METHOD GetArchFlags() CLASS BuildEngine
   DO CASE
      CASE Upper( ::cArch ) == "X64"
         RETURN "-arch=x64 -comp=msvc -cpu=x86_64"
      CASE Upper( ::cArch ) == "X86"
         RETURN "-arch=x86 -comp=msvc -cpu=x86"
      OTHERWISE
         RETURN "-arch=x64 -comp=msvc -cpu=x86_64"
   ENDCASE
RETURN "-arch=x64 -comp=msvc -cpu=x86_64"

METHOD GetOutputName() CLASS BuildEngine
   LOCAL cName := GetFileName( ::cProjectFile )
   cName := GetFileName( cName )  // Sin extensión
RETURN cName

METHOD FindMainPRG() CLASS BuildEngine
   LOCAL aFiles := Directory( ::cWorkingDir + "*.prg" )
   LOCAL i, cFile, cContent
   
   FOR i := 1 TO Len( aFiles )
      cFile := ::cWorkingDir + aFiles[i][1]
      cContent := Upper( MemoRead( cFile ) )
      IF "FUNCTION MAIN" $ cContent .or. "PROCEDURE MAIN" $ cContent
         RETURN cFile
      ENDIF
   NEXT
   
   // Fallback: primer .prg
   IF Len( aFiles ) > 0
      RETURN ::cWorkingDir + aFiles[1][1]
   ENDIF
   
RETURN ""

//----------------------------------------------------------------------------//
// Parsing de salida
//----------------------------------------------------------------------------//

METHOD ProcessOutputLine( cLine ) CLASS BuildEngine
   LOCAL aError
   
   ::aOutputLines[ Len( ::aOutputLines ) + 1 ] := cLine
   
   // Callback línea a línea
   IF ValType( ::bOnOutput ) == "B"
      Eval( ::bOnOutput, cLine )
   ENDIF
   
   // Intentar parsear error
   aError := ::ParseErrorLine( cLine )
   IF !Empty( aError )
      ::aErrors[ Len( ::aErrors ) + 1 ] := aError
      IF ValType( ::bOnError ) == "B"
         Eval( ::bOnError, aError )
      ENDIF
   ENDIF
   
RETURN NIL

METHOD ParseErrorLine( cLine ) CLASS BuildEngine
   LOCAL aMatch
   LOCAL aError := {}
   
   // Patrones de error (ver Md\Build_Process.md)
   // Harbour: file.prg(15) Error E0030  Syntax error
   aMatch := hb_RegexMatch( '^(?<file>[^(]+)\((?<line>\d+)\)\s+(?<type>Error\.or\.Warning)\s+(?<code>\w+)\s+(?<msg>.+)$', cLine )
   IF !Empty( aMatch )
      aError := { aMatch["file"], aMatch["line"], aMatch["type"], aMatch["code"], aMatch["msg"] }
      RETURN aError
   ENDIF
   
   // MSVC: file.c(45): error C2065: 'var': undeclared
   aMatch := hb_RegexMatch( '^(?<file>[^(]+)\((?<line>\d+)\):\s+(?<type>error\.or\.warning)\s+(?<code>\w+):\s+(?<msg>.+)$', cLine )
   IF !Empty( aMatch )
      aError := { aMatch["file"], aMatch["line"], Upper( aMatch["type"] ), aMatch["code"], aMatch["msg"] }
      RETURN aError
   ENDIF
   
   // Linker: file.obj : error LNK2019: unresolved external symbol
   aMatch := hb_RegexMatch( '^(?<file>[^:]+)\s*:\s+(?<type>error\.or\.warning)\s+(?<code>LNK\d+):\s+(?<msg>.+)$', cLine )
   IF !Empty( aMatch )
      aError := { aMatch["file"], "0", Upper( aMatch["type"] ), aMatch["code"], aMatch["msg"] }
      RETURN aError
   ENDIF
   
   // hbmk2: error: ...
   aMatch := hb_RegexMatch( '^hbmk2: (?<type>Error\.or\.Warning):\s+(?<msg>.+)$', cLine )
   IF !Empty( aMatch )
      aError := { ::cProjectFile, "0", aMatch["type"], "HBMK2", aMatch["msg"] }
      RETURN aError
   ENDIF
   
RETURN NIL

METHOD GetErrors() CLASS BuildEngine
RETURN ::aErrors

//----------------------------------------------------------------------------//
// Cancelar build
//----------------------------------------------------------------------------//

METHOD Cancel() CLASS BuildEngine
   IF ::lRunning .and. ::nProcessHandle != 0
      // Terminar proceso (requiere API Windows)
      HBIDE_LOG( "Build cancelled by user" )
      ::lRunning := .F.
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Funciones auxiliares (fuera de la clase)
//----------------------------------------------------------------------------//

// Generar nombre de archivo temporal único
FUNCTION GetTempFileName( cPrefix )
   LOCAL cTempPath := GetMyTempPath()
   LOCAL cFileName := ""
   LOCAL nCounter := 0
   
   DO WHILE .T.
      nCounter++
      cFileName := cTempPath + cPrefix + StrZero( nCounter, 6 ) + ".tmp"
      IF !File( cFileName )
         EXIT
      ENDIF
   ENDDO
   
RETURN cFileName

// Obtener ruta temporal del sistema (compatibilidad con Harbour 3.2)
FUNCTION GetMyTempPath()
   LOCAL cPath := ""
   
   // Intentar variable de entorno TEMP
   cPath := GetEnv( "TEMP" )
   IF !Empty( cPath ) .and. MyDirExists( cPath ) .and. Right( cPath, 1 ) != "\"
      cPath += "\"
      RETURN cPath
   ENDIF
   
   // Intentar variable de entorno TMP
   cPath := GetEnv( "TMP" )
   IF !Empty( cPath ) .and. MyDirExists( cPath ) .and. Right( cPath, 1 ) != "\"
      cPath += "\"
      RETURN cPath
   ENDIF
   
   // Fallback: directorio actual
   RETURN CurDir() + "\"

// Función auxiliar: dividir string por CRLF
FUNCTION StrSplitLines( cStr )
   LOCAL aLines := {}
   LOCAL nPos := 1
   LOCAL nLen := Len( cStr )
   LOCAL cLine := ""
   LOCAL nEnd := 0
   
   IF Empty( cStr )
      RETURN aLines
   ENDIF
   
   WHILE nPos <= nLen
      nEnd := At( CRLF, SubStr( cStr, nPos ) )
      IF nEnd == 0
         cLine := SubStr( cStr, nPos )
         nPos := nLen + 1
      ELSE
         cLine := SubStr( cStr, nPos, nEnd - 1 )
         nPos := nPos + nEnd + 1
      ENDIF
      AAdd( aLines, cLine )
   ENDDO
   
RETURN aLines

