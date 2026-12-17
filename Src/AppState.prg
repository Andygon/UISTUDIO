// UIStudio IDE - AppState
// Estado global de la aplicación (singleton)

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"
#include "HarbourCompat.ch"

CLASS CUIAppState

   // Rutas de instalación (auto-detectadas o configuradas)
   DATA cHBRoot           // Harbour root
   DATA cFWRoot           // FiveWin root
   DATA cMSVCRoot         // MSVC root (auto-detectado)
   DATA cScintillaDLL     // Ruta a SciLexer64.dll
   
   // Configuración del editor
   DATA lDarkMode         // Modo oscuro
   DATA cEditorFont       // Fuente del editor
   DATA nEditorFontSize   // Tamaño de fuente
   DATA lLineNumbers      // Números de línea
   DATA lFolding          // Code folding
   DATA lAutoComplete     // Auto-completado
   DATA lCallTips         // Call tips
   DATA nTabSize          // Tamaño de tab
   DATA lUseTabs          // Usar tabs vs espacios
   
   // Configuración de build
   DATA cDefaultCompiler  // Compilador por defecto
   DATA cDefaultArch      // Arquitectura por defecto
   DATA cDefaultProfile   // Perfil por defecto
   DATA lIncrementalBuild // Build incremental
   DATA nBuildThreads     // Hilos de compilación (-jobs)
   
   // MRU (Most Recently Used)
   DATA aMRUFiles         // Archivos recientes
   DATA aMRUProjects      // Proyectos recientes
   
   // Layout de ventanas
   DATA nMainWidth        // Ancho ventana principal
   DATA nMainHeight       // Alto ventana principal
   DATA nMainX            // Posición X ventana principal
   DATA nMainY            // Posición Y ventana principal
   DATA lMainMaximized    // Ventana maximizada
   DATA nTreeWidth        // Ancho del árbol de proyectos
   DATA nOutputHeight     // Alto del panel de salida
   DATA aWindowLayout     // Layout de ventanas MDI
   
   // Estado actual
   DATA oProject          // Proyecto actual (objeto Project)
   DATA cCurrentProject   // Ruta al proyecto actual (.uip)
   DATA cCurrentDir       // Directorio de trabajo actual
   
   // Archivo INI
   DATA cIniFile          // Ruta completa al archivo INI
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New() 
   
   // Auto-detección de rutas
   METHOD AutoDetectPaths()
   METHOD DetectMSVC()
   
   // Getters
   METHOD GetHBRoot()
   METHOD GetFWRoot()
   METHOD GetMSVCRoot()
   METHOD GetScintillaDLL()
   METHOD SetScintillaDLL( cPath )
   
   // MRU
   METHOD AddMRUFile( cFile )
   METHOD AddMRUProject( cProject )
   METHOD GetMRUFiles()
   METHOD GetMRUProjects()
   METHOD GetCurrentProjectPath()
   
   // Directorio de trabajo
   METHOD SetCurrentDir( cDir )
   METHOD GetCurrentDir()
   
   // Layout getters/setters
   METHOD GetTreeWidth()
   METHOD SetTreeWidth( nWidth )
   METHOD GetOutputHeight()
   METHOD SetOutputHeight( nHeight )
   METHOD IsDarkMode()
   METHOD SetDarkMode( lDark )
   METHOD GetDefaultProfile()
   METHOD GetDefaultCompiler()
   METHOD GetDefaultArch()
   
   // Configuración INI
   METHOD LoadConfig()
   METHOD SaveConfig()
   METHOD SaveLayout( oMainWindow )
   METHOD RestoreLayout( oMainWindow )
   
   // Destructor
   METHOD Destroy()

ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New() CLASS CUIAppState
   LOCAL cIniDir
   
   // Valores por defecto
   ::cHBRoot          := GetEnv( "HB_ROOT" )
   ::cFWRoot          := GetEnv( "FWDIR" )
   ::cMSVCRoot        := GetEnv( "VCINSTALLDIR" )
   ::cScintillaDLL    := ""
   
   ::lDarkMode        := HBIDE_EDITOR_DARKMODE
   ::cEditorFont      := HBIDE_EDITOR_FONT
   ::nEditorFontSize  := HBIDE_EDITOR_FONTSIZE
   ::lLineNumbers     := HBIDE_EDITOR_LINE_NUMBERS
   ::lFolding         := HBIDE_EDITOR_FOLDING
   ::lAutoComplete    := HBIDE_EDITOR_AUTOCOMPLETE
   ::lCallTips        := HBIDE_EDITOR_CALLTIPS
   ::nTabSize         := HBIDE_EDITOR_TAB_SIZE
   ::lUseTabs         := HBIDE_EDITOR_USE_TABS
   
   ::cDefaultCompiler := HBIDE_COMP_MSVC
   ::cDefaultArch     := HBIDE_ARCH_X64
   ::cDefaultProfile  := HBIDE_PROFILE_DEBUG
   ::lIncrementalBuild:= .T.
   ::nBuildThreads    := 4
   
   // Default Scintilla DLL path (known location)
   ::cScintillaDLL    := "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\Src\\dll\\SciLexer64.dll"
   
   ::aMRUFiles        := {}
   ::aMRUProjects     := {}
   
   ::nMainWidth       := HBIDE_DEFAULT_WIDTH
   ::nMainHeight      := HBIDE_DEFAULT_HEIGHT
   ::nMainX           := -1
   ::nMainY           := -1
   ::lMainMaximized   := .F.
   ::nTreeWidth       := HBIDE_TREE_WIDTH
   ::nOutputHeight    := HBIDE_OUTPUT_HEIGHT
   ::aWindowLayout    := {}
   
   ::cCurrentProject  := ""
   ::cCurrentDir      := CurDir()
   
   // Archivo INI en %APPDATA%
   cAppData := GetEnv( "APPDATA" )
   IF Empty( cAppData )
      cAppData := CurDir()
   ENDIF
   ::cIniFile         := cAppData + "\UIStudio\uistudio.ini"
   cIniDir := Left( ::cIniFile, RAt( "\", ::cIniFile ) - 1 )
   IF !Empty( cIniDir )
      IF !MyDirExists( cIniDir )
         MakeDir( cIniDir )
      ENDIF
   ENDIF
   
   // Auto-detectar rutas si no están en env vars
   ::AutoDetectPaths()
   
RETURN Self

//----------------------------------------------------------------------------//
// Auto-detección de rutas de instalación
//----------------------------------------------------------------------------//

METHOD AutoDetectPaths() CLASS CUIAppState
   LOCAL cPaths := {}
   LOCAL cPathItem
   
   // Harbour: buscar en ubicaciones típicas
   IF Empty( ::cHBRoot )
      cPaths := { ;
         "C:\PRG\HB\HB_64_MSVC22", ;
         "C:\Harbour", ;
         "C:\hb32", ;
         GetEnv( "ProgramFiles" ) + "\Harbour", ;
         GetEnv( "ProgramFiles(x86)" ) + "\Harbour" }
      
      FOR EACH cPathItem IN cPaths
         IF File( cPathItem + "\bin\win\msvc64\harbour.exe" )
            ::cHBRoot := cPathItem
            EXIT
         ENDIF
      NEXT
   ENDIF
   
   // FiveWin: buscar en ubicaciones típicas
   IF Empty( ::cFWRoot )
      cPaths := { ;
         "C:\PRG\FWH\fwh2605\fwh64", ;
         "C:\FWH", ;
         "C:\FiveWin", ;
         GetEnv( "ProgramFiles" ) + "\FiveWin", ;
         GetEnv( "ProgramFiles(x86)" ) + "\FiveWin" }
      
      FOR EACH cPathItem IN cPaths
         IF File( cPathItem + "\include\fivewin.ch" ) .and. File( cPathItem + "\lib\FiveH64.lib" )
            ::cFWRoot := cPathItem
            EXIT
         ENDIF
      NEXT
   ENDIF
   
   // MSVC: usar vswhere o PATH
   IF Empty( ::cMSVCRoot )
      ::cMSVCRoot := ::DetectMSVC()
   ENDIF

   // Scintilla: buscar en ubicaciones típicas
   IF Empty( ::cScintillaDLL )
      cPaths := { ;
         "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\Src\\dll", ;
         "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\Src\\..\\dll", ;
         "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\Src\\..\\resources\\x64", ;
         CurDir() + "\\dll", ;
         CurDir() + "\\..\\resources\\x64", ;
         CurDir() + "\\..\\dll", ;
         "C:\\PRG\\FWH\\fwh2605\\fwh64\\dll", ;
         GetEnv( "ProgramFiles" ) + "\\UIStudio\\dll", ;
         GetEnv( "ProgramFiles(x86)" ) + "\\UIStudio\\dll" }
      
      FOR EACH cPathItem IN cPaths
         IF File( cPathItem + "\SciLexer64.dll" )
            ::cScintillaDLL := cPathItem + "\SciLexer64.dll"
            EXIT
         ENDIF
      NEXT
   ENDIF

RETURN NIL

//----------------------------------------------------------------------------//
// Detectar MSVC instalado
//----------------------------------------------------------------------------//

METHOD DetectMSVC() CLASS CUIAppState
   LOCAL cVSWhere := GetEnv( "ProgramFiles(x86)" ) + "\Microsoft Visual Studio\Installer\vswhere.exe"
   LOCAL cOutput
   LOCAL nCounter
   LOCAL cQuotedVSWhere
   
   // Comillas para rutas con espacios
   cQuotedVSWhere := '"' + cVSWhere + '"'
   
   // Intentar con vswhere
   IF File( cVSWhere )
      cOutput := GetCmdOutput( cQuotedVSWhere + " -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath" )
      IF !Empty( cOutput )
         RETURN AllTrim( cOutput ) + "\VC\Tools\MSVC"
      ENDIF
   ENDIF
   
   // Fallback: buscar cl.exe en PATH
   cOutput := GetCmdOutput( "where cl.exe" )
   IF !Empty( cOutput )
      cOutput := AllTrim( cOutput )
      // where puede devolver múltiples líneas, tomar la primera
      IF At( CRLF, cOutput ) > 0
         cOutput := Left( cOutput, At( CRLF, cOutput ) - 1 )
      ENDIF
      // Subir directorios: ...\VC\Tools\MSVC\...\bin\Hostx64\x64\cl.exe -> ...\VC\Tools\MSVC
      cOutput := Left( cOutput, RAt( "\", cOutput ) - 1 )  // quitar cl.exe
      cOutput := Left( cOutput, RAt( "\", cOutput ) - 1 )  // quitar Hostx64\x64
      cOutput := Left( cOutput, RAt( "\", cOutput ) - 1 )  // quitar bin
      RETURN cOutput
   ENDIF
   
RETURN ""

//----------------------------------------------------------------------------//
// Obtener salida de comando usando archivo temporal
//----------------------------------------------------------------------------//

FUNCTION GetCmdOutput( cCmd )
   LOCAL cTempFile := GetTempFileName( "uistudio_cmd_" )
   LOCAL cOutput := ""
   
   // Usar hb_Run con @ para ejecutar SIN ventana de consola (prefijo @ = oculto)
   hb_Run( "@" + cCmd + " > " + cTempFile + " 2>&1" )
   cOutput := MemoRead( cTempFile )
   FErase( cTempFile )
   
RETURN cOutput

//----------------------------------------------------------------------------//
// Cargar/Guardar configuración (INI)
//----------------------------------------------------------------------------//

METHOD LoadConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL cContent, aLines, i, cLine, cSection, cKey, cValue
   LOCAL nPos
   
   IF !File( cIni )
      RETURN .F.  // Primera ejecuci??n, usar defaults
   ENDIF
   
   cContent := MemoRead( cIni )
   
   IF Empty( cContent )
      RETURN .F.
   ENDIF
   
   // Parsear INI manualmente
   aLines := StrSplitLines( cContent )
   cSection := ""
   
   FOR i := 1 TO Len( aLines )
      cLine := AllTrim( aLines[i] )
      
      // Saltar comentarios y líneas vacías
      IF Empty( cLine ) .or. Left( cLine, 1 ) == ";" .or. Left( cLine, 1 ) == "#"
         LOOP
      ENDIF
      
      // Detectar sección
      IF Left( cLine, 1 ) == "[" .and. Right( cLine, 1 ) == "]"
         cSection := SubStr( cLine, 2, Len( cLine ) - 2 )
         LOOP
      ENDIF
      
      // Parsear key=value
      nPos := At( "=", cLine )
      IF nPos > 0
         cKey := AllTrim( Left( cLine, nPos - 1 ) )
         cValue := AllTrim( SubStr( cLine, nPos + 1 ) )
         
         DO CASE
            CASE cSection == "Paths"
               DO CASE
                  CASE cKey == "HBRoot"          ; ::cHBRoot := cValue
                  CASE cKey == "FWRoot"          ; ::cFWRoot := cValue
                  CASE cKey == "MSVCRoot"        ; ::cMSVCRoot := cValue
                  CASE cKey == "ScintillaDLL"    ; ::cScintillaDLL := cValue
               ENDCASE
               
            CASE cSection == "Editor"
               DO CASE
                  CASE cKey == "DarkMode"        ; ::lDarkMode := ( cValue == "1" )
                  CASE cKey == "Font"            ; ::cEditorFont := cValue
                  CASE cKey == "FontSize"        ; ::nEditorFontSize := Val( cValue )
                  CASE cKey == "LineNumbers"     ; ::lLineNumbers := ( cValue == "1" )
                  CASE cKey == "Folding"         ; ::lFolding := ( cValue == "1" )
                  CASE cKey == "AutoComplete"    ; ::lAutoComplete := ( cValue == "1" )
                  CASE cKey == "CallTips"        ; ::lCallTips := ( cValue == "1" )
                  CASE cKey == "TabSize"         ; ::nTabSize := Val( cValue )
                  CASE cKey == "UseTabs"         ; ::lUseTabs := ( cValue == "1" )
               ENDCASE
               
            CASE cSection == "Build"
               DO CASE
                  CASE cKey == "Compiler"        ; ::cDefaultCompiler := cValue
                  CASE cKey == "Arch"            ; ::cDefaultArch := cValue
                  CASE cKey == "Profile"         ; ::cDefaultProfile := cValue
                  CASE cKey == "Incremental"     ; ::lIncrementalBuild := ( cValue == "1" )
                  CASE cKey == "Threads"         ; ::nBuildThreads := Val( cValue )
               ENDCASE
               
            CASE cSection == "Main"
               DO CASE
                  CASE Left( cKey, 7 ) == "MRUFile"
                     AAdd( ::aMRUFiles, cValue )
                  CASE Left( cKey, 10 ) == "MRUProject"
                     AAdd( ::aMRUProjects, cValue )
                  CASE cKey == "CurrentProject"  ; ::cCurrentProject := cValue
                  CASE cKey == "CurrentDir"      ; ::cCurrentDir := cValue
               ENDCASE
               
            CASE cSection == "Layout"
               DO CASE
                  CASE cKey == "MainWidth"       ; ::nMainWidth := Val( cValue )
                  CASE cKey == "MainHeight"      ; ::nMainHeight := Val( cValue )
                  CASE cKey == "MainX"           ; ::nMainX := Val( cValue )
                  CASE cKey == "MainY"           ; ::nMainY := Val( cValue )
                  CASE cKey == "MainMaximized"   ; ::lMainMaximized := ( cValue == "1" )
                  CASE cKey == "TreeWidth"       ; ::nTreeWidth := Val( cValue )
                  CASE cKey == "OutputHeight"    ; ::nOutputHeight := Val( cValue )
               ENDCASE
         ENDCASE
      ENDIF
   NEXT
   
   // Cargar proyecto automáticamente si existe
   IF !Empty( ::cCurrentProject ) .and. File( ::cCurrentProject )
      ::oProject := Project():LoadStatic( ::cCurrentProject )
   ENDIF
   
RETURN .T.

METHOD SaveConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL i
   LOCAL cProjectPath := ""
   LOCAL cContent := ""
   LOCAL hFile
   
   // ENDIF
   
   // Proyecto actual
   cProjectPath := ""
   IF ValType( ::oProject ) == "O"
      cProjectPath := ::oProject:cFileName
   ELSE
      cProjectPath := ::cCurrentProject
   ENDIF
   
   // Construir contenido INI manualmente
   cContent += "[Paths]" + CRLF
   cContent += "HBRoot=" + ::cHBRoot + CRLF
   cContent += "FWRoot=" + ::cFWRoot + CRLF
   cContent += "MSVCRoot=" + ::cMSVCRoot + CRLF
   cContent += "ScintillaDLL=" + ::cScintillaDLL + CRLF
   cContent += CRLF
   
   cContent += "[Editor]" + CRLF
   cContent += "DarkMode=" + If(::lDarkMode,"1","0") + CRLF
   cContent += "Font=" + ::cEditorFont + CRLF
   cContent += "FontSize=" + Str(::nEditorFontSize) + CRLF
   cContent += "LineNumbers=" + If(::lLineNumbers,"1","0") + CRLF
   cContent += "Folding=" + If(::lFolding,"1","0") + CRLF
   cContent += "AutoComplete=" + If(::lAutoComplete,"1","0") + CRLF
   cContent += "CallTips=" + If(::lCallTips,"1","0") + CRLF
   cContent += "TabSize=" + Str(::nTabSize) + CRLF
   cContent += "UseTabs=" + If(::lUseTabs,"1","0") + CRLF
   cContent += CRLF
   
   cContent += "[Build]" + CRLF
   cContent += "Compiler=" + ::cDefaultCompiler + CRLF
   cContent += "Arch=" + ::cDefaultArch + CRLF
   cContent += "Profile=" + ::cDefaultProfile + CRLF
   cContent += "Incremental=" + If(::lIncrementalBuild,"1","0") + CRLF
   cContent += "Threads=" + Str(::nBuildThreads) + CRLF
   cContent += CRLF
   
   // MRU
   FOR i := 1 TO Len( ::aMRUFiles )
      cContent += "MRUFile" + Str(i) + "=" + ::aMRUFiles[i] + CRLF
   NEXT
   
   FOR i := 1 TO Len( ::aMRUProjects )
      cContent += "MRUProject" + Str(i) + "=" + ::aMRUProjects[i] + CRLF
   NEXT
   cContent += CRLF
   
   cContent += "[Layout]" + CRLF
   cContent += "MainWidth=" + Str(::nMainWidth) + CRLF
   cContent += "MainHeight=" + Str(::nMainHeight) + CRLF
   cContent += "MainX=" + Str(::nMainX) + CRLF
   cContent += "MainY=" + Str(::nMainY) + CRLF
   cContent += "MainMaximized=" + If(::lMainMaximized,"1","0") + CRLF
   cContent += "TreeWidth=" + Str(::nTreeWidth) + CRLF
   cContent += "OutputHeight=" + Str(::nOutputHeight) + CRLF
   cContent += CRLF
   
   // Proyecto actual
   cProjectPath := ""
   IF ValType( ::oProject ) == "O"
      cProjectPath := ::oProject:cFileName
   ELSE
      cProjectPath := ::cCurrentProject
   ENDIF
   
   cContent += "[Main]" + CRLF
   cContent += "CurrentProject=" + cProjectPath + CRLF
   cContent += "CurrentDir=" + ::cCurrentDir + CRLF
   
   // Escribir archivo INI
   hFile := FCreate( ::cIniFile, 0 )
   IF hFile >= 0
      FWrite( hFile, cContent, Len( cContent ) )
      FClose( hFile )
      
      // ENDIF
   ELSE
      // ENDIF
   ENDIF
   
RETURN .T.

//----------------------------------------------------------------------------//
// Guardar/Restaurar layout de ventanas
//----------------------------------------------------------------------------//

METHOD SaveLayout( oMainWindow ) CLASS CUIAppState
   IF ValType( oMainWindow ) == "O" .and. !Empty( oMainWindow:hCpp )
      ::nMainWidth     := oMainWindow:nRight - oMainWindow:nLeft
      ::nMainHeight    := oMainWindow:nBottom - oMainWindow:nTop
      ::nMainX         := oMainWindow:nLeft
      ::nMainY         := oMainWindow:nTop
      ::lMainMaximized := oMainWindow:IsMaximized()
      
      // Obtener ancho del tree y alto del output panel
      IF ValType( ::oTree ) == "O" .and. !Empty( ::oTree:hCpp )
         ::nTreeWidth := ::oTree:nRight - ::oTree:nLeft
      ENDIF
      IF ValType( ::oOutput ) == "O" .and. !Empty( ::oOutput:hCpp )
         ::nOutputHeight := ::oOutput:nBottom - ::oOutput:nTop
      ENDIF
   ENDIF
RETURN NIL

METHOD RestoreLayout( oMainWindow ) CLASS CUIAppState
   IF ValType( oMainWindow ) == "O" .and. !Empty( oMainWindow:hWnd )
      IF ::nMainX >= 0 .and. ::nMainY >= 0 .and. ::nMainWidth > 0 .and. ::nMainHeight > 0
         oMainWindow:SetPos( ::nMainX, ::nMainY, ::nMainWidth, ::nMainHeight )
      ENDIF
      IF ::lMainMaximized
         oMainWindow:Maximize()
      ENDIF
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Getters
//----------------------------------------------------------------------------//

METHOD GetHBRoot() CLASS CUIAppState
RETURN ::cHBRoot

METHOD GetFWRoot() CLASS CUIAppState
RETURN ::cFWRoot

METHOD GetMSVCRoot() CLASS CUIAppState
RETURN ::cMSVCRoot

METHOD GetScintillaDLL() CLASS CUIAppState
RETURN ::cScintillaDLL

METHOD SetScintillaDLL( cPath ) CLASS CUIAppState
   ::cScintillaDLL := cPath
RETURN NIL

METHOD GetTreeWidth() CLASS CUIAppState
RETURN ::nTreeWidth

METHOD GetOutputHeight() CLASS CUIAppState
RETURN ::nOutputHeight

METHOD IsDarkMode() CLASS CUIAppState
RETURN ::lDarkMode

METHOD GetDefaultProfile() CLASS CUIAppState
RETURN ::cDefaultProfile

METHOD GetDefaultCompiler() CLASS CUIAppState
RETURN ::cDefaultCompiler

METHOD GetDefaultArch() CLASS CUIAppState
RETURN ::cDefaultArch

METHOD SetTreeWidth( nWidth ) CLASS CUIAppState
   ::nTreeWidth := nWidth
RETURN NIL

METHOD SetOutputHeight( nHeight ) CLASS CUIAppState
   ::nOutputHeight := nHeight
RETURN NIL

METHOD SetDarkMode( lDark ) CLASS CUIAppState
   ::lDarkMode := lDark
RETURN NIL

//----------------------------------------------------------------------------//
// Gestión de MRU (Most Recently Used)
//----------------------------------------------------------------------------//

METHOD AddMRUFile( cFile ) CLASS CUIAppState
   LOCAL nPos
   
   IF HBIDE_FILE_EXISTS( cFile )
      nPos := AScan( ::aMRUFiles, {|x| Upper(x) == Upper(cFile)} )
      IF nPos > 0
         ADel( ::aMRUFiles, nPos )
      ENDIF
      AAdd( ::aMRUFiles, cFile )
      IF Len( ::aMRUFiles ) > HBIDE_MAX_MRU
         ADel( ::aMRUFiles, 1 )
      ENDIF
   ENDIF
RETURN NIL

METHOD AddMRUProject( cProject ) CLASS CUIAppState
   LOCAL nPos
   
   IF HBIDE_FILE_EXISTS( cProject )
      nPos := AScan( ::aMRUProjects, {|x| Upper(x) == Upper(cProject)} )
      IF nPos > 0
         ADel( ::aMRUProjects, nPos )
      ENDIF
      AAdd( ::aMRUProjects, cProject )
      IF Len( ::aMRUProjects ) > HBIDE_MAX_MRU
         ADel( ::aMRUProjects, 1 )
      ENDIF
   ENDIF
RETURN NIL

METHOD GetMRUFiles() CLASS CUIAppState
RETURN ::aMRUFiles

METHOD GetMRUProjects() CLASS CUIAppState
RETURN ::aMRUProjects

METHOD GetCurrentProjectPath() CLASS CUIAppState
   IF ValType( ::oProject ) == "O"
      RETURN ::oProject:cFileName
   ENDIF
RETURN ::cCurrentProject

METHOD SetCurrentDir( cDir ) CLASS CUIAppState
   IF HBIDE_DIR_EXISTS( cDir )
      ::cCurrentDir := cDir
   ENDIF
RETURN NIL

METHOD GetCurrentDir() CLASS CUIAppState
RETURN ::cCurrentDir

METHOD Destroy() CLASS CUIAppState
   ::SaveConfig()
RETURN NIL



