// UIStudio IDE - ProjectTree
// Árbol de proyectos (TTreeView) para navegar archivos y estructura

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

CLASS ProjectTree FROM TTreeView
   
   DATA oProject          // Objeto Project actual
   DATA aRootItems        // Items raíz del árbol (objetos TTVItem)
   DATA bOnFileActivate   // Callback al activar archivo
   DATA bOnContextMenu    // Callback menú contextual
   DATA lShowAllFiles     // .T. = mostrar todos, .F. = solo proyecto
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( nRow, nCol, nWidth, nHeight, oParent, bChange )
   
   // Inicialización
   METHOD Initialize()
   METHOD LoadProject( oProject )
   
   // Items del árbol
   METHOD AddRootItem( cText, nImage, lExpanded )
   METHOD AddProjectFiles( nParent, aFiles )
   METHOD AddVirtualFolders( nParent, oProject )
   
   // Eventos
   METHOD OnDblClick( nItem )
   METHOD OnRClick( nItem, nFlags )
   METHOD OnSelectionChange()
   
   // Utilidades
   METHOD GetItemPath( oItem )
   METHOD ToggleVisible()
   METHOD GetSelectedFile()

ENDCLASS


//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New( nRow, nCol, nWidth, nHeight, oParent, bChange ) CLASS ProjectTree
   ::aRootItems := {}
   ::lShowAllFiles := .F.
   ::bOnFileActivate := NIL
   ::bOnContextMenu := NIL
   
   // Llamar al constructor padre TTreeView
   // New( nTop, nLeft, oWnd, nClrFore, nClrBack, lPixel, lDesign, nWidth, nHeight, cMsg, lCheckBoxes, bChange, lEditable )
   ::Super:New( nRow, nCol, oParent,;
                GetSysColor( 8 ),;   // COLOR_WINDOWTEXT = 8
                GetSysColor( 5 ),;   // COLOR_WINDOW = 5
                .F., .F., nWidth, nHeight,;
                "", .F., bChange, .F. )
   
   // Conectar callbacks de eventos de ratón
   ::bLDblClick := { | nRow, nCol, nFlags | ::OnDblClick( nRow, nCol, nFlags ) }
   ::bRClicked := { | nRow, nCol, nFlags | ::OnRClick( nRow, nCol, nFlags ) }
   
RETURN Self


//----------------------------------------------------------------------------//
// Inicializar árbol vacío
//----------------------------------------------------------------------------//

METHOD Initialize() CLASS ProjectTree
   ::DeleteAll()
   ::aRootItems := {}
   ::AddRootItem( "No Project", 0, .F. )
   
RETURN Self


//----------------------------------------------------------------------------//
// Cargar proyecto
//----------------------------------------------------------------------------//

METHOD LoadProject( oProject ) CLASS ProjectTree
   LOCAL cRootName, oRootItem
   
   ::oProject := oProject
   ::DeleteAll()
   ::aRootItems := {}
   
   IF Empty( oProject )
      ::AddRootItem( "No Project", 0, .F. )
      RETURN Self
   ENDIF
   
   cRootName := oProject:GetName()
   oRootItem := ::AddRootItem( cRootName, 1, .T. )  // 1 = folder icon
   
   // Agregar archivos del proyecto
   ::AddProjectFiles( oRootItem, oProject:GetFiles() )
   
   // Agregar carpetas virtuales (Sources, Headers, Resources, etc.)
   ::AddVirtualFolders( oRootItem, oProject )
   
   oRootItem:Expand()
   
RETURN Self


//----------------------------------------------------------------------------//
// Agregar item raíz
//----------------------------------------------------------------------------//

METHOD AddRootItem( cText, nImage, lExpanded ) CLASS ProjectTree
   LOCAL oItem
   
   oItem := ::Add( cText, nImage, 0 )  // nValue = 0 para root
   AAdd( ::aRootItems, oItem )
   
   IF lExpanded
      oItem:Expand()
   ENDIF
   
RETURN oItem


//----------------------------------------------------------------------------//
// Agregar archivos del proyecto
//----------------------------------------------------------------------------//

METHOD AddProjectFiles( oParent, aFiles ) CLASS ProjectTree
   LOCAL i, cFile, cExt, nImage, oItem
   
   IF Empty( aFiles )
      RETURN Self
   ENDIF
   
   FOR i := 1 TO Len( aFiles )
      cFile := aFiles[ i ]
      cExt := Lower( GetFileExt( cFile ) )
      
      DO CASE
         CASE cExt == ".prg" ; nImage := 2  // source
         CASE cExt == ".ch"  ; nImage := 3  // header
         CASE cExt == ".h"   ; nImage := 3
         CASE cExt == ".hbp" ; nImage := 4  // project
         CASE cExt == ".uip" ; nImage := 4
         CASE cExt == ".rc"  ; nImage := 5  // resource
         CASE cExt == ".ini" ; nImage := 6  // config
         CASE cExt == ".txt" ; nImage := 7  // text
         CASE cExt == ".md"  ; nImage := 7
         OTHERWISE           ; nImage := 7
      ENDCASE
      
      // Usar oParent:Add() para agregar como hijo
      oItem := oParent:Add( GetFileName( cFile ), nImage, cFile )  // Cargo = ruta completa
   NEXT
   
RETURN Self


//----------------------------------------------------------------------------//
// Agregar carpetas virtuales
//----------------------------------------------------------------------------//

METHOD AddVirtualFolders( oParent, oProject ) CLASS ProjectTree
   LOCAL aFolders := { "Sources", "Headers", "Resources", "Data", "Docs", "Tests" }
   LOCAL i, oFolder
   
   FOR i := 1 TO Len( aFolders )
      oFolder := oParent:Add( aFolders[ i ], 1, aFolders[ i ] )  // folder icon, Cargo = nombre carpeta
      // Aquí se podrían agregar sub-items dinámicamente
   NEXT
   
RETURN Self


//----------------------------------------------------------------------------//
// Eventos
//----------------------------------------------------------------------------//

METHOD OnDblClick( nRow, nCol, nFlags ) CLASS ProjectTree
   LOCAL oItem := ::HitTest( nRow, nCol )
   LOCAL cPath
   
   IF oItem != NIL
      cPath := ::GetItemPath( oItem )
      IF !Empty( cPath ) .and. File( cPath )
         IF ValType( ::bOnFileActivate ) == "B"
            Eval( ::bOnFileActivate, cPath )
         ENDIF
      ENDIF
   ENDIF
RETURN NIL


METHOD OnRClick( nRow, nCol, nFlags ) CLASS ProjectTree
   LOCAL oItem := ::HitTest( nRow, nCol )
   
   // Seleccionar item bajo cursor
   IF oItem != NIL
      ::Select( oItem )
      
      IF ValType( ::bOnContextMenu ) == "B"
         Eval( ::bOnContextMenu, oItem, nFlags )
      ENDIF
   ENDIF
RETURN NIL


METHOD OnSelectionChange() CLASS ProjectTree
   // Callback cuando cambia la selección (se conecta via bChange en constructor)
   LOCAL oItem := ::GetSelected()
   
   IF oItem != NIL
      // Aquí se puede actualizar status bar, etc.
   ENDIF
RETURN NIL


//----------------------------------------------------------------------------//
// Utilidades
//----------------------------------------------------------------------------//

METHOD GetItemPath( oItem ) CLASS ProjectTree
   LOCAL cPath := ""
   LOCAL cText
   
   // Reconstruir path desde item hasta raíz
   DO WHILE oItem != NIL
      cText := oItem:cPrompt
      IF !Empty( cPath )
         cPath := cText + "\" + cPath
      ELSE
         cPath := cText
      ENDIF
      oItem := oItem:oParent
   ENDDO
   
   // Buscar archivo real en disco
   IF ::oProject != NIL
      RETURN ::oProject:ResolvePath( cPath )
   ENDIF
   
RETURN cPath


METHOD ToggleVisible() CLASS ProjectTree
   IF ::lVisible
      ::Hide()
   ELSE
      ::Show()
   ENDIF
   ::lVisible := !::lVisible
RETURN Self


METHOD GetSelectedFile() CLASS ProjectTree
   LOCAL oItem := ::GetSelected()
   LOCAL cPath
   
   IF oItem != NIL
      cPath := ::GetItemPath( oItem )
      IF !Empty( cPath ) .and. File( cPath )
         RETURN cPath
      ENDIF
   ENDIF
   
RETURN NIL

