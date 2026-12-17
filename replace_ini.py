import re

# Reemplazar IniRead/IniWrite con TINI class en AppState.prg
with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg', 'r', encoding='utf-8') as f:
    content = f.read()

# Reemplazar LoadConfig method para usar TINI
old_load = '''METHOD LoadConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL i, cVal
   
   IF !File( cIni )
      RETURN .F.  // Primera ejecución, usar defaults
   ENDIF
   
   // Paths
   ::cHBRoot          := IniRead( HBIDE_INI_SECTION_PATHS, "HBRoot", ::cHBRoot )
   ::cFWRoot          := IniRead( HBIDE_INI_SECTION_PATHS, "FWRoot", ::cFWRoot )
   ::cMSVCRoot        := IniRead( HBIDE_INI_SECTION_PATHS, "MSVCRoot", ::cMSVCRoot )
   ::cScintillaDLL    := IniRead( HBIDE_INI_SECTION_PATHS, "ScintillaDLL", ::cScintillaDLL )
   
   // Editor
   ::lDarkMode        := ( IniRead( HBIDE_INI_SECTION_EDITOR, "DarkMode", "1" ) == "1" )
   ::cEditorFont      := IniRead( HBIDE_INI_SECTION_EDITOR, "Font", ::cEditorFont )
   ::nEditorFontSize  := Val( IniRead( HBIDE_INI_SECTION_EDITOR, "FontSize", Str(::nEditorFontSize) ) )
   ::lLineNumbers     := ( IniRead( HBIDE_INI_SECTION_EDITOR, "LineNumbers", "1" ) == "1" )
   ::lFolding         := ( IniRead( HBIDE_INI_SECTION_EDITOR, "Folding", "1" ) == "1" )
   ::lAutoComplete    := ( IniRead( HBIDE_INI_SECTION_EDITOR, "AutoComplete", "1" ) == "1" )
   ::lCallTips        := ( IniRead( HBIDE_INI_SECTION_EDITOR, "CallTips", "1" ) == "1" )
   ::nTabSize         := Val( IniRead( HBIDE_INI_SECTION_EDITOR, "TabSize", Str(::nTabSize) ) )
   ::lUseTabs         := ( IniRead( HBIDE_INI_SECTION_EDITOR, "UseTabs", "0" ) == "1" )
   
   // Build
   ::cDefaultCompiler := IniRead( HBIDE_INI_SECTION_BUILD, "Compiler", ::cDefaultCompiler )
   ::cDefaultArch     := IniRead( HBIDE_INI_SECTION_BUILD, "Arch", ::cDefaultArch )
   ::cDefaultProfile  := IniRead( HBIDE_INI_SECTION_BUILD, "Profile", ::cDefaultProfile )
   ::lIncrementalBuild:= ( IniRead( HBIDE_INI_SECTION_BUILD, "Incremental", "1" ) == "1" )
   ::nBuildThreads    := Val( IniRead( HBIDE_INI_SECTION_BUILD, "Threads", Str(::nBuildThreads) ) )
   
   // MRU
   ::aMRUFiles := {}
   ::aMRUProjects := {}
   i := 1
   DO WHILE .T.
      cVal := IniRead( HBIDE_INI_SECTION_MAIN, "MRUFile" + Str(i), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      IF File( cVal )
         AAdd( ::aMRUFiles, cVal )
      ENDIF
      i++
   ENDDO
   
   i := 1
   DO WHILE .T.
      cVal := IniRead( HBIDE_INI_SECTION_MAIN, "MRUProject" + Str(i), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      IF File( cVal )
         AAdd( ::aMRUProjects, cVal )
      ENDIF
      i++
   ENDDO
   
   // Layout
   ::nMainWidth       := Val( IniRead( HBIDE_INI_SECTION_LAYOUT, "MainWidth", Str(::nMainWidth) ) )
   ::nMainHeight      := Val( IniRead( HBIDE_INI_SECTION_LAYOUT, "MainHeight", Str(::nMainHeight) ) )
   ::nMainX           := Val( IniRead( HBIDE_INI_SECTION_LAYOUT, "MainX", Str(::nMainX) ) )
   ::nMainY           := Val( IniRead( HBIDE_INI_SECTION_LAYOUT, "MainY", Str(::nMainY) ) )
   ::lMainMaximized   := ( IniRead( HBIDE_INI_SECTION_LAYOUT, "MainMaximized", "0" ) == "1" )
   ::nTreeWidth       := Val( IniRead( HBIDE_INI_SECTION_LAYOUT, "TreeWidth", Str(::nTreeWidth) ) )
   ::nOutputHeight    := Val( IniRead( HBIDE_INI_SECTION_LAYOUT, "OutputHeight", Str(::nOutputHeight) ) )
   
   // Proyecto actual
   ::cCurrentProject  := IniRead( HBIDE_INI_SECTION_MAIN, "CurrentProject", "" )
   ::cCurrentDir      := IniRead( HBIDE_INI_SECTION_MAIN, "CurrentDir", CurDir() )
   
RETURN .T.'''

new_load = '''METHOD LoadConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL oIni := TINI():New( cIni )
   LOCAL i, cVal
   
   IF !File( cIni )
      oIni:Destroy()
      RETURN .F.  // Primera ejecución, usar defaults
   ENDIF
   
   // Paths
   ::cHBRoot          := oIni:Read( HBIDE_INI_SECTION_PATHS, "HBRoot", ::cHBRoot )
   ::cFWRoot          := oIni:Read( HBIDE_INI_SECTION_PATHS, "FWRoot", ::cFWRoot )
   ::cMSVCRoot        := oIni:Read( HBIDE_INI_SECTION_PATHS, "MSVCRoot", ::cMSVCRoot )
   ::cScintillaDLL    := oIni:Read( HBIDE_INI_SECTION_PATHS, "ScintillaDLL", ::cScintillaDLL )
   
   // Editor
   ::lDarkMode        := ( oIni:Read( HBIDE_INI_SECTION_EDITOR, "DarkMode", "1" ) == "1" )
   ::cEditorFont      := oIni:Read( HBIDE_INI_SECTION_EDITOR, "Font", ::cEditorFont )
   ::nEditorFontSize  := Val( oIni:Read( HBIDE_INI_SECTION_EDITOR, "FontSize", Str(::nEditorFontSize) ) )
   ::lLineNumbers     := ( oIni:Read( HBIDE_INI_SECTION_EDITOR, "LineNumbers", "1" ) == "1" )
   ::lFolding         := ( oIni:Read( HBIDE_INI_SECTION_EDITOR, "Folding", "1" ) == "1" )
   ::lAutoComplete    := ( oIni:Read( HBIDE_INI_SECTION_EDITOR, "AutoComplete", "1" ) == "1" )
   ::lCallTips        := ( oIni:Read( HBIDE_INI_SECTION_EDITOR, "CallTips", "1" ) == "1" )
   ::nTabSize         := Val( oIni:Read( HBIDE_INI_SECTION_EDITOR, "TabSize", Str(::nTabSize) ) )
   ::lUseTabs         := ( oIni:Read( HBIDE_INI_SECTION_EDITOR, "UseTabs", "0" ) == "1" )
   
   // Build
   ::cDefaultCompiler := oIni:Read( HBIDE_INI_SECTION_BUILD, "Compiler", ::cDefaultCompiler )
   ::cDefaultArch     := oIni:Read( HBIDE_INI_SECTION_BUILD, "Arch", ::cDefaultArch )
   ::cDefaultProfile  := oIni:Read( HBIDE_INI_SECTION_BUILD, "Profile", ::cDefaultProfile )
   ::lIncrementalBuild:= ( oIni:Read( HBIDE_INI_SECTION_BUILD, "Incremental", "1" ) == "1" )
   ::nBuildThreads    := Val( oIni:Read( HBIDE_INI_SECTION_BUILD, "Threads", Str(::nBuildThreads) ) )
   
   // MRU
   ::aMRUFiles := {}
   ::aMRUProjects := {}
   i := 1
   DO WHILE .T.
      cVal := oIni:Read( HBIDE_INI_SECTION_MAIN, "MRUFile" + Str(i), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      IF File( cVal )
         AAdd( ::aMRUFiles, cVal )
      ENDIF
      i++
   ENDDO
   
   i := 1
   DO WHILE .T.
      cVal := oIni:Read( HBIDE_INI_SECTION_MAIN, "MRUProject" + Str(i), "" )
      IF Empty( cVal )
         EXIT
      ENDIF
      IF File( cVal )
         AAdd( ::aMRUProjects, cVal )
      ENDIF
      i++
   ENDDO
   
   // Layout
   ::nMainWidth       := Val( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "MainWidth", Str(::nMainWidth) ) )
   ::nMainHeight      := Val( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "MainHeight", Str(::nMainHeight) ) )
   ::nMainX           := Val( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "MainX", Str(::nMainX) ) )
   ::nMainY           := Val( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "MainY", Str(::nMainY) ) )
   ::lMainMaximized   := ( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "MainMaximized", "0" ) == "1" )
   ::nTreeWidth       := Val( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "TreeWidth", Str(::nTreeWidth) ) )
   ::nOutputHeight    := Val( oIni:Read( HBIDE_INI_SECTION_LAYOUT, "OutputHeight", Str(::nOutputHeight) ) )
   
   // Proyecto actual
   ::cCurrentProject  := oIni:Read( HBIDE_INI_SECTION_MAIN, "CurrentProject", "" )
   ::cCurrentDir      := oIni:Read( HBIDE_INI_SECTION_MAIN, "CurrentDir", CurDir() )
   
   oIni:Destroy()
RETURN .T.'''

content = content.replace(old_load, new_load)

# Reemplazar SaveConfig method
old_save = '''METHOD SaveConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL i
   
   // Paths
   IniWrite( HBIDE_INI_SECTION_PATHS, "HBRoot", ::cHBRoot )
   IniWrite( HBIDE_INI_SECTION_PATHS, "FWRoot", ::cFWRoot )
   IniWrite( HBIDE_INI_SECTION_PATHS, "MSVCRoot", ::cMSVCRoot )
   IniWrite( HBIDE_INI_SECTION_PATHS, "ScintillaDLL", ::cScintillaDLL )
   
   // Editor
   IniWrite( HBIDE_INI_SECTION_EDITOR, "DarkMode", If(::lDarkMode,"1","0") )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "Font", ::cEditorFont )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "FontSize", Str(::nEditorFontSize) )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "LineNumbers", If(::lLineNumbers,"1","0") )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "Folding", If(::lFolding,"1","0") )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "AutoComplete", If(::lAutoComplete,"1","0") )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "CallTips", If(::lCallTips,"1","0") )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "TabSize", Str(::nTabSize) )
   IniWrite( HBIDE_INI_SECTION_EDITOR, "UseTabs", If(::lUseTabs,"1","0") )
   
   // Build
   IniWrite( HBIDE_INI_SECTION_BUILD, "Compiler", ::cDefaultCompiler )
   IniWrite( HBIDE_INI_SECTION_BUILD, "Arch", ::cDefaultArch )
   IniWrite( HBIDE_INI_SECTION_BUILD, "Profile", ::cDefaultProfile )
   IniWrite( HBIDE_INI_SECTION_BUILD, "Incremental", If(::lIncrementalBuild,"1","0") )
   IniWrite( HBIDE_INI_SECTION_BUILD, "Threads", Str(::nBuildThreads) )
   
   // MRU
   FOR i := 1 TO Len( ::aMRUFiles )
      IniWrite( HBIDE_INI_SECTION_MAIN, "MRUFile" + Str(i), ::aMRUFiles[i] )
   NEXT
   
   FOR i := 1 TO Len( ::aMRUProjects )
      IniWrite( HBIDE_INI_SECTION_MAIN, "MRUProject" + Str(i), ::aMRUProjects[i] )
   NEXT
   
   // Layout
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "MainWidth", Str(::nMainWidth) )
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "MainHeight", Str(::nMainHeight) )
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "MainX", Str(::nMainX) )
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "MainY", Str(::nMainY) )
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "MainMaximized", If(::lMainMaximized,"1","0") )
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "TreeWidth", Str(::nTreeWidth) )
   IniWrite( HBIDE_INI_SECTION_LAYOUT, "OutputHeight", Str(::nOutputHeight) )
   
   // Proyecto actual
   IniWrite( HBIDE_INI_SECTION_MAIN, "CurrentProject", ::cCurrentProject )
   IniWrite( HBIDE_INI_SECTION_MAIN, "CurrentDir", ::cCurrentDir )
   
RETURN .T.'''

new_save = '''METHOD SaveConfig() CLASS CUIAppState
   LOCAL cIni := ::cIniFile
   LOCAL oIni := TINI():New( cIni )
   LOCAL i
   
   // Paths
   oIni:Write( HBIDE_INI_SECTION_PATHS, "HBRoot", ::cHBRoot )
   oIni:Write( HBIDE_INI_SECTION_PATHS, "FWRoot", ::cFWRoot )
   oIni:Write( HBIDE_INI_SECTION_PATHS, "MSVCRoot", ::cMSVCRoot )
   oIni:Write( HBIDE_INI_SECTION_PATHS, "ScintillaDLL", ::cScintillaDLL )
   
   // Editor
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "DarkMode", If(::lDarkMode,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "Font", ::cEditorFont )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "FontSize", Str(::nEditorFontSize) )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "LineNumbers", If(::lLineNumbers,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "Folding", If(::lFolding,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "AutoComplete", If(::lAutoComplete,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "CallTips", If(::lCallTips,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "TabSize", Str(::nTabSize) )
   oIni:Write( HBIDE_INI_SECTION_EDITOR, "UseTabs", If(::lUseTabs,"1","0") )
   
   // Build
   oIni:Write( HBIDE_INI_SECTION_BUILD, "Compiler", ::cDefaultCompiler )
   oIni:Write( HBIDE_INI_SECTION_BUILD, "Arch", ::cDefaultArch )
   oIni:Write( HBIDE_INI_SECTION_BUILD, "Profile", ::cDefaultProfile )
   oIni:Write( HBIDE_INI_SECTION_BUILD, "Incremental", If(::lIncrementalBuild,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_BUILD, "Threads", Str(::nBuildThreads) )
   
   // MRU
   FOR i := 1 TO Len( ::aMRUFiles )
      oIni:Write( HBIDE_INI_SECTION_MAIN, "MRUFile" + Str(i), ::aMRUFiles[i] )
   NEXT
   
   FOR i := 1 TO Len( ::aMRUProjects )
      oIni:Write( HBIDE_INI_SECTION_MAIN, "MRUProject" + Str(i), ::aMRUProjects[i] )
   NEXT
   
   // Layout
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "MainWidth", Str(::nMainWidth) )
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "MainHeight", Str(::nMainHeight) )
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "MainX", Str(::nMainX) )
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "MainY", Str(::nMainY) )
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "MainMaximized", If(::lMainMaximized,"1","0") )
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "TreeWidth", Str(::nTreeWidth) )
   oIni:Write( HBIDE_INI_SECTION_LAYOUT, "OutputHeight", Str(::nOutputHeight) )
   
   // Proyecto actual
   oIni:Write( HBIDE_INI_SECTION_MAIN, "CurrentProject", ::cCurrentProject )
   oIni:Write( HBIDE_INI_SECTION_MAIN, "CurrentDir", ::cCurrentDir )
   
   oIni:Destroy()
RETURN .T.'''

content = content.replace(old_save, new_save)

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\AppState.prg', 'w', encoding='utf-8') as f:
    f.write(content)

print('AppState.prg actualizado')