// UIStudio IDE - Project Model
// Modelo de proyecto (.uip) compatible con .hbp

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

CLASS Project
   
   // Identidad
   DATA cName           // Nombre del proyecto
   DATA cType           // Tipo: GUI, CONSOLE, LIB, DLL
   DATA cTarget         // Nombre del ejecutable/biblioteca
   DATA cMainFile       // Archivo principal (entry point)
   DATA cHarbourFlavor  // harbour | xharbour | xharbour.com
   
   // Rutas
   DATA cProjectDir     // Directorio del proyecto (.uip)
   DATA cHarbourRoot    // Harbour root
   DATA cFiveWinRoot    // FiveWin root
   DATA cMSVCRoot       // MSVC root
   DATA cOutputDir      // Directorio de salida
   DATA cIntermediateDir // Directorio intermedio
   
   // Build
   DATA cCompiler       // msvc | bcc | clang
   DATA cArchitecture   // x64 | x86
   DATA cProfile        // Debug | Release | Profile
   DATA lIncremental    // Build incremental
   DATA nThreads        // Jobs paralelos
   
   // Includes
   DATA aIncludePaths   // Paths adicionales
   
   // Librer�as
   DATA aLibraries      // Librer�as adicionales
   
   // Defines
   DATA aDefines        // Defines del preprocesador
   
   // Archivos
   DATA aFiles          // Archivos del proyecto (relativos)
   
   // Estado
   DATA lModified       // Proyecto modificado
   DATA cFileName       // Ruta completa al .uip
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( cProjectDir, cName )
   
   // Proyecto
   METHOD GetName()
   METHOD GetType()
   METHOD GetTarget()
   METHOD GetMainFile()
   METHOD GetHarbourFlavor()
   METHOD GetHarbourRoot()
   METHOD GetFiveWinRoot()
   METHOD GetMSVCRoot()
   METHOD GetOutputDir()
   METHOD GetIntermediateDir()
   METHOD GetCompiler()
   METHOD GetArchitecture()
   METHOD GetProfile()
   METHOD GetIncremental()
   METHOD GetThreads()
   
   // Archivos
   METHOD GetFiles()
   METHOD AddFile( cFile )
   METHOD RemoveFile( cFile )
   METHOD HasFile( cFile )
   METHOD GetFileCount()
   
   // Paths
   METHOD GetProjectDir()
   METHOD GetIncludePaths()
   METHOD GetLibraries()
   METHOD GetDefines()
   
   // Includes/Libs/Defines
   METHOD AddIncludePath( cPath )
   METHOD RemoveIncludePath( cPath )
   METHOD AddLibrary( cLib )
   METHOD RemoveLibrary( cLib )
   METHOD AddDefine( cDefine )
   METHOD RemoveDefine( cDefine )
   
   // Modificaci�n
   METHOD SetModified( lModified )
   METHOD IsModified()
   METHOD SetName( cName )
   METHOD SetType( cType )
   METHOD SetTarget( cTarget )
   METHOD SetMainFile( cFile )
   METHOD SetHarbourFlavor( cFlavor )
   METHOD SetHarbourRoot( cPath )
   METHOD SetFiveWinRoot( cPath )
   METHOD SetMSVCRoot( cPath )
   METHOD SetOutputDir( cPath )
   METHOD SetIntermediateDir( cPath )
   METHOD SetCompiler( cCompiler )
   METHOD SetArchitecture( cArch )
   METHOD SetProfile( cProfile )
   METHOD SetIncremental( lInc )
   METHOD SetThreads( nThreads )
   
   // Resoluci�n de paths
   METHOD ResolvePath( cRelativePath )
   METHOD GetAbsolutePath( cRelativePath )
   METHOD GetRelativePath( cAbsolutePath )
   
   // Persistencia
   METHOD Save()
   METHOD SaveAs( cFileName )
   
   // Build
   METHOD GetHbmk2CommandLine()
   METHOD GetHbmk2Config()
   
   // Utilidades internas
   METHOD EnsureDirs()
   METHOD MakeDir( cDir )
   METHOD DetectMSVC()
   METHOD GetCmdOutput( cCmd )
   METHOD Load( cFileName )
   METHOD LoadStatic( cFileName )
   METHOD Directory( cDir )



ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New( cProjectDir, cName ) CLASS Project
   ::cProjectDir     := cProjectDir
   ::cName           := cName
   ::cType           := "GUI"
   ::cTarget         := cName + ".exe"
   ::cMainFile       := "main.prg"
   ::cHarbourFlavor  := "harbour"
   ::cHarbourRoot    := GetEnv( "HB_ROOT" )
   ::cFiveWinRoot    := GetEnv( "FWH_ROOT" )
   ::cMSVCRoot       := ""
   ::cOutputDir      := ".in"
   ::cIntermediateDir:= ".\obj"
   ::cCompiler       := "msvc"
   ::cArchitecture   := "x64"
   ::cProfile        := "Debug"
   ::lIncremental    := .T.
   ::nThreads        := 4
   ::aIncludePaths   := { ".\include", ".\src" }
   ::aLibraries      := { "FiveH64", "FiveHC64", "hbhpdf64", "libhpdf64" }
   ::aDefines        := { "__64__", "_WIN64", "_WIN32_WINNT=0x0601" }
   ::aFiles          := {}
   ::lModified       := .F.
   ::cFileName       := cProjectDir + "\" + cName + ".uip"

   // Detectar MSVC si no est� configurado
   IF Empty( ::cMSVCRoot )
      ::cMSVCRoot := ::DetectMSVC()
   ENDIF

   // Crear directorios si no existen
   ::EnsureDirs()

RETURN Self

//----------------------------------------------------------------------------//
// Getters
//----------------------------------------------------------------------------//

METHOD GetName() CLASS Project
RETURN ::cName

METHOD GetType() CLASS Project
RETURN ::cType

METHOD GetTarget() CLASS Project
RETURN ::cTarget

METHOD GetMainFile() CLASS Project
RETURN ::cMainFile

METHOD GetHarbourFlavor() CLASS Project
RETURN ::cHarbourFlavor

METHOD GetHarbourRoot() CLASS Project
RETURN ::cHarbourRoot

METHOD GetFiveWinRoot() CLASS Project
RETURN ::cFiveWinRoot

METHOD GetMSVCRoot() CLASS Project
RETURN ::cMSVCRoot

METHOD GetOutputDir() CLASS Project
RETURN ::cOutputDir

METHOD GetIntermediateDir() CLASS Project
RETURN ::cIntermediateDir

METHOD GetCompiler() CLASS Project
RETURN ::cCompiler

METHOD GetArchitecture() CLASS Project
RETURN ::cArchitecture

METHOD GetProfile() CLASS Project
RETURN ::cProfile

METHOD GetIncremental() CLASS Project
RETURN ::lIncremental

METHOD GetThreads() CLASS Project
RETURN ::nThreads

METHOD GetIncludePaths() CLASS Project
RETURN ::aIncludePaths

METHOD GetLibraries() CLASS Project
RETURN ::aLibraries

METHOD GetDefines() CLASS Project
RETURN ::aDefines

METHOD GetFiles() CLASS Project
RETURN ::aFiles

METHOD GetFileCount() CLASS Project
RETURN Len( ::aFiles )

METHOD GetProjectDir() CLASS Project
RETURN ::cProjectDir

//----------------------------------------------------------------------------//
// Archivos
//----------------------------------------------------------------------------//

METHOD AddFile( cFile ) CLASS Project
   LOCAL cRel := ::GetRelativePath( cFile )
   
   IF !::HasFile( cRel )
      AAdd( ::aFiles, cRel )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD RemoveFile( cFile ) CLASS Project
   LOCAL cRel := ::GetRelativePath( cFile )
   LOCAL nPos := AScan( ::aFiles, { |x| Upper(x) == Upper(cRel) } )
   
   IF nPos > 0
      ADel( ::aFiles, nPos )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD HasFile( cFile ) CLASS Project
   LOCAL cRel := ::GetRelativePath( cFile )
RETURN AScan( ::aFiles, { |x| Upper(x) == Upper(cRel) } ) > 0

//----------------------------------------------------------------------------//
// Modificaci�n
//----------------------------------------------------------------------------//

METHOD SetModified( lModified ) CLASS Project
   ::lModified := lModified
RETURN Self

METHOD IsModified() CLASS Project
RETURN ::lModified

METHOD SetName( cName ) CLASS Project
   IF ::cName != cName
      ::cName := cName
      ::cTarget := cName + ".exe"
      ::cFileName := ::cProjectDir + "\" + cName + ".uip"
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetType( cType ) CLASS Project
   IF ::cType != cType
      ::cType := cType
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetTarget( cTarget ) CLASS Project
   IF ::cTarget != cTarget
      ::cTarget := cTarget
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetMainFile( cFile ) CLASS Project
   IF ::cMainFile != cFile
      ::cMainFile := cFile
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetHarbourFlavor( cFlavor ) CLASS Project
   IF ::cHarbourFlavor != cFlavor
      ::cHarbourFlavor := cFlavor
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetHarbourRoot( cPath ) CLASS Project
   IF ::cHarbourRoot != cPath
      ::cHarbourRoot := cPath
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetFiveWinRoot( cPath ) CLASS Project
   IF ::cFiveWinRoot != cPath
      ::cFiveWinRoot := cPath
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetMSVCRoot( cPath ) CLASS Project
   IF ::cMSVCRoot != cPath
      ::cMSVCRoot := cPath
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetOutputDir( cPath ) CLASS Project
   IF ::cOutputDir != cPath
      ::cOutputDir := cPath
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetIntermediateDir( cPath ) CLASS Project
   IF ::cIntermediateDir != cPath
      ::cIntermediateDir := cPath
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetCompiler( cCompiler ) CLASS Project
   IF ::cCompiler != cCompiler
      ::cCompiler := cCompiler
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetArchitecture( cArch ) CLASS Project
   IF ::cArchitecture != cArch
      ::cArchitecture := cArch
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetProfile( cProfile ) CLASS Project
   IF ::cProfile != cProfile
      ::cProfile := cProfile
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetIncremental( lInc ) CLASS Project
   IF ::lIncremental != lInc
      ::lIncremental := lInc
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD SetThreads( nThreads ) CLASS Project
   IF ::nThreads != nThreads
      ::nThreads := nThreads
      ::lModified := .T.
   ENDIF
RETURN Self

//----------------------------------------------------------------------------//
// Includes/Libs/Defines
//----------------------------------------------------------------------------//

METHOD AddIncludePath( cPath ) CLASS Project
   IF AScan( ::aIncludePaths, { |x| Upper(x) == Upper(cPath) } ) == 0
      AAdd( ::aIncludePaths, cPath )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD RemoveIncludePath( cPath ) CLASS Project
   LOCAL nPos := AScan( ::aIncludePaths, { |x| Upper(x) == Upper(cPath) } )
   IF nPos > 0
      ADel( ::aIncludePaths, nPos )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD AddLibrary( cLib ) CLASS Project
   IF AScan( ::aLibraries, { |x| Upper(x) == Upper(cLib) } ) == 0
      AAdd( ::aLibraries, cLib )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD RemoveLibrary( cLib ) CLASS Project
   LOCAL nPos := AScan( ::aLibraries, { |x| Upper(x) == Upper(cLib) } )
   IF nPos > 0
      ADel( ::aLibraries, nPos )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD AddDefine( cDefine ) CLASS Project
   IF AScan( ::aDefines, { |x| Upper(x) == Upper(cDefine) } ) == 0
      AAdd( ::aDefines, cDefine )
      ::lModified := .T.
   ENDIF
RETURN Self

METHOD RemoveDefine( cDefine ) CLASS Project
   LOCAL nPos := AScan( ::aDefines, { |x| Upper(x) == Upper(cDefine) } )
   IF nPos > 0
      ADel( ::aDefines, nPos )
      ::lModified := .T.
   ENDIF
RETURN Self

//----------------------------------------------------------------------------//
// Resoluci�n de paths
//----------------------------------------------------------------------------//

METHOD ResolvePath( cRelativePath ) CLASS Project
   LOCAL cAbs := ::GetAbsolutePath( cRelativePath )
RETURN IIf( File( cAbs ), cAbs, cRelativePath )

METHOD GetAbsolutePath( cRelativePath ) CLASS Project
   // Si ya es absoluto, devolver tal cual
   IF Left( cRelativePath, 2 ) == ":\" .or. Left( cRelativePath, 2 ) == "\"
      RETURN cRelativePath
   ENDIF
   
   // Resolver relativo al directorio del proyecto
   RETURN ::cProjectDir + "\" + cRelativePath

METHOD GetRelativePath( cAbsolutePath ) CLASS Project
   LOCAL cProjDir := ::cProjectDir
   LOCAL cRel
   
   // Normalizar paths
   cProjDir := Upper( cProjDir )
   cAbsolutePath := Upper( cAbsolutePath )
   
   // Si el path absoluto empieza con el directorio del proyecto
   IF Left( cAbsolutePath, Len( cProjDir ) ) == cProjDir
      cRel := SubStr( cAbsolutePath, Len( cProjDir ) + 2 )
      RETURN cRel
   ENDIF
   
   // Si no est� bajo el directorio del proyecto, devolver path absoluto
   RETURN cAbsolutePath

//----------------------------------------------------------------------------//
// Utilidades internas
//----------------------------------------------------------------------------//

METHOD EnsureDirs() CLASS Project
   LOCAL cDir
   
   FOR EACH cDir IN { ::cOutputDir, ::cIntermediateDir }
      IF !Empty( cDir ) .and. !hb_DirExists( cDir )
         ::MakeDir( cDir )
      ENDIF
   NEXT
RETURN Self

METHOD MakeDir( cDir ) CLASS Project
   LOCAL cPath := ""
   LOCAL cPart := ""
   LOCAL i := 1
   LOCAL nLen := Len( cDir )
   
   // Simple path splitter - replace StrSplit
   FOR i := 1 TO nLen
      IF SubStr( cDir, i, 1 ) == "\"
         cPath += cPart + "\"
         cPart := ""
         IF !hb_DirExists( cPath )
            IF !MakeDir( cPath )
               RETURN .F.
            ENDIF
         ENDIF
      ELSE
         cPart += SubStr( cDir, i, 1 )
      ENDIF
   NEXT
   
   // Handle last part if no trailing backslash
   IF !Empty( cPart )
      cPath += cPart + "\"
      IF !hb_DirExists( cPath )
         IF !MakeDir( cPath )
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF
RETURN .T.

METHOD DetectMSVC() CLASS Project
   LOCAL cVSWhere := GetEnv( "ProgramFiles(x86)" ) + "\Microsoft Visual Studio\Installer\vswhere.exe"
   LOCAL cOutput
   LOCAL cQuotedVSWhere
   
   cQuotedVSWhere := '"' + cVSWhere + '"'
   
   IF File( cVSWhere )
      cOutput := ::GetCmdOutput( cQuotedVSWhere + " -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath" )
      IF !Empty( cOutput )
         RETURN AllTrim( cOutput ) + "\VC\Tools\MSVC"
      ENDIF
   ENDIF
RETURN ""

METHOD GetCmdOutput( cCmd ) CLASS Project
   LOCAL cTempFile := "tmp_msvc_detect.tmp"
   LOCAL cOutput
   
   hb_Run( cCmd + " > " + cTempFile + " 2>&1" )
   cOutput := MemoRead( cTempFile )
   FErase( cTempFile )
RETURN cOutput

//----------------------------------------------------------------------------//
// Persistencia
//----------------------------------------------------------------------------//

METHOD Save() CLASS Project
RETURN ::SaveAs( ::cFileName )

METHOD SaveAs( cFileName ) CLASS Project
   LOCAL oIni := TIni():New( cFileName )
   LOCAL i
   
   IF Empty( oIni )
      RETURN .F.
   ENDIF
   
   // [Project]
   oIni:Set( "Project", "Name", ::cName )
   oIni:Set( "Project", "Type", ::cType )
   oIni:Set( "Project", "Target", ::cTarget )
   oIni:Set( "Project", "MainFile", ::cMainFile )
   oIni:Set( "Project", "HarbourFlavor", ::cHarbourFlavor )
   
   // [Paths]
   oIni:Set( "Paths", "HarbourRoot", ::cHarbourRoot )
   oIni:Set( "Paths", "FiveWinRoot", ::cFiveWinRoot )
   oIni:Set( "Paths", "MSVCRoot", ::cMSVCRoot )
   oIni:Set( "Paths", "OutputDir", ::cOutputDir )
   oIni:Set( "Paths", "IntermediateDir", ::cIntermediateDir )
   
   // [Build]
   oIni:Set( "Build", "Compiler", ::cCompiler )
   oIni:Set( "Build", "Architecture", ::cArchitecture )
   oIni:Set( "Build", "Profile", ::cProfile )
   oIni:Set( "Build", "Incremental", Iif( ::lIncremental, "1", "0" ) )
   oIni:Set( "Build", "Threads", Str( ::nThreads ) )
   
   // [Includes]
   FOR i := 1 TO Len( ::aIncludePaths )
      oIni:Set( "Includes", "Path" + StrZero( i, 3 ), ::aIncludePaths[ i ] )
   NEXT
   
   // [Libraries]
   FOR i := 1 TO Len( ::aLibraries )
      oIni:Set( "Libraries", "Lib" + StrZero( i, 3 ), ::aLibraries[ i ] )
   NEXT
   
   // [Defines]
   FOR i := 1 TO Len( ::aDefines )
      oIni:Set( "Defines", "Define" + StrZero( i, 3 ), ::aDefines[ i ] )
   NEXT
   
   // [Files]
   FOR i := 1 TO Len( ::aFiles )
      oIni:Set( "Files", "File" + StrZero( i, 3 ), ::aFiles[ i ] )
   NEXT
   
   ::cFileName := cFileName
   ::lModified := .F.
RETURN .T.

METHOD Load( cFileName ) CLASS Project
   LOCAL oIni := TIni():New( cFileName )
   LOCAL i, cVal
   
   IF Empty( oIni ) .or. !File( cFileName )
      RETURN .F.
   ENDIF
   
   // [Project]
   ::cName           := oIni:Get( "Project", "Name", ::cName )
   ::cType           := oIni:Get( "Project", "Type", ::cType )
   ::cTarget         := oIni:Get( "Project", "Target", ::cTarget )
   ::cMainFile       := oIni:Get( "Project", "MainFile", ::cMainFile )
   ::cHarbourFlavor  := oIni:Get( "Project", "HarbourFlavor", ::cHarbourFlavor )
   
   // [Paths]
   ::cHarbourRoot    := oIni:Get( "Paths", "HarbourRoot", ::cHarbourRoot )
   ::cFiveWinRoot    := oIni:Get( "Paths", "FiveWinRoot", ::cFiveWinRoot )
   ::cMSVCRoot       := oIni:Get( "Paths", "MSVCRoot", ::cMSVCRoot )
   ::cOutputDir      := oIni:Get( "Paths", "OutputDir", ::cOutputDir )
   ::cIntermediateDir:= oIni:Get( "Paths", "IntermediateDir", ::cIntermediateDir )
   
   // [Build]
   ::cCompiler       := oIni:Get( "Build", "Compiler", ::cCompiler )
   ::cArchitecture   := oIni:Get( "Build", "Architecture", ::cArchitecture )
   ::cProfile        := oIni:Get( "Build", "Profile", ::cProfile )
   ::lIncremental    := Val( oIni:Get( "Build", "Incremental", Iif( ::lIncremental, "1", "0" ) ) ) == 1
   ::nThreads        := Val( oIni:Get( "Build", "Threads", Str( ::nThreads ) ) )
   
   // [Includes] - leer hasta encontrar vac�o
   ::aIncludePaths := {}
   i := 1
   DO WHILE .T.
      cVal := oIni:Get( "Includes", "Path" + StrZero( i, 3 ), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( ::aIncludePaths, cVal )
      i++
   ENDDO
   
   // [Libraries]
   ::aLibraries := {}
   i := 1
   DO WHILE .T.
      cVal := oIni:Get( "Libraries", "Lib" + StrZero( i, 3 ), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( ::aLibraries, cVal )
      i++
   ENDDO
   
   // [Defines]
   ::aDefines := {}
   i := 1
   DO WHILE .T.
      cVal := oIni:Get( "Defines", "Define" + StrZero( i, 3 ), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( ::aDefines, cVal )
      i++
   ENDDO
   
   // [Files]
   ::aFiles := {}
   i := 1
   DO WHILE .T.
      cVal := oIni:Get( "Files", "File" + StrZero( i, 3 ), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( ::aFiles, cVal )
      i++
   ENDDO
   
   ::cFileName := cFileName
   ::lModified := .F.
RETURN .T.

METHOD LoadStatic( cFileName ) CLASS Project
   LOCAL oProject := Project():New( GetFilePath( cFileName ), GetFileName( cFileName ) )
   IF oProject:Load( cFileName )
      RETURN oProject
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Build
//----------------------------------------------------------------------------//

METHOD GetHbmk2CommandLine() CLASS Project
   LOCAL cCmd := "hbmk2 "
   LOCAL i
   
   // Archivo principal
   cCmd += ::cMainFile + " "
   
   // Output
   cCmd += "-o" + ::cOutputDir + "\" + ::cTarget + " "
   
   // Include paths
   FOR i := 1 TO Len( ::aIncludePaths )
      cCmd += "-i" + ::aIncludePaths[ i ] + " "
   NEXT
   
   // Libraries
   FOR i := 1 TO Len( ::aLibraries )
      cCmd += "-l" + ::aLibraries[ i ] + " "
   NEXT
   
   // Defines
   FOR i := 1 TO Len( ::aDefines )
      cCmd += "-d" + ::aDefines[ i ] + " "
   NEXT
   
   // Compiler
   cCmd += "-comp=" + ::cCompiler + " "
   
   // Architecture
   cCmd += "-cpu=" + ::cArchitecture + " "
   
   // Profile
   IF ::cProfile == "Debug"
      cCmd += "-b "
   ENDIF
   
   // Type
   IF ::cType == "CONSOLE"
      cCmd += "-console "
   ELSE
      cCmd += "-gui "
   ENDIF
   
   // Incremental
   IF ::lIncremental
      cCmd += "-inc "
   ENDIF
   
   // Threads
   cCmd += "-jobs=" + Str( ::nThreads ) + " "
   
   // Unicode
   cCmd += "-winuni "
   
   // Multi-thread
   cCmd += "-mt "
   
RETURN AllTrim( cCmd )

METHOD GetHbmk2Config() CLASS Project
   LOCAL cConfig := ""
   LOCAL i
   
   cConfig += "[Project]" + CRLF
   cConfig += "Name=" + ::cName + CRLF
   cConfig += "Type=" + ::cType + CRLF
   cConfig += "Target=" + ::cTarget + CRLF
   cConfig += "MainFile=" + ::cMainFile + CRLF
   cConfig += "HarbourFlavor=" + ::cHarbourFlavor + CRLF
   cConfig += CRLF
   
   cConfig += "[Paths]" + CRLF
   cConfig += "HarbourRoot=" + ::cHarbourRoot + CRLF
   cConfig += "FiveWinRoot=" + ::cFiveWinRoot + CRLF
   cConfig += "MSVCRoot=" + ::cMSVCRoot + CRLF
   cConfig += "OutputDir=" + ::cOutputDir + CRLF
   cConfig += "IntermediateDir=" + ::cIntermediateDir + CRLF
   cConfig += CRLF
   
   cConfig += "[Build]" + CRLF
   cConfig += "Compiler=" + ::cCompiler + CRLF
   cConfig += "Architecture=" + ::cArchitecture + CRLF
   cConfig += "Profile=" + ::cProfile + CRLF
   cConfig += "Incremental=" + Iif( ::lIncremental, "1", "0" ) + CRLF
   cConfig += "Threads=" + Str( ::nThreads ) + CRLF
   cConfig += CRLF
   
   cConfig += "[Includes]" + CRLF
   FOR i := 1 TO Len( ::aIncludePaths )
      cConfig += "Path" + StrZero( i, 3 ) + "=" + ::aIncludePaths[ i ] + CRLF
   NEXT
   cConfig += CRLF
   
   cConfig += "[Libraries]" + CRLF
   FOR i := 1 TO Len( ::aLibraries )
      cConfig += "Lib" + StrZero( i, 3 ) + "=" + ::aLibraries[ i ] + CRLF
   NEXT
   cConfig += CRLF
   
   cConfig += "[Defines]" + CRLF
   FOR i := 1 TO Len( ::aDefines )
      cConfig += "Define" + StrZero( i, 3 ) + "=" + ::aDefines[ i ] + CRLF
   NEXT
   cConfig += CRLF
   
   cConfig += "[Files]" + CRLF
   FOR i := 1 TO Len( ::aFiles )
      cConfig += "File" + StrZero( i, 3 ) + "=" + ::aFiles[ i ] + CRLF
   NEXT
   
RETURN cConfig

//----------------------------------------------------------------------------//
// Directory (para compatibilidad)
//----------------------------------------------------------------------------//

METHOD Directory( cDir ) CLASS Project
RETURN hb_DirExists( cDir )

