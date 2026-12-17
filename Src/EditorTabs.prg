// UIStudio IDE - EditorTabs
// Control de pestañas para editores (TTabControl + EditorControl)

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

CLASS EditorTabs FROM TTabControl
   
   DATA aTabs             // Array de { oEditor, cTitle, cFileName }
   DATA nActiveTab        // Índice de tab activo (1-based)
   DATA bOnTabChange      // Callback al cambiar tab
   DATA bOnTabClose       // Callback al cerrar tab
   DATA bOnTabDblClick    // Callback doble click en tab
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( nRow, nCol, nWidth, nHeight, oParent ) 
   
   // Métodos de tabs
   METHOD AddTab( oEditor, cTitle, cFileName )
   METHOD RemoveTab( nIndex )
   METHOD SetActiveTab( nIndex )
   METHOD GetEditor( nIndex )
   METHOD GetActiveEditor()
   METHOD UpdateTabTitle( nIndex )
   
   // Eventos
   METHOD OnTabClick()
    
    // Navegaci�n de tabs
    METHOD SwitchToTab( nIndex )
    
   
   // Resize
   METHOD OnSize( nW, nH )

ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New( nRow, nCol, nWidth, nHeight, oParent ) CLASS EditorTabs
   ::aTabs := {}
   ::nActiveTab := 0
   
   // Llamar al constructor padre TTabControl
   // TTabControl:New( nTop, nLeft, aPrompts, bAction, oWnd, nOption, nClrFore,;
   //                nClrBack, lPixel, lDesign, nWidth, nHeight, cMsg ) CONSTRUCTOR
   // Usar valores numéricos: COLOR_WINDOWTEXT=8, COLOR_BTNFACE=15
   // Callback bAction se dispara en NM_CLICK y teclas de navegación
   ::Super:New( nRow, nCol, {}, {|oSelf| ::OnTabClick() }, oParent, 1,;
                GetSysColor( 8 ), GetSysColor( 15 ),;
                .F., .F., nWidth, nHeight )
   
RETURN Self

//----------------------------------------------------------------------------//
// Agregar tab
//----------------------------------------------------------------------------//

METHOD AddTab( oEditor, cTitle, cFileName ) CLASS EditorTabs
   LOCAL nIndex := Len( ::aTabs ) + 1
   LOCAL cTabTitle := cTitle
   
   ENDIF
   
   AAdd( ::aTabs, { oEditor, cTitle, cFileName } )
   
   ENDIF
   
   // Agregar tab al TTabControl (usar Add(), no AddPage())
   ::Add( cTabTitle )
   
   ENDIF
   
   // Posicionar editor en la página (todos los editores en la misma posición)
   oEditor:SetPos( 2, 20, ::nRight - ::nLeft - 4, ::nBottom - ::nTop - 22 )
   
   ENDIF
   
   // Si es el primer tab, mostrarlo; sino ocultarlo
   IF nIndex == 1
      oEditor:Show()
      ::nActiveTab := 1
   ELSE
      oEditor:Hide()
   ENDIF
   
   ENDIF
   
   // Seleccionar la pestaña recién agregada
   ::_nOption( nIndex )
   ::nActiveTab := nIndex
   
   ENDIF
   
RETURN nIndex

//----------------------------------------------------------------------------//
// Remover tab
//----------------------------------------------------------------------------//

METHOD RemoveTab( nIndex ) CLASS EditorTabs
   LOCAL oEditor
   
   IF nIndex < 1 .or. nIndex > Len( ::aTabs )
      RETURN .F.
   ENDIF
   
   // Obtener editor antes de borrar
   oEditor := ::aTabs[ nIndex ][ 1 ]
   
   // Remover tab del TTabControl (usar DelItem(), no DelPage())
   ::DelItem( nIndex )
   ADel( ::aTabs, nIndex )
   
   // Destruir el editor
   IF ValType( oEditor ) == "O"
      oEditor:Destroy()
   ENDIF
   
   // Ajustar active tab
   IF ::nActiveTab > nIndex
      ::nActiveTab := ::nActiveTab - 1
   ELSEIF ::nActiveTab == nIndex
      IF Len( ::aTabs ) > 0
         ::nActiveTab := Min( nIndex, Len( ::aTabs ) )
         ::_nOption( ::nActiveTab )
         // Mostrar el nuevo tab activo
         IF ::nActiveTab > 0
            ::aTabs[ ::nActiveTab ][ 1 ]:Show()
            ::aTabs[ ::nActiveTab ][ 1 ]:SetFocus()
         ENDIF
      ELSE
         ::nActiveTab := 0
      ENDIF
   ENDIF
   
RETURN .T.

//----------------------------------------------------------------------------//
// Cambio de tab (lógica centralizada)
//----------------------------------------------------------------------------//

METHOD SwitchToTab( nIndex ) CLASS EditorTabs
   LOCAL oPrevEditor, oNewEditor
   
   IF nIndex < 1 .or. nIndex > Len( ::aTabs )
      RETURN .F.
   ENDIF
   
   IF nIndex == ::nActiveTab
      RETURN .T.  // Ya está activo
   ENDIF
   
   // Ocultar editor anterior
   IF ::nActiveTab > 0 .and. ::nActiveTab <= Len( ::aTabs )
      oPrevEditor := ::aTabs[ ::nActiveTab ][ 1 ]
      IF ValType( oPrevEditor ) == "O"
         oPrevEditor:Hide()
      ENDIF
   ENDIF
   
   // Cambiar tab en el control
   ::_nOption( nIndex )
   ::nActiveTab := nIndex
   
   // Mostrar nuevo editor
   oNewEditor := ::aTabs[ nIndex ][ 1 ]
   IF ValType( oNewEditor ) == "O"
      oNewEditor:Show()
      oNewEditor:SetFocus()
   ENDIF
   
   // Callback
   IF ValType( ::bOnTabChange ) == "B"
      Eval( ::bOnTabChange, nIndex )
   ENDIF
   
RETURN .T.

//----------------------------------------------------------------------------//
// Set active tab (público)
//----------------------------------------------------------------------------//

METHOD SetActiveTab( nIndex ) CLASS EditorTabs
   ::SwitchToTab( nIndex )
RETURN Self

//----------------------------------------------------------------------------//
// Obtener editor en tab
//----------------------------------------------------------------------------//

METHOD GetEditor( nIndex ) CLASS EditorTabs
   IF nIndex >= 1 .and. nIndex <= Len( ::aTabs )
      RETURN ::aTabs[ nIndex ][ 1 ]
   ENDIF
RETURN NIL

METHOD GetActiveEditor() CLASS EditorTabs
   IF ::nActiveTab > 0
      RETURN ::GetEditor( ::nActiveTab )
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Actualizar título de tab
//----------------------------------------------------------------------------//

METHOD UpdateTabTitle( nIndex ) CLASS EditorTabs
   LOCAL oEditor, cTitle
   
   IF nIndex >= 1 .and. nIndex <= Len( ::aTabs )
      oEditor := ::aTabs[ nIndex ][ 1 ]
      cTitle := oEditor:GetTabTitle()
      
      ::aTabs[ nIndex ][ 2 ] := cTitle
      
      // Actualizar título en TTabControl (modificar aPrompts)
      ::aPrompts[ nIndex ] := cTitle
      // Forzar refresco visual
      ::Refresh()
   ENDIF
RETURN Self

//----------------------------------------------------------------------------//
// Eventos
//----------------------------------------------------------------------------//

METHOD OnTabClick() CLASS EditorTabs
   // Callback de bAction - se dispara en NM_CLICK y teclas de navegación
   // Obtener el tab actual desde nOption()
   LOCAL nPage := ::nOption()
   
   IF nPage != ::nActiveTab
      ::SwitchToTab( nPage )
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Resize
//----------------------------------------------------------------------------//

METHOD OnSize( nW, nH ) CLASS EditorTabs
   LOCAL oEditor
   
   // Propagar resize al editor activo
   IF ::nActiveTab > 0
      oEditor := ::GetActiveEditor()
      IF ValType( oEditor ) == "O"
         oEditor:OnResize()
      ENDIF
   ENDIF
RETURN NIL
