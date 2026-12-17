// UIStudio IDE - OutputPanel
// Panel de salida para build, debug, find results, etc.

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

CLASS OutputPanel FROM TControl
   
   DATA oTabs             // TTabControl para pestañas (Build, Debug, Find, Errors)
   DATA oBuildLog         // TEdit para log de build (multiline)
   DATA oDebugLog         // TEdit para log de debug (multiline)
   DATA oFindResults      // TBrowse para resultados de búsqueda
   DATA oErrorList        // TBrowse para lista de errores
   DATA nActiveTab        // 1=Build, 2=Debug, 3=Find, 4=Errors
   DATA aErrors           // Array de errores { {file, line, type, code, msg}, ... }
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( nRow, nCol, nWidth, nHeight, oParent ) 
   
   // Inicialización
   METHOD Initialize()
   METHOD SetupErrorList()
   
   // Eventos
   METHOD OnTabChange( nPage )
   METHOD OnErrorDblClick( nRow, nCol )
   
   // Métodos públicos
   METHOD AddLine( cText, nType )
   METHOD Clear()
   METHOD AddError( cFile, nLine, cType, cCode, cMsg )
   METHOD ShowErrorList()
   METHOD ClearErrors()
   
   // Resize
   METHOD OnSize( nW, nH )

ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New( nRow, nCol, nWidth, nHeight, oParent ) CLASS OutputPanel
   ::aErrors := {}
   ::nActiveTab := 1
   
   ::nTop    := nRow
   ::nLeft   := nCol
   ::nRight  := nCol + nWidth
   ::nBottom := nRow + nHeight
   ::oWnd    := oParent
   ::nStyle  := nOR( WS_CHILD, WS_VISIBLE, WS_TABSTOP, WS_CLIPCHILDREN )
   
RETURN Self

//----------------------------------------------------------------------------//
// Inicializar
//----------------------------------------------------------------------------//

METHOD Initialize() CLASS OutputPanel
   LOCAL oBuild, oDebug, oFind, oErrors
   
   // Tabs
   ::oTabs := TTabControl():New( 0, 0, 100, 100, Self )
   ::oTabs:AddPage( "Build" )
   ::oTabs:AddPage( "Debug" )
   ::oTabs:AddPage( "Find Results" )
   ::oTabs:AddPage( "Error List" )
   ::oTabs:Activate()
   
   // Build Log (TEdit multilinea en lugar de TMLE)
   ::oBuildLog := TEdit():New( 0, 20, 100, 100, ::oTabs:GetPage( 1 ) )
   ::oBuildLog:READONLY := .T.
   ::oBuildLog:MULTILINE := .T.
   ::oBuildLog:VSCROLL := .T.
   ::oBuildLog:FONT := TFont():New( "Consolas", 9 )
   ::oBuildLog:Activate()
   
   // Debug Log
   ::oDebugLog := TEdit():New( 0, 20, 100, 100, ::oTabs:GetPage( 2 ) )
   ::oDebugLog:READONLY := .T.
   ::oDebugLog:MULTILINE := .T.
   ::oDebugLog:VSCROLL := .T.
   ::oDebugLog:FONT := TFont():New( "Consolas", 9 )
   ::oDebugLog:Activate()
   
   // Find Results (TBrowse)
   ::oFindResults := TBrowse():New( 0, 20, 100, 100, ::oTabs:GetPage( 3 ) )
   ::oFindResults:Activate()
   
   // Error List (TBrowse con columnas)
   ::oErrorList := TBrowse():New( 0, 20, 100, 100, ::oTabs:GetPage( 4 ) )
   ::SetupErrorList()
   ::oErrorList:Activate()
   
   ::oTabs:Activate()
   
   // Evento cambio de tab
   ::oTabs:bOnPageChange := { |n| ::OnTabChange( n ) }
   
RETURN Self

//----------------------------------------------------------------------------//
// Configurar Error List
//----------------------------------------------------------------------------//

METHOD SetupErrorList() CLASS OutputPanel
   LOCAL oCol
   
   ::oErrorList:ClearColumns()
   
   // Columna: File
   oCol := TCColumn():New()
   oCol:HEADER := "File"
   oCol:WIDTH := 200
   oCol:FIELD := "FILE"
   ::oErrorList:AddColumn( oCol )
   
   // Columna: Line
   oCol := TCColumn():New()
   oCol:HEADER := "Line"
   oCol:WIDTH := 60
   oCol:FIELD := "LINE"
   ::oErrorList:AddColumn( oCol )
   
   // Columna: Type
   oCol := TCColumn():New()
   oCol:HEADER := "Type"
   oCol:WIDTH := 80
   oCol:FIELD := "TYPE"
   ::oErrorList:AddColumn( oCol )
   
   // Columna: Code
   oCol := TCColumn():New()
   oCol:HEADER := "Code"
   oCol:WIDTH := 80
   oCol:FIELD := "CODE"
   ::oErrorList:AddColumn( oCol )
   
   // Columna: Message
   oCol := TCColumn():New()
   oCol:HEADER := "Message"
   oCol:WIDTH := 400
   oCol:FIELD := "MSG"
   ::oErrorList:AddColumn( oCol )
   
   // Array de datos para TBrowse
   ::oErrorList:ARRAY := ::aErrors
   
RETURN Self

//----------------------------------------------------------------------------//
// Eventos
//----------------------------------------------------------------------------//

METHOD OnTabChange( nPage ) CLASS OutputPanel
   ::nActiveTab := nPage
RETURN NIL

METHOD OnErrorDblClick( nRow, nCol ) CLASS OutputPanel
   LOCAL aErr := ::aErrors[ nRow ]
   LOCAL cFile, nLine
   
   IF !Empty( aErr )
      cFile := aErr[1]
      nLine := Val( aErr[2] )
      
      // Navegar al archivo/línea
      IF ValType( ::bOnErrorNavigate ) == "B"
         Eval( ::bOnErrorNavigate, cFile, nLine )
      ENDIF
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Métodos públicos
//----------------------------------------------------------------------------//

METHOD AddLine( cText, nType ) CLASS OutputPanel
   LOCAL oTarget
   LOCAL cPrefix := ""
   LOCAL cColor
   
   DO CASE
      CASE nType == HBIDE_MSG_BUILD
         oTarget := ::oBuildLog
         ::oTabs:SetPage( 1 )
      CASE nType == HBIDE_MSG_DEBUG
         oTarget := ::oDebugLog
         ::oTabs:SetPage( 2 )
      CASE nType == HBIDE_MSG_ERROR
         oTarget := ::oBuildLog
         ::oTabs:SetPage( 1 )
         cPrefix := "ERROR: "
      CASE nType == HBIDE_MSG_WARNING
         oTarget := ::oBuildLog
         ::oTabs:SetPage( 1 )
         cPrefix := "WARNING: "
      OTHERWISE
         oTarget := ::oBuildLog
   ENDCASE
   
   IF ValType( oTarget ) == "O"
      oTarget:AddLine( "[" + Time() + "] " + cPrefix + cText )
      // Scroll al final
      oTarget:GoBottom()
   ENDIF
   
   // Refrescar tabs
   ::oTabs:Refresh()
   
RETURN Self

METHOD Clear() CLASS OutputPanel
   ::oBuildLog:SetText( "" )
   ::oDebugLog:SetText( "" )
   ::aErrors := {}
   ::oErrorList:ARRAY := ::aErrors
   ::oErrorList:Refresh()
RETURN Self

METHOD AddError( cFile, nLine, cType, cCode, cMsg ) CLASS OutputPanel
   AAdd( ::aErrors, { cFile, Str(nLine), cType, cCode, cMsg } )
   ::oErrorList:ARRAY := ::aErrors
   ::oErrorList:Refresh()
   
   // Auto-switch a Error List si hay errores
   ::oTabs:SetPage( 4 )
RETURN Self

METHOD ShowErrorList() CLASS OutputPanel
   ::oTabs:SetPage( 4 )
RETURN NIL

METHOD ClearErrors() CLASS OutputPanel
   ::aErrors := {}
   ::oErrorList:ARRAY := ::aErrors
   ::oErrorList:Refresh()
RETURN Self

//----------------------------------------------------------------------------//
// Resize
//----------------------------------------------------------------------------//

METHOD OnSize( nW, nH ) CLASS OutputPanel
   LOCAL nTabH := 20
   
   ::oTabs:SetPos( 0, 0, nW, nH )
   
   // Los controles hijos se ajustan automáticamente al page activo
   ::oBuildLog:SetPos( 0, nTabH, nW, nH - nTabH )
   ::oDebugLog:SetPos( 0, nTabH, nW, nH - nTabH )
   ::oFindResults:SetPos( 0, nTabH, nW, nH - nTabH )
   ::oErrorList:SetPos( 0, nTabH, nW, nH - nTabH )
   
RETURN NIL
