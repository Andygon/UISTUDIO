// UIStudio IDE - Project Loader
// Carga y guarda proyectos .uip y .hbp

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

#ifndef CRLF
#define CRLF Chr(13)+Chr(10)
#endif

#ifndef F_ERROR
#define F_ERROR -1
#endif

CLASS ProjectLoader
   
   // Estado
   DATA oLastError      // Último error
   DATA lQuiet          // Modo silencioso (sin MsgBox)
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( lQuietMode )
   
   // Cargar .uip
   METHOD LoadUIP( cFileName )
   
   // Cargar .hbp (importar)
   METHOD LoadHBP( cFileName )
   
   // Guardar .uip
   METHOD SaveUIP( oProject, cFileName )
   
   // Exportar .hbp (exportar)
   METHOD SaveHBP( oProject, cFileName )
   
   // Obtener último error
   METHOD GetLastError()
   
   // Validar archivo de proyecto
   METHOD ValidateProjectFile( cFileName )

ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New( lQuietMode ) CLASS ProjectLoader
   ::oLastError := NIL
   ::lQuiet := lQuietMode
RETURN Self

//----------------------------------------------------------------------------//
// Cargar .uip
//----------------------------------------------------------------------------//

METHOD LoadUIP( cFileName ) CLASS ProjectLoader
   LOCAL oProject
   
   ::oLastError := NIL
   
   IF !File( cFileName )
      ::oLastError := "Archivo no encontrado: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error cargando proyecto" )
      ENDIF
      RETURN NIL
   ENDIF
   
   // Verificar extensión
   IF Upper( GetFileExt( cFileName ) ) != "UIP"
      ::oLastError := "Extensión inválida. Se esperaba .uip"
      IF !::lQuiet
         MsgStop( ::oLastError, "Error cargando proyecto" )
      ENDIF
      RETURN NIL
   ENDIF
   
   // Crear proyecto y cargar
   oProject := Project():LoadStatic( cFileName )
   
   IF oProject == NIL
      ::oLastError := "Error cargando proyecto: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error cargando proyecto" )
      ENDIF
      RETURN NIL
   ENDIF
   
RETURN oProject

//----------------------------------------------------------------------------//
// Cargar .hbp (importar)
//----------------------------------------------------------------------------//

METHOD LoadHBP( cFileName ) CLASS ProjectLoader
   LOCAL cContent, aLines, i, cLine
   LOCAL oProject
   LOCAL cProjectDir, cName
   LOCAL cKey, cValue
   LOCAL lInIncludes := .F., lInLibs := .F., lInDefines := .F.
   LOCAL lInFiles := .F.
   LOCAL nLen
   
   ::oLastError := NIL
   
   IF !File( cFileName )
      ::oLastError := "Archivo no encontrado: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error importando proyecto" )
      ENDIF
      RETURN NIL
   ENDIF
   
   // Verificar extensión
   IF Upper( GetFileExt( cFileName ) ) != "HBP"
      ::oLastError := "Extensión inválida. Se esperaba .hbp"
      IF !::lQuiet
         MsgStop( ::oLastError, "Error importando proyecto" )
      ENDIF
      RETURN NIL
   ENDIF
   
   cContent := MemoRead( cFileName )
   IF Empty( cContent )
      ::oLastError := "Archivo vacío: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error importando proyecto" )
      ENDIF
      RETURN NIL
   ENDIF
   
   // Extraer directorio y nombre
   cProjectDir := GetFilePath( cFileName )
   cName := GetFileName( cFileName )
   cName := SubStr( cName, 1, RAt( ".", cName ) - 1 )
   
   // Crear proyecto base
   oProject := Project():New( cProjectDir, cName )
   
   // Parsear .hbp (formato simple: key=value, -flag, archivos)
   // Replace StrSplit with custom implementation
   aLines := {}
   cLine := ""
   i := 1
   nLen := Len( cContent )
   FOR i := 1 TO nLen
      IF SubStr( cContent, i, 1 ) == Chr(13)
         // Check for CRLF
         IF i < nLen .and. SubStr( cContent, i + 1, 1 ) == Chr(10)
            AAdd( aLines, cLine )
            cLine := ""
            i++
         ELSE
            AAdd( aLines, cLine )
            cLine := ""
         ENDIF
      ELSEIF SubStr( cContent, i, 1 ) == Chr(10)
         AAdd( aLines, cLine )
         cLine := ""
      ELSE
         cLine += SubStr( cContent, i, 1 )
      ENDIF
   NEXT
   IF !Empty( cLine )
      AAdd( aLines, cLine )
   ENDIF
   
   FOR EACH cLine IN aLines
      cLine := AllTrim( cLine )
      
      // Saltar comentarios y líneas vacías
      IF Empty( cLine ) .or. Left( cLine, 1 ) == "#" .or. Left( cLine, 1 ) == ";"
         LOOP
      ENDIF
      
      // Detectar secciones (formato simple .hbp no tiene secciones, pero podemos detectar por flags)
      DO CASE
         // Archivos fuente
         CASE Left( cLine, 1 ) != "-" .and. Left( cLine, 1 ) != "/"
            // Archivo fuente
            IF File( cLine ) .or. File( GetFilePath( cLine ) + cLine )
               oProject:AddFile( cLine )
            ENDIF
         
         // Includes
         CASE Left( cLine, 2 ) == "-i" .or. Left( cLine, 2 ) == "/i"
            oProject:AddIncludePath( SubStr( cLine, 3 ) )
         
         // Librerías
         CASE Left( cLine, 2 ) == "-l" .or. Left( cLine, 2 ) == "/l"
            oProject:AddLibrary( SubStr( cLine, 3 ) )
         
         // Defines
         CASE Left( cLine, 2 ) == "-d" .or. Left( cLine, 2 ) == "/d"
            oProject:AddDefine( SubStr( cLine, 3 ) )
         
         // Output
         CASE Left( cLine, 2 ) == "-o" .or. Left( cLine, 2 ) == "/o"
            ::cTarget := SubStr( cLine, 3 )
            oProject:SetTarget( cLine )
         
         // Compiler
         CASE Left( cLine, 6 ) == "-comp="
            // Ignorar en importación
         
         // Architecture
         CASE Left( cLine, 5 ) == "-cpu=" .or. Left( cLine, 5 ) == "-cpu="
            // Ignorar
         
         // Profile
         CASE cLine == "-b" .or. cLine == "-debug"
            // Debug
         
         // GUI/Console
         CASE cLine == "-gui" .or. cLine == "-console"
            // Ignorar
         
         // Incremental
         CASE cLine == "-inc"
            // Incremental
         
         // Threads
         CASE Left( cLine, 6 ) == "-jobs="
            // Jobs
         
         // Includes
         CASE Left( cLine, 2 ) == "-i" .or. Left( cLine, 2 ) == "/i"
            // Ya manejado arriba
         
         OTHERWISE
            // Ignorar flags desconocidos
      ENDCASE
   NEXT
   
   // Si no hay target, usar nombre del proyecto
   IF Empty( oProject:GetTarget() )
      oProject:SetTarget( oProject:GetName() + ".exe" )
   ENDIF
   
   oProject:lModified := .F.
   
RETURN oProject

//----------------------------------------------------------------------------//
// Guardar .uip
//----------------------------------------------------------------------------//

METHOD SaveUIP( oProject, cFileName ) CLASS ProjectLoader
   ::oLastError := NIL
   
   IF oProject == NIL
      ::oLastError := "Proyecto NIL"
      IF !::lQuiet
         MsgStop( ::oLastError, "Error guardando proyecto" )
      ENDIF
      RETURN .F.
   ENDIF
   
   // Asegurar extensión .uip
   IF Upper( GetFileExt( cFileName ) ) != "UIP"
      cFileName := cFileName + ".uip"
   ENDIF
   
   IF !oProject:SaveAs( cFileName )
      ::oLastError := "Error guardando proyecto: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error guardando proyecto" )
      ENDIF
      RETURN .F.
   ENDIF
   
RETURN .T.

METHOD SaveHBP( oProject, cFileName ) CLASS ProjectLoader
   LOCAL cContent := ""
   LOCAL i
   LOCAL nHandle
   
   ::oLastError := NIL
   
   IF oProject == NIL
      ::oLastError := "Proyecto NIL"
      IF !::lQuiet
         MsgStop( ::oLastError, "Error exportando proyecto" )
      ENDIF
      RETURN .F.
   ENDIF
   
   // Asegurar extensión .hbp
   IF Upper( GetFileExt( cFileName ) ) != "HBP"
      cFileName := cFileName + ".hbp"
   ENDIF
   
   // Generar contenido .hbp
   cContent := ""
   
   // Includes
   FOR i := 1 TO Len( oProject:GetIncludePaths() )
      cContent += "-i" + oProject:GetIncludePaths()[ i ] + CRLF
   NEXT
   
   // Libraries
   FOR i := 1 TO Len( oProject:GetLibraries() )
      cContent += "-l" + oProject:GetLibraries()[ i ] + CRLF
   NEXT
   
   // Defines
   FOR i := 1 TO Len( oProject:GetDefines() )
      cContent += "-D" + oProject:GetDefines()[ i ] + CRLF
   NEXT
   
   // Output
   cContent += "-o" + oProject:GetTarget() + CRLF
   
   // Compiler/Architecture
   cContent += "-comp=" + oProject:GetCompiler() + CRLF
   cContent += "-cpu=" + oProject:GetArchitecture() + CRLF
   
   // Profile
   IF oProject:GetProfile() == "Debug"
      cContent += "-b -debug" + CRLF
   ELSE
      cContent += "-optim" + CRLF
   ENDIF
   
   // Threads
   cContent += "-jobs=" + Str( oProject:GetThreads() ) + CRLF
   
   // Files
   FOR i := 1 TO Len( oProject:GetFiles() )
      cContent += oProject:GetFiles()[ i ] + CRLF
   NEXT
   
   // Main file (first)
   // ...
   
   // GUI/Console
   IF oProject:GetType() == "GUI"
      cContent += "-gui" + CRLF
   ELSEIF oProject:GetType() == "CONSOLE"
      cContent += "-console" + CRLF
   ENDIF
   
   // Incremental
   IF oProject:GetIncremental()
      cContent += "-inc" + CRLF
   ENDIF
   
   // Threads
   cContent += "-jobs=" + Str( oProject:GetThreads() ) + CRLF
   
   // Unicode
   cContent += "-winuni" + CRLF
   
   // Multi-thread
   cContent += "-mt" + CRLF
   
   // Escribir archivo - reemplazar MemoWrite con implementación propia
   nHandle := FCreate( cFileName )
   IF nHandle == F_ERROR
      ::oLastError := "Error creando archivo: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error exportando proyecto" )
      ENDIF
      RETURN .F.
   ENDIF
   
   IF FWrite( nHandle, cContent, Len( cContent ) ) != Len( cContent )
      FClose( nHandle )
      ::oLastError := "Error escribiendo archivo: " + cFileName
      IF !::lQuiet
         MsgStop( ::oLastError, "Error exportando proyecto" )
      ENDIF
      RETURN .F.
   ENDIF
   
   FClose( nHandle )
   
RETURN .T.

METHOD GetLastError() CLASS ProjectLoader
RETURN ::oLastError

METHOD ValidateProjectFile( cFileName ) CLASS ProjectLoader
   LOCAL cExt, cContent
   ::oLastError := NIL
   
   IF !File( cFileName )
      ::oLastError := "Archivo no encontrado: " + cFileName
      RETURN .F.
   ENDIF
   
   cExt := Upper( GetFileExt( cFileName ) )
   
   IF cExt != "UIP" .and. cExt != "HBP"
      ::oLastError := "Extensión no válida: " + cExt + ". Se esperaba .uip o .hbp"
      RETURN .F.
   ENDIF
   
   // Verificar que se puede leer
   cContent := MemoRead( cFileName )
   IF Empty( cContent )
      ::oLastError := "Archivo vacío o ilegible: " + cFileName
      RETURN .F.
   ENDIF
   
RETURN .T.
