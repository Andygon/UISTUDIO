// UIStudio IDE - Config
// Clase para gestión de configuración INI

#include <hbclass.ch>
#include "AppState.ch"
#include "hbide.ch"

//----------------------------------------------------------------------------//
// Clase Config
//----------------------------------------------------------------------------//

CLASS Config
   
   DATA cIniFile          // Ruta al archivo INI
   DATA cSection          // Sección actual
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( cIniFile )
   DATA cIniFile
   DATA cSection
   
   METHOD Read( cKey, cDefault, cSection )
   METHOD Write( cKey, cValue, cSection )
   METHOD ReadBool( cKey, lDefault, cSection )
   METHOD WriteBool( cKey, lValue, cSection )
   METHOD ReadInt( cKey, nDefault, cSection )
   METHOD WriteInt( cKey, nValue, cSection )
   METHOD ReadArray( cKey, cSection )
   METHOD WriteArray( cKey, aValue, cSection )
   METHOD GetEditorConfig()
   METHOD SetEditorConfig( oCfg )

ENDCLASS

//----------------------------------------------------------------------------//
//
//----------------------------------------------------------------------------//

METHOD New( cIniFile ) CLASS Config
   LOCAL cDir
   
   ::cIniFile := cIniFile
   ::cSection := HBIDE_INI_SECTION_MAIN
   
   // Asegurar directorio
   cDir := Left( ::cIniFile, RAt( "\", ::cIniFile ) - 1 )
   IF !Empty( cDir ) .and. !hb_DirExists( cDir )
      MakeDir( cDir )
   ENDIF
   
RETURN Self

//----------------------------------------------------------------------------//
// Leer/Escribir valores
//----------------------------------------------------------------------------//

METHOD Read( cKey, cDefault, cSection ) CLASS Config
   LOCAL cValue
   LOCAL cSect := cSection
   LOCAL oIni := TIni():New( ::cIniFile )
   
   IF Empty( cSect )
      cSect := ::cSection
   ENDIF
   
   cValue := oIni:Get( cSect, cKey, cDefault )
   
RETURN cValue

METHOD Write( cKey, cValue, cSection ) CLASS Config
   LOCAL cSect := cSection
   LOCAL oIni := TIni():New( ::cIniFile )
   
   IF Empty( cSect )
      cSect := ::cSection
   ENDIF
   
   oIni:Set( cSect, cKey, cValue )
   
RETURN .T.

METHOD ReadBool( cKey, lDefault, cSection ) CLASS Config
RETURN ( ::Read( cKey, If( lDefault, "1", "0" ), cSection ) == "1" )

METHOD WriteBool( cKey, lValue, cSection ) CLASS Config
RETURN ::Write( cKey, If( lValue, "1", "0" ), cSection )

METHOD ReadInt( cKey, nDefault, cSection ) CLASS Config
RETURN Val( ::Read( cKey, Str( nDefault ), cSection ) )

METHOD WriteInt( cKey, nValue, cSection ) CLASS Config
RETURN ::Write( cKey, Str( nValue ), cSection )

METHOD ReadArray( cKey, cSection ) CLASS Config
   LOCAL aResult := {}
   LOCAL i := 1
   LOCAL cVal
   
   DO WHILE .T.
      cVal := ::Read( cKey + Str( i ), "", cSection )
      IF Empty( cVal )
         EXIT
      ENDIF
      AAdd( aResult, cVal )
      i++
   ENDDO
   
RETURN aResult

METHOD WriteArray( cKey, aValue, cSection ) CLASS Config
   LOCAL i
   
   // Limpiar existentes
   i := 1
   DO WHILE .T.
      IF Empty( ::Read( cKey + Str( i ), "", cSection ) )
         EXIT
      ENDIF
      Win_IniSet( cSection, cKey + Str( i ), "", ::cIniFile )
      i++
   ENDDO
   
   // Escribir nuevos
   FOR i := 1 TO Len( aValue )
      ::Write( cKey + Str( i ), aValue[ i ], cSection )
   NEXT
   
RETURN .T.

//----------------------------------------------------------------------------//
// Secciones predefinidas
//----------------------------------------------------------------------------//

METHOD GetEditorConfig() CLASS Config
   LOCAL oCfg := {=>}
   
   oCfg[ "Font" ]        := ::Read( "Font", HBIDE_EDITOR_FONT_NAME, HBIDE_INI_SECTION_EDITOR )
   oCfg[ "FontSize" ]    := ::ReadInt( "FontSize", HBIDE_EDITOR_FONT_SIZE, HBIDE_INI_SECTION_EDITOR )
   oCfg[ "DarkMode" ]    := ::ReadBool( "DarkMode", .T., HBIDE_INI_SECTION_EDITOR )
   oCfg[ "LineNumbers" ] := ::ReadBool( "LineNumbers", .T., HBIDE_INI_SECTION_EDITOR )
   oCfg[ "Folding" ]     := ::ReadBool( "Folding", .T., HBIDE_INI_SECTION_EDITOR )
   oCfg[ "AutoComplete" ]:= ::ReadBool( "AutoComplete", .T., HBIDE_INI_SECTION_EDITOR )
   oCfg[ "CallTips" ]    := ::ReadBool( "CallTips", .T., HBIDE_INI_SECTION_EDITOR )
   oCfg[ "TabSize" ]     := ::ReadInt( "TabSize", HBIDE_EDITOR_TAB_SIZE, HBIDE_INI_SECTION_EDITOR )
   oCfg[ "UseTabs" ]     := ::ReadBool( "UseTabs", .F., HBIDE_INI_SECTION_EDITOR )
   
RETURN oCfg

METHOD SetEditorConfig( oCfg ) CLASS Config
   ::Write( "Font", oCfg[ "Font" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteInt( "FontSize", oCfg[ "FontSize" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteBool( "DarkMode", oCfg[ "DarkMode" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteBool( "LineNumbers", oCfg[ "LineNumbers" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteBool( "Folding", oCfg[ "Folding" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteBool( "AutoComplete", oCfg[ "AutoComplete" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteBool( "CallTips", oCfg[ "CallTips" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteInt( "TabSize", oCfg[ "TabSize" ], HBIDE_INI_SECTION_EDITOR )
   ::WriteBool( "UseTabs", oCfg[ "UseTabs" ], HBIDE_INI_SECTION_EDITOR )
   
RETURN .T.
