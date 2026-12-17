// UIStudio IDE - MainWindow
// Ventana principal MDI con toolbar, menú, project tree, editor tabs, output panel

// Variable de menú a nivel de módulo (necesaria para constructor TMDIFrame)
STATIC oMenu
STATIC oMruFiles
STATIC oMruProjects

#include "FiveWinWrapper.ch"
#include "hbide.ch"
#include "AppState.ch"
#include "menu.ch"
#include "Constant.ch"

//----------------------------------------------------------------------------//
// Callbacks de menú (usando GetWndDefault() para acceder a la ventana principal)
//----------------------------------------------------------------------------//

FUNCTION OnFileNew_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileNew()
   ENDIF
RETURN NIL

FUNCTION OnFileOpen_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileOpen()
   ENDIF
RETURN NIL

FUNCTION OnFileRecent_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileRecent()
   ENDIF
RETURN NIL

FUNCTION OnFileClose_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileClose()
   ENDIF
RETURN NIL

FUNCTION OnFileCloseAll_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileCloseAll()
   ENDIF
RETURN NIL

FUNCTION OnFileSave_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileSave()
   ENDIF
RETURN NIL

FUNCTION OnFileSaveAs_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileSaveAs()
   ENDIF
RETURN NIL

FUNCTION OnFileSaveAll_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileSaveAll()
   ENDIF
RETURN NIL

FUNCTION OnFileExit_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFileExit()
   ENDIF
RETURN NIL

FUNCTION OnEditUndo_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditUndo()
   ENDIF
RETURN NIL

FUNCTION OnEditRedo_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditRedo()
   ENDIF
RETURN NIL

FUNCTION OnEditCut_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditCut()
   ENDIF
RETURN NIL

FUNCTION OnEditCopy_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditCopy()
   ENDIF
RETURN NIL

FUNCTION OnEditPaste_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditPaste()
   ENDIF
RETURN NIL

FUNCTION OnEditDelete_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditDelete()
   ENDIF
RETURN NIL

FUNCTION OnEditSelectAll_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditSelectAll()
   ENDIF
RETURN NIL

FUNCTION OnEditFind_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditFind()
   ENDIF
RETURN NIL

FUNCTION OnEditFindNext_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditFindNext()
   ENDIF
RETURN NIL

FUNCTION OnEditFindPrev_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditFindPrev()
   ENDIF
RETURN NIL

FUNCTION OnEditReplace_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditReplace()
   ENDIF
RETURN NIL

FUNCTION OnEditToggleComment_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditToggleComment()
   ENDIF
RETURN NIL

FUNCTION OnEditAutoComplete_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditAutoComplete()
   ENDIF
RETURN NIL

FUNCTION OnSearchInFiles_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnSearchInFiles()
   ENDIF
RETURN NIL

FUNCTION OnReplaceInFiles_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnReplaceInFiles()
   ENDIF
RETURN NIL

FUNCTION OnGoToLine_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnGoToLine()
   ENDIF
RETURN NIL

FUNCTION OnGoToDefinition_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnGoToDefinition()
   ENDIF
RETURN NIL

FUNCTION OnFindReferences_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnFindReferences()
   ENDIF
RETURN NIL

FUNCTION OnViewProjectExplorer_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnViewProjectExplorer()
   ENDIF
RETURN NIL

FUNCTION OnViewOutputPanel_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnViewOutputPanel()
   ENDIF
RETURN NIL

FUNCTION OnViewErrorList_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnViewErrorList()
   ENDIF
RETURN NIL

FUNCTION OnViewToolbars_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnViewToolbars()
   ENDIF
RETURN NIL

FUNCTION OnViewStatusBar_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnViewStatusBar()
   ENDIF
RETURN NIL

FUNCTION OnToggleDarkMode_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnToggleDarkMode()
   ENDIF
RETURN NIL

FUNCTION OnProjectNew_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectNew()
   ENDIF
RETURN NIL

FUNCTION OnProjectOpen_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectOpen()
   ENDIF
RETURN NIL

FUNCTION OnProjectRecent_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectRecent()
   ENDIF
RETURN NIL

FUNCTION OnProjectAddFile_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectAddFile()
   ENDIF
RETURN NIL

FUNCTION OnProjectAddExisting_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectAddExisting()
   ENDIF
RETURN NIL

FUNCTION OnProjectRemoveFile_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectRemoveFile()
   ENDIF
RETURN NIL

FUNCTION OnProjectOptions_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectOptions()
   ENDIF
RETURN NIL

FUNCTION OnProjectBuild_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectBuild()
   ENDIF
RETURN NIL

FUNCTION OnProjectRebuild_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectRebuild()
   ENDIF
RETURN NIL

FUNCTION OnProjectClean_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnProjectClean()
   ENDIF
RETURN NIL

FUNCTION OnSetStartupProject_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnSetStartupProject()
   ENDIF
RETURN NIL

FUNCTION OnRun_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnRun()
   ENDIF
RETURN NIL

FUNCTION OnRunNoDebug_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnRunNoDebug()
   ENDIF
RETURN NIL

FUNCTION OnDebug_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnDebug()
   ENDIF
RETURN NIL

FUNCTION OnToggleBreakpoint_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnToggleBreakpoint()
   ENDIF
RETURN NIL

FUNCTION OnStepOver_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnStepOver()
   ENDIF
RETURN NIL

FUNCTION OnStepInto_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnStepInto()
   ENDIF
RETURN NIL

FUNCTION OnStepOut_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnStepOut()
   ENDIF
RETURN NIL

FUNCTION OnStop_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnStop()
   ENDIF
RETURN NIL

FUNCTION OnBreakpoints_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnBreakpoints()
   ENDIF
RETURN NIL

FUNCTION OnWatch_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnWatch()
   ENDIF
RETURN NIL

FUNCTION OnCallStack_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnCallStack()
   ENDIF
RETURN NIL

FUNCTION OnOptions_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnOptions()
   ENDIF
RETURN NIL

FUNCTION OnEditorColors_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnEditorColors()
   ENDIF
RETURN NIL

FUNCTION OnKeyboardShortcuts_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnKeyboardShortcuts()
   ENDIF
RETURN NIL

FUNCTION OnCommandLine_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnCommandLine()
   ENDIF
RETURN NIL

FUNCTION OnExternalTools_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnExternalTools()
   ENDIF
RETURN NIL

FUNCTION OnWindowNext_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnWindowNext()
   ENDIF
RETURN NIL

FUNCTION OnWindowPrev_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnWindowPrev()
   ENDIF
RETURN NIL

FUNCTION OnWindowCloseAll_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnWindowCloseAll()
   ENDIF
RETURN NIL

FUNCTION OnWindowList_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnWindowList()
   ENDIF
RETURN NIL

FUNCTION OnHelpDoc_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnHelpDoc()
   ENDIF
RETURN NIL

FUNCTION OnHelpHarbour_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnHelpHarbour()
   ENDIF
RETURN NIL

FUNCTION OnHelpFiveWin_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnHelpFiveWin()
   ENDIF
RETURN NIL

FUNCTION OnAbout_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnAbout()
   ENDIF
RETURN NIL

FUNCTION OnNavigateBack_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnNavigateBack()
   ENDIF
RETURN NIL

FUNCTION OnNavigateForward_CB()
   LOCAL oWnd := GetWndDefault()
   IF oWnd != NIL
      oWnd:OnNavigateForward()
   ENDIF
RETURN NIL

//----------------------------------------------------------------------------//
// Definición del menú principal usando comandos de preprocesador FiveWin
//----------------------------------------------------------------------------//

// FILE MENU
MENU oMenu
   MENUITEM "&New File\tCtrl+N"       ACTION OnFileNew_CB()
   MENUITEM "&Open...\tCtrl+O"         ACTION OnFileOpen_CB()
   MENUITEM "Open &Recent"             ACTION OnFileRecent_CB()
   MENUITEM "&Close\tCtrl+W"           ACTION OnFileClose_CB()
   MENUITEM "Close &All"               ACTION OnFileCloseAll_CB()
   MENUITEM "&Save\tCtrl+S"            ACTION OnFileSave_CB()
   MENUITEM "Save &As..."              ACTION OnFileSaveAs_CB()
   MENUITEM "Save A&ll"                ACTION OnFileSaveAll_CB()
   SEPARATOR
   MENUITEM "New &Project..."          ACTION OnProjectNew_CB()
   MENUITEM "Open &Project..."         ACTION OnProjectOpen_CB()
   MENUITEM "Recent &Projects"         ACTION OnProjectRecent_CB()
   SEPARATOR
   MENUITEM "E&xit\tAlt+F4"            ACTION OnFileExit_CB()
ENDMENU

// EDIT MENU
MENU oMenu
   MENUITEM "&Undo\tCtrl+Z"            ACTION OnEditUndo_CB()
   MENUITEM "&Redo\tCtrl+Y"            ACTION OnEditRedo_CB()
   SEPARATOR
   MENUITEM "Cu&t\tCtrl+X"             ACTION OnEditCut_CB()
   MENUITEM "&Copy\tCtrl+C"            ACTION OnEditCopy_CB()
   MENUITEM "&Paste\tCtrl+V"           ACTION OnEditPaste_CB()
   MENUITEM "De&lete\tDel"             ACTION OnEditDelete_CB()
   SEPARATOR
   MENUITEM "Select &All\tCtrl+A"      ACTION OnEditSelectAll_CB()
   SEPARATOR
   MENUITEM "&Find...\tCtrl+F"         ACTION OnEditFind_CB()
   MENUITEM "Find &Next\tF3"           ACTION OnEditFindNext_CB()
   MENUITEM "Find &Previous\tShift+F3" ACTION OnEditFindPrev_CB()
   MENUITEM "&Replace...\tCtrl+H"      ACTION OnEditReplace_CB()
   SEPARATOR
   MENUITEM "Toggle &Comment\tCtrl+/"  ACTION OnEditToggleComment_CB()
   MENUITEM "Auto-Complete\tCtrl+Space" ACTION OnEditAutoComplete_CB()
ENDMENU

// SEARCH MENU
MENU oMenu
   MENUITEM "&Find in Files...\tCtrl+Shift+F" ACTION OnSearchInFiles_CB()
   MENUITEM "&Replace in Files..."         ACTION OnReplaceInFiles_CB()
   SEPARATOR
   MENUITEM "&Go to Line...\tCtrl+G"       ACTION OnGoToLine_CB()
   MENUITEM "&Go to Definition\tF12"       ACTION OnGoToDefinition_CB()
   MENUITEM "Find &References\tShift+F12"  ACTION OnFindReferences_CB()
ENDMENU

// VIEW MENU
MENU oMenu
   MENUITEM "&Project Explorer\tCtrl+Alt+P" ACTION OnViewProjectExplorer_CB()
   MENUITEM "&Output Panel\tCtrl+Alt+O"      ACTION OnViewOutputPanel_CB()
   MENUITEM "&Error List"                    ACTION OnViewErrorList_CB()
   SEPARATOR
   MENUITEM "&Toolbars"                      ACTION OnViewToolbars_CB()
   MENUITEM "&Status Bar"                    ACTION OnViewStatusBar_CB()
   SEPARATOR
   MENUITEM "&Dark Mode"                     ACTION OnToggleDarkMode_CB()
ENDMENU

// PROJECT MENU
MENU oMenu
   MENUITEM "&Add File..."           ACTION OnProjectAddFile_CB()
   MENUITEM "Add &Existing File..."  ACTION OnProjectAddExisting_CB()
   MENUITEM "Remo&ve File"           ACTION OnProjectRemoveFile_CB()
   SEPARATOR
   MENUITEM "&Project Options..."    ACTION OnProjectOptions_CB()
   MENUITEM "&Build\tF7"             ACTION OnProjectBuild_CB()
   MENUITEM "&Rebuild"               ACTION OnProjectRebuild_CB()
   MENUITEM "&Clean"                 ACTION OnProjectClean_CB()
   SEPARATOR
   MENUITEM "Set as &Startup Project" ACTION OnSetStartupProject_CB()
ENDMENU

// RUN MENU
MENU oMenu
   MENUITEM "&Run\tF5"                 ACTION OnRun_CB()
   MENUITEM "Run &Without Debugging\tCtrl+F5" ACTION OnRunNoDebug_CB()
   MENUITEM "&Debug\tF8"               ACTION OnDebug_CB()
   SEPARATOR
   MENUITEM "Toggle &Breakpoint\tF9"   ACTION OnToggleBreakpoint_CB()
   MENUITEM "Step &Over\tF10"          ACTION OnStepOver_CB()
   MENUITEM "Step &Into\tF11"          ACTION OnStepInto_CB()
   MENUITEM "Step O&ut\tShift+F11"     ACTION OnStepOut_CB()
   MENUITEM "&Stop\tShift+F5"          ACTION OnStop_CB()
   SEPARATOR
   MENUITEM "&Breakpoints..."          ACTION OnBreakpoints_CB()
   MENUITEM "&Watch..."                ACTION OnWatch_CB()
   MENUITEM "&Call Stack"              ACTION OnCallStack_CB()
ENDMENU

// TOOLS MENU
MENU oMenu
   MENUITEM "&Options..."           ACTION OnOptions_CB()
   MENUITEM "&Editor Colors..."     ACTION OnEditorColors_CB()
   MENUITEM "&Keyboard Shortcuts..." ACTION OnKeyboardShortcuts_CB()
   SEPARATOR
   MENUITEM "&Command Line..."      ACTION OnCommandLine_CB()
   MENUITEM "External &Tools..."    ACTION OnExternalTools_CB()
ENDMENU

// WINDOW MENU (con MRU para archivos y proyectos)
MENU oMenu
   MENUITEM "&Next\tCtrl+Tab"           ACTION OnWindowNext_CB()
   MENUITEM "&Previous\tCtrl+Shift+Tab" ACTION OnWindowPrev_CB()
   MENUITEM "&Close All"                ACTION OnWindowCloseAll_CB()
   SEPARATOR
   MENUITEM "&Windows..."               ACTION OnWindowList_CB()
   SEPARATOR
   MRU oMruFiles  INI GetAppState():cIniFile SECTION "MRUFiles"  SIZE 10 ACTION OnFileRecent_CB() OF oMenu
   SEPARATOR
   MRU oMruProjects INI GetAppState():cIniFile SECTION "MRUProjects" SIZE 10 ACTION OnProjectRecent_CB() OF oMenu
ENDMENU

// HELP MENU
MENU oMenu
   MENUITEM "&Documentation"      ACTION OnHelpDoc_CB()
   MENUITEM "&Harbour Reference"  ACTION OnHelpHarbour_CB()
   MENUITEM "&FiveWin Reference"  ACTION OnHelpFiveWin_CB()
   SEPARATOR
   MENUITEM "&About " + HBIDE_NAME + "..." ACTION OnAbout_CB()
ENDMENU

// NAVIGATE MENU
MENU oMenu
   MENUITEM "&Navigate Back"    ACTION OnNavigateBack_CB()
   MENUITEM "&Navigate Forward" ACTION OnNavigateForward_CB()
ENDMENU

//----------------------------------------------------------------------------//
// MainWindow CLASS
//----------------------------------------------------------------------------//

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"

CLASS UIStudioMainWindow FROM TMDIFrame
   
   // Componentes UI
   DATA oMenuBar
   DATA oToolBar
   DATA oStatusBar
   DATA oProjectTree      // ProjectTree control (izquierda)
   DATA oEditorTabs       // EditorTabs control (centro)
   DATA oOutputPanel      // OutputPanel (abajo)
   DATA oSplitterV        // Splitter vertical (tree | editor)
   DATA oSplitterH        // Splitter horizontal (editor | output)
   
   // Estado
   DATA aOpenEditors      // Array de EditorControl abiertos
   DATA nActiveEditor     // Índice del editor activo (1-based)
   DATA lLayoutReady      // .T. cuando layout inicializado
   DATA nConfigTimerID    // Timer ID para auto-guardado de configuración
   DATA aCmdLineArgs      // Argumentos de línea de comandos pendientes
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New() 
   
   // Métodos de inicialización
   METHOD Initialize()
   METHOD CreateToolBar()
   METHOD CreateStatusBar()
   METHOD CreateLayout()
   METHOD ConnectEvents()
   
   // Event handlers - Ventana
   METHOD OnSize( nSizeType, nW, nH )
   METHOD OnSplitterVMove( nPos )
   METHOD OnSplitterHMove( nPos )
   METHOD OnClose()
   METHOD OnActivate()
   METHOD OnDeactivate()
   METHOD ProcessCmdLineArgs()
   
   // Event handlers - Menú File
   METHOD OnFileNew()
   METHOD OnFileOpen()
   METHOD OnFileRecent()
   METHOD OnFileClose()
   METHOD OnFileCloseAll()
   METHOD OnFileSave()
   METHOD OnFileSaveAs()
   METHOD OnFileSaveAll()
   METHOD OnFileExit()
   
   // Event handlers - Menú Edit
   METHOD OnEditUndo()
   METHOD OnEditRedo()
   METHOD OnEditCut()
   METHOD OnEditCopy()
   METHOD OnEditPaste()
   METHOD OnEditDelete()
   METHOD OnEditSelectAll()
   METHOD OnEditFind()
   METHOD OnEditFindNext()
   METHOD OnEditFindPrev()
   METHOD OnEditReplace()
   METHOD OnEditToggleComment()
   METHOD OnEditAutoComplete()
   
   // Event handlers - Menú Search
   METHOD OnSearchInFiles()
   METHOD OnReplaceInFiles()
   METHOD OnGoToLine()
   METHOD OnGoToDefinition()
   METHOD OnFindReferences()
   
   // Event handlers - Menú View
   METHOD OnViewProjectExplorer()
   METHOD OnViewOutputPanel()
   METHOD OnViewErrorList()
   METHOD OnViewToolbars()
   METHOD OnViewStatusBar()
   METHOD OnToggleDarkMode()
   METHOD ApplyDarkMode( lDark )
   
   // Event handlers - Menú Project
   METHOD OnProjectNew()
   METHOD OnProjectOpen()
   METHOD OnProjectRecent()
   METHOD OnProjectAddFile()
   METHOD OnProjectAddExisting()
   METHOD OnProjectRemoveFile()
   METHOD OnProjectOptions()
   METHOD OnProjectBuild()
   METHOD OnProjectRebuild()
   METHOD OnProjectClean()
   METHOD OnSetStartupProject()
   
   // Proyecto - Gestión
   METHOD NewProject()
   METHOD OpenProject( cFile )
   METHOD SaveProject()
   METHOD SaveProjectAs()
   METHOD CloseProject()
   METHOD AddFileToProject( cFile )
   METHOD RemoveFileFromProject( cFile )
   
   // Event handlers - Menú Run/Debug
   METHOD OnRun()
   METHOD OnRunNoDebug()
   METHOD OnDebug()
   METHOD OnToggleBreakpoint()
   METHOD OnStepOver()
   METHOD OnStepInto()
   METHOD OnStepOut()
   METHOD OnStop()
   METHOD OnBreakpoints()
   METHOD OnWatch()
   METHOD OnCallStack()
   
   // Event handlers - Menú Tools
   METHOD OnOptions()
   METHOD OnEditorColors()
   METHOD OnKeyboardShortcuts()
   METHOD OnCommandLine()
   METHOD OnExternalTools()
   
   // Event handlers - Menú Window
   METHOD OnWindowNext()
   METHOD OnWindowPrev()
   METHOD OnWindowCloseAll()
   METHOD OnWindowList()
   
   // Event handlers - Menú Help
   METHOD OnHelpDoc()
   METHOD OnHelpHarbour()
   METHOD OnHelpFiveWin()
   METHOD OnAbout()
   
   // Event handlers - Navegación
   METHOD OnNavigateBack()
   METHOD OnNavigateForward()
   
   // Métodos de gestión de editores (tabs)
   METHOD NewEditorTab( cFileName )
   METHOD OpenFile( cFileName )
   METHOD CloseEditorTab( nIndex )
   METHOD NextEditorTab()
   METHOD PrevEditorTab()
   METHOD OnEditorTabChange( nTab )
   METHOD OnProjectTreeSelectionChange( oTree )
   METHOD OnProjectTreeFileActivate( cFile )
   
   // Proyecto y Build
   METHOD OpenProject( cFile )
   METHOD BuildProject( lRebuild )
   METHOD OnBuildComplete( lSuccess )
   METHOD CleanProject()
   METHOD RunProject( lDebug )
   
   // Utilidades
   METHOD UpdateStatusBar()
   METHOD UpdateWindowMenu()
   
   // Métodos públicos para acceso desde otros módulos
   METHOD GetActiveEditor()
   METHOD GetProjectTree()
   METHOD GetOutputPanel()
   METHOD GetEditorTabs()

ENDCLASS

//----------------------------------------------------------------------------//
// Constructor
//----------------------------------------------------------------------------//

METHOD New() CLASS UIStudioMainWindow
   ::aOpenEditors := {}
   ::nActiveEditor := 0
   ::lLayoutReady := .F.
   ::nConfigTimerID := 0
   
   // Llamar al constructor padre TMDIFrame para crear oWndClient (MDI client con scrollbars)
   // TMDIFrame:New( nTop, nLeft, nBottom, nRight, cTitle, nStyle, oMenu, oBrush,;
   //                oIcon, nClrFore, nClrBack, lVScroll, lHScroll, nMenuInfo,;
   //                cBorder, oWnd, lPixel, cVarName, nHelpID, lUnicode, nWidth, nHeight )
   ::Super:New( 0, 0, 900, 1400, HBIDE_NAME + " " + HBIDE_VERSION,;
                nOR( WS_OVERLAPPEDWINDOW, WS_CLIPCHILDREN, WS_CLIPSIBLINGS ),;
                oMenu, NIL, NIL,;
                GetSysColor( 8 ), GetSysColor( 12 ),;  // COLOR_WINDOWTEXT=8, COLOR_APPWORKSPACE=12;
                .F., .F., NIL,;
                NIL, NIL, .F., NIL, NIL, FW_SetUnicode(), 1400, 900 )
   
RETURN Self

//----------------------------------------------------------------------------//
// Inicialización completa de la UI
//----------------------------------------------------------------------------//

METHOD Initialize() CLASS UIStudioMainWindow
   LOCAL lSuccess := .T.
   
   
   // 1. El menú ya está definido via preprocesador y asociado a la ventana
   // No necesitamos BuildMainMenu()
   
   // 2. Crear toolbar
   IF !::CreateToolBar()
      lSuccess := .F.
   
   ENDIF
   
   // 3. Crear statusbar
   IF !::CreateStatusBar()
      lSuccess := .F.
   
   ENDIF
   
   // 3. Crear layout principal (ProjectTree | EditorTabs / OutputPanel)
   IF !::CreateLayout()
      lSuccess := .F.
   
   ENDIF
   
   // Conectar eventos
   ::ConnectEvents()
   
   ::lLayoutReady := .T.
   
   // Guardar configuración inicial para probar que funciona
   GetAppState():SaveConfig()
   
RETURN lSuccess

//----------------------------------------------------------------------------//
// Crear barra de herramientas (usando TToolBar class)
//----------------------------------------------------------------------------//

METHOD CreateToolBar() CLASS UIStudioMainWindow
   LOCAL cIcoDir := GetAppState():GetFWRoot() + "\bitmaps\"
   
   // TToolBar:New( oWnd, nBtnWidth, nBtnHeight, oImageList, lTTBalloon, ... )
   // Aumentar altura de botones 10px: 33 -> 43
   ::oToolBar := TToolBar():New( Self, 33, 43 )
   
   // La toolbar ya usa estilo FLAT por defecto (ver TToolBar:Create en FiveWin)
   // No existen propiedades FLAT ni BORDERS en TToolBar
   
   // Standard - AddButton( bAction, cToolTip, cText, bWhen, cMsg )
   ::oToolBar:AddButton( {|| ::OnFileNew() }, "New File", "New", NIL, "New File (Ctrl+N)" )
   ::oToolBar:AddButton( {|| ::OnFileOpen() }, "Open File", "Open", NIL, "Open File (Ctrl+O)" )
   ::oToolBar:AddButton( {|| ::OnFileSave() }, "Save", "Save", NIL, "Save (Ctrl+S)" )
   ::oToolBar:AddButton( {|| ::OnFileSaveAll() }, "Save All", "Save All", NIL, "Save All" )
   
   ::oToolBar:AddSeparator()
   
   ::oToolBar:AddButton( {|| ::OnEditCut() }, "Cut", "Cut", NIL, "Cut (Ctrl+X)" )
   ::oToolBar:AddButton( {|| ::OnEditCopy() }, "Copy", "Copy", NIL, "Copy (Ctrl+C)" )
   ::oToolBar:AddButton( {|| ::OnEditPaste() }, "Paste", "Paste", NIL, "Paste (Ctrl+V)" )
   
   ::oToolBar:AddSeparator()
   
   ::oToolBar:AddButton( {|| ::OnEditUndo() }, "Undo", "Undo", NIL, "Undo (Ctrl+Z)" )
   ::oToolBar:AddButton( {|| ::OnEditRedo() }, "Redo", "Redo", NIL, "Redo (Ctrl+Y)" )
   
   ::oToolBar:AddSeparator()
   
   // Build
   ::oToolBar:AddButton( {|| ::OnProjectBuild() }, "Build", "Build", NIL, "Build (F7)" )
   ::oToolBar:AddButton( {|| ::OnProjectRebuild() }, "Rebuild", "Rebuild", NIL, "Rebuild" )
   ::oToolBar:AddButton( {|| ::OnProjectClean() }, "Clean", "Clean", NIL, "Clean" )
   
   ::oToolBar:AddSeparator()
   
   // Run/Debug
   ::oToolBar:AddButton( {|| ::OnRun() }, "Run", "Run", NIL, "Run (F5)" )
   ::oToolBar:AddButton( {|| ::OnDebug() }, "Debug", "Debug", NIL, "Debug (F8)" )
   ::oToolBar:AddButton( {|| ::OnStop() }, "Stop", "Stop", NIL, "Stop (Shift+F5)" )
   
   ::oToolBar:AddSeparator()
   
   // Navigation
   ::oToolBar:AddButton( {|| ::OnNavigateBack() }, "Back", "Back", NIL, "Navigate Backward" )
   ::oToolBar:AddButton( {|| ::OnNavigateForward() }, "Forward", "Forward", NIL, "Navigate Forward" )
   
RETURN .T.

METHOD CreateStatusBar() CLASS UIStudioMainWindow
   // TStatusBar:New( oWnd, cText, aWidths, aPrompts, lClock )
   // Usar SetParts para anchos y SetPrompts para textos iniciales
   LOCAL aWidths := { 200, 100, 80, 100, 80, -1 }  // -1 = resto del ancho
   LOCAL aPrompts := { "Ready", "Ln 1, Col 1", "UTF-8", "Windows (CRLF)", "Debug", "MSVC x64" }
   
   ::oStatusBar := TStatusBar():New( Self, "", aWidths, aPrompts, .F. )
   
RETURN .T.

METHOD CreateLayout() CLASS UIStudioMainWindow
   LOCAL nTreeW := GetAppState():GetTreeWidth()
   LOCAL nOutH  := GetAppState():GetOutputHeight()
   LOCAL nBarH  := 48  // Estimated toolbar height (botones 43px + bordes) (will be recalculated in OnSize)
   LOCAL nStatusH := 24
   LOCAL nWindowH := 900  // From constructor: nBottom - nTop = 900 - 0
   LOCAL nClientH := nWindowH - nBarH - nStatusH
   LOCAL nClientW := 1400  // From constructor: nRight - nLeft = 1400 - 0
   
   // Project Tree (izquierda)
   ::oProjectTree := ProjectTree():New( 0, 0, nTreeW, 100, Self, {|oSelf| ::OnProjectTreeSelectionChange( oSelf ) } )
   ::oProjectTree:bOnFileActivate := { | cFile | ::OnProjectTreeFileActivate( cFile ) }
   ::oProjectTree:Activate()
   
   // Editor Tabs (centro)
   ::oEditorTabs := EditorTabs():New( nTreeW, 0, 100, 100, Self )
   ::oEditorTabs:Activate()
   
   // Callback para sincronizar nActiveEditor cuando cambia la pestaña
   ::oEditorTabs:bOnTabChange := {|nTab| ::OnEditorTabChange( nTab ) }
   
   // Output Panel (abajo)
   ::oOutputPanel := OutputPanel():New( 0, 100, 100, nOutH, Self )
   ::oOutputPanel:Activate()
   
   // Splitter vertical: ProjectTree | EditorTabs
   // TSplitter:New( nRow, nCol, lVertical, aPrevCtrols, lAdjPrev, aHindCtrols, lAdjHind, ;
   //                bMargin1, bMargin2, oWnd, bChange, nWidth, nHeight, ... )
   ::oSplitterV := TSplitter():New( 0, nTreeW, .T., { ::oProjectTree }, .T., { ::oEditorTabs }, .T., ;
                                    {|| 0 }, {|| 0 }, Self, {|nPos| ::OnSplitterVMove( nPos ) }, ;
                                    4, 100, .F., .F. )
    ::oSplitterV:Activate()
    
    // Splitter horizontal: EditorTabs | OutputPanel
    // lVertical = .F. para horizontal
    ::oSplitterH := TSplitter():New( nClientH - nOutH, 0, .F., { ::oEditorTabs }, .T., { ::oOutputPanel }, .T., ;
                                    {|| 0 }, {|| 0 }, Self, {|nPos| ::OnSplitterHMove( nPos ) }, ;
                                    100, 4, .F., .F. )
    ::oSplitterH:Activate()
    
    // Los splitters no tienen propiedades HORIZONTAL, MINSIZE, MAXSIZE
    // La orientación se define con lVertical (.T. = vertical, .F. = horizontal)
    // Los límites se manejan via bFirstMargin/bLastMargin si es necesario
    
    // Conectar eventos de splitter
    ::oSplitterV:bChange := {|nPos| ::OnSplitterVMove( ::oSplitterV:nFirst ) }
    ::oSplitterH:bChange := {|nPos| ::OnSplitterHMove( ::oSplitterH:nFirst ) }
    
RETURN .T.

METHOD ConnectEvents() CLASS UIStudioMainWindow



   // FiveWin x64 events:
   // bResized: receives (nSizeType, nWidth, nHeight) - SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3
   // bValid: called before close, return .T. to allow or .F. to cancel
   // bLostFocus: no params - window deactivation (save config here as fallback)
   // bGotFocus: no params - window activation
   ::bResized := {|nSizeType, nWidth, nHeight| ::OnSize( nSizeType, nWidth, nHeight ) }

   // ENDIF

   ::bValid := {|oSelf| 
       ::OnClose() 
    }

   // ENDIF

   // ::bLostFocus := {|| ::OnLostFocus() }  // Deshabilitado para evitar recursión

   // ENDIF

   ::bGotFocus := {|| ::OnActivate() }

   // ENDIF

   // ENDIF
RETURN NIL
//----------------------------------------------------------------------------//
// Event handlers - Ventana
//----------------------------------------------------------------------------//

METHOD OnSize( nSizeType, nW, nH ) CLASS UIStudioMainWindow
   LOCAL nBarH := 0
   LOCAL nStatusH := 24
   LOCAL nClientW, nClientH
   LOCAL nTreeW := ::oProjectTree:nRight - ::oProjectTree:nLeft
   LOCAL nOutH := ::oOutputPanel:nBottom - ::oOutputPanel:nTop
   LOCAL nSplitterV := ::oSplitterV:nLeft
   LOCAL nSplitterH := ::oSplitterH:nTop
   
   IF ::oToolBar:hWnd != 0
      nBarH := ::oToolBar:nBottom - ::oToolBar:nTop
   ENDIF
   
   ::oToolBar:SetPos( 0, 0, nW, nBarH )
   
   nClientW := nW
   nClientH := nH - nBarH - 24
   
   ::oProjectTree:SetPos( 0, 0, nSplitterV, nClientH - nOutH - 4 )
   ::oSplitterV:SetPos( nSplitterV, 0, 4, nClientH )
   ::oEditorTabs:SetPos( nSplitterV + 4, 0, nClientW - nSplitterV - 4, nClientH - nOutH - 4 )
   ::oSplitterH:SetPos( 0, nClientH - nOutH, nClientW, 4 )
   ::oOutputPanel:SetPos( 0, nClientH - nOutH + 4, nClientW, nOutH )
   ::oStatusBar:SetPos( 0, nH - 24, nW, 24 )
   
   IF ::nActiveEditor > 0 .and. ::nActiveEditor <= Len( ::aOpenEditors )
      ::aOpenEditors[ ::nActiveEditor ]:OnResize()
   ENDIF
   
RETURN NIL

METHOD OnSplitterVMove( nPos ) CLASS UIStudioMainWindow
   GetAppState():SetTreeWidth( ::oSplitterV:nFirst )
   ::OnSize( 0, ::nRight - ::nLeft, ::nBottom - ::nTop )
RETURN NIL

METHOD OnSplitterHMove( nPos ) CLASS UIStudioMainWindow
   LOCAL nClientH := ( ::nBottom - ::nTop ) - 24 - ( ::oToolBar:nBottom - ::oToolBar:nTop )
   GetAppState():SetOutputHeight( nClientH - ::oSplitterH:nFirst - 4 )
   ::OnSize( 0, ::nRight - ::nLeft, ::nBottom - ::nTop )
RETURN NIL

METHOD OnClose() CLASS UIStudioMainWindow
   LOCAL i
   
   FOR i := 1 TO Len( ::aOpenEditors )
      IF ::aOpenEditors[i]:IsModified()
         IF !MsgYesNo( "Hay archivos sin guardar. ¿Salir de todos modos?", HBIDE_NAME )
            RETURN .F.
         ENDIF
         EXIT
      ENDIF
   NEXT
   
   // Guardar configuración al cerrar
   GetAppState():SaveConfig()
   
RETURN .T.

METHOD OnActivate() CLASS UIStudioMainWindow
   LOCAL hTest
   
   ::UpdateStatusBar()
   
   // Debug: check hWnd
   
   IF hTest >= 0
      FWrite( hTest, "OnActivate: hWnd=" + Str(Self:hWnd) + " nConfigTimerID=" + Str(::nConfigTimerID) + " aCmdLineArgs=" + Str(Len(::aCmdLineArgs)) + " at " + Time() + CRLF )
      FClose( hTest )
   ENDIF
   
   ::UpdateStatusBar()
   
   // Crear timer para auto-guardado de configuración (solo la primera vez)
   IF ::nConfigTimerID == 0
      ::nConfigTimerID := SetTimer( Self:hWnd, 9999, 30000, 0 )
      
      // Debug: check SetTimer result
      
      IF hTest >= 0
         FWrite( hTest, "SetTimer result=" + Str(::nConfigTimerID) + " hWnd=" + Str(Self:hWnd) + " at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      IF ::nConfigTimerID != 0
         
         IF hTest >= 0
            FWrite( hTest, "Timer created in OnActivate with ID=" + Str(::nConfigTimerID) + " at " + Time() + CRLF )
            FClose( hTest )
         ENDIF
      ENDIF
   ENDIF
   
   // Procesar argumentos de línea de comandos (solo la primera vez que se activa la ventana)
   IF !Empty( ::aCmdLineArgs )
      // Debug: before ProcessCmdLineArgs
      
      IF hTest >= 0
         FWrite( hTest, "OnActivate: calling ProcessCmdLineArgs at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
      
      ::ProcessCmdLineArgs()
      ::aCmdLineArgs := {}
      
      // Debug: after ProcessCmdLineArgs
      
      IF hTest >= 0
         FWrite( hTest, "OnActivate: after ProcessCmdLineArgs at " + Time() + CRLF )
         FClose( hTest )
      ENDIF
   ENDIF
RETURN NIL

METHOD OnLostFocus() CLASS UIStudioMainWindow
   // Guardar configuración al perder foco (fallback si OnClose no se ejecuta)
   GetAppState():SaveConfig()
RETURN NIL

METHOD OnDeactivate() CLASS UIStudioMainWindow
RETURN NIL

//----------------------------------------------------------------------------//
// Procesar argumentos de línea de comandos guardados
//----------------------------------------------------------------------------//

METHOD ProcessCmdLineArgs() CLASS UIStudioMainWindow
   LOCAL i, cFile
   
   
   FOR i := 1 TO Len( ::aCmdLineArgs )
      cFile := ::aCmdLineArgs[ i ]
      
      
      IF File( cFile )
         ::OpenFile( cFile )
   NEXT
   
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú File
//----------------------------------------------------------------------------//

METHOD OnFileNew() CLASS UIStudioMainWindow
   ::NewEditorTab( "" )
RETURN NIL

METHOD OnFileOpen() CLASS UIStudioMainWindow
   LOCAL cFile := cGetFile( "Harbour Files (*.prg,*.ch,*.hbp,*.uip)|*.prg;*.ch;*.hbp;*.uip|All Files (*.*)|*.*", "Open File" )
   IF !Empty( cFile )
      ::OpenFile( cFile )
RETURN NIL

METHOD OnFileRecent() CLASS UIStudioMainWindow
   LOCAL aMRU := GetAppState():GetMRUFiles()
   LOCAL cFile
   
   IF Empty( aMRU )
      MsgInfo( "No hay archivos recientes", HBIDE_NAME )
      RETURN NIL
   
   // Por ahora abrir el más reciente
   cFile := aMRU[ Len( aMRU ) ]
   IF File( cFile )
      ::OpenFile( cFile )
RETURN NIL

METHOD OnFileClose() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::CloseEditorTab( ::nActiveEditor )
RETURN NIL

METHOD OnFileCloseAll() CLASS UIStudioMainWindow
   LOCAL i
   FOR i := Len( ::aOpenEditors ) TO 1 STEP -1
      ::CloseEditorTab( i )
   NEXT
RETURN NIL

METHOD OnFileSave() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Save()
RETURN NIL

METHOD OnFileSaveAs() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:SaveAs()
RETURN NIL

METHOD OnFileSaveAll() CLASS UIStudioMainWindow
   LOCAL i
   FOR i := 1 TO Len( ::aOpenEditors )
      IF ::aOpenEditors[i]:IsModified()
         ::aOpenEditors[i]:Save()
   NEXT
RETURN NIL

METHOD OnFileExit() CLASS UIStudioMainWindow
   ::Close()
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Edit
//----------------------------------------------------------------------------//

METHOD OnEditUndo() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Undo()
RETURN NIL

METHOD OnEditRedo() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Redo()
RETURN NIL

METHOD OnEditCut() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Cut()
RETURN NIL

METHOD OnEditCopy() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Copy()
RETURN NIL

METHOD OnEditPaste() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Paste()
RETURN NIL

METHOD OnEditDelete() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:Clear()
RETURN NIL

METHOD OnEditSelectAll() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:SelectAll()
RETURN NIL

METHOD OnEditFind() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:ShowFindDialog()
RETURN NIL

METHOD OnEditFindNext() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:FindNext()
RETURN NIL

METHOD OnEditFindPrev() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:FindPrev()
RETURN NIL

METHOD OnEditReplace() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:ShowReplaceDialog()
RETURN NIL

METHOD OnEditToggleComment() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:ToggleComment()
RETURN NIL

METHOD OnEditAutoComplete() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:TriggerAutoComplete()
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Search
//----------------------------------------------------------------------------//

METHOD OnSearchInFiles() CLASS UIStudioMainWindow
   MsgInfo( "Buscar en archivos - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnReplaceInFiles() CLASS UIStudioMainWindow
   MsgInfo( "Reemplazar en archivos - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnGoToLine() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:ShowGoToLineDialog()
RETURN NIL

METHOD OnGoToDefinition() CLASS UIStudioMainWindow
   MsgInfo( "Ir a definición - Requiere LSP/Parser", HBIDE_NAME )
RETURN NIL

METHOD OnFindReferences() CLASS UIStudioMainWindow
   MsgInfo( "Buscar referencias - Requiere LSP/Parser", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú View
//----------------------------------------------------------------------------//

METHOD OnViewProjectExplorer() CLASS UIStudioMainWindow
   ::oProjectTree:ToggleVisible()
RETURN NIL

METHOD OnViewOutputPanel() CLASS UIStudioMainWindow
   ::oOutputPanel:ToggleVisible()
RETURN NIL

METHOD OnViewErrorList() CLASS UIStudioMainWindow
   ::oOutputPanel:ShowErrorList()
RETURN NIL

METHOD OnViewToolbars() CLASS UIStudioMainWindow
   MsgInfo( "Configurar toolbars - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnViewStatusBar() CLASS UIStudioMainWindow
   ::oStatusBar:ToggleVisible()
RETURN NIL

METHOD OnToggleDarkMode() CLASS UIStudioMainWindow
   GetAppState():SetDarkMode( !GetAppState():IsDarkMode() )
   ::ApplyDarkMode( GetAppState():IsDarkMode() )
RETURN NIL

METHOD ApplyDarkMode( lDark ) CLASS UIStudioMainWindow
   MsgInfo( "Dark mode toggle - Por implementar completamente", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Project
//----------------------------------------------------------------------------//

METHOD OnProjectNew() CLASS UIStudioMainWindow
   ::NewProject()
RETURN NIL

METHOD OnProjectOpen() CLASS UIStudioMainWindow
   LOCAL cFile := cGetFile( "UIStudio Project (*.uip)|*.uip|Harbour Project (*.hbp)|*.hbp|All Files (*.*)|*.*", "Open Project" )
   IF !Empty( cFile )
      ::OpenProject( cFile )
RETURN NIL

METHOD OnProjectRecent() CLASS UIStudioMainWindow
   LOCAL aMRU := GetAppState():GetMRUProjects()
   LOCAL cFile
   
   IF Empty( aMRU )
      MsgInfo( "No hay proyectos recientes", HBIDE_NAME )
      RETURN NIL
   
   cFile := aMRU[ Len( aMRU ) ]
   IF File( cFile )
      ::OpenProject( cFile )
RETURN NIL

METHOD OnProjectAddFile() CLASS UIStudioMainWindow
   LOCAL cFile := cGetFile( "Harbour Files (*.prg,*.ch,*.hbp,*.uip)|*.prg;*.ch;*.hbp;*.uip|All Files (*.*)|*.*", "Add File to Project" )
   IF !Empty( cFile )
      ::AddFileToProject( cFile )
RETURN NIL

METHOD OnProjectAddExisting() CLASS UIStudioMainWindow
   LOCAL cFile := cGetFile( "All Files (*.*)|*.*", "Add Existing File to Project" )
   IF !Empty( cFile )
      ::AddFileToProject( cFile )
RETURN NIL

METHOD OnProjectRemoveFile() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::RemoveFileFromProject( ::aOpenEditors[ ::nActiveEditor ]:cFileName )
RETURN NIL

METHOD OnProjectOptions() CLASS UIStudioMainWindow
   MsgInfo( "Opciones del proyecto - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnProjectBuild() CLASS UIStudioMainWindow
   ::BuildProject( .F. )
RETURN NIL

METHOD OnProjectRebuild() CLASS UIStudioMainWindow
   ::BuildProject( .T. )
RETURN NIL

METHOD OnProjectClean() CLASS UIStudioMainWindow
   ::CleanProject()
RETURN NIL

METHOD OnSetStartupProject() CLASS UIStudioMainWindow
   MsgInfo( "Establecer proyecto de inicio - Por implementar", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Run/Debug
//----------------------------------------------------------------------------//

METHOD OnRun() CLASS UIStudioMainWindow
   ::RunProject( .F. )
RETURN NIL

METHOD OnRunNoDebug() CLASS UIStudioMainWindow
   ::RunProject( .F. )
RETURN NIL

METHOD OnDebug() CLASS UIStudioMainWindow
   ::RunProject( .T. )
RETURN NIL

METHOD OnToggleBreakpoint() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0
      ::aOpenEditors[ ::nActiveEditor ]:ToggleBreakpoint()
RETURN NIL

METHOD OnStepOver() CLASS UIStudioMainWindow
   MsgInfo( "Step Over - Requiere debugger", HBIDE_NAME )
RETURN NIL

METHOD OnStepInto() CLASS UIStudioMainWindow
   MsgInfo( "Step Into - Requiere debugger", HBIDE_NAME )
RETURN NIL

METHOD OnStepOut() CLASS UIStudioMainWindow
   MsgInfo( "Step Out - Requiere debugger", HBIDE_NAME )
RETURN NIL

METHOD OnStop() CLASS UIStudioMainWindow
   MsgInfo( "Stop - Requiere debugger", HBIDE_NAME )
RETURN NIL

METHOD OnBreakpoints() CLASS UIStudioMainWindow
   MsgInfo( "Breakpoints - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnWatch() CLASS UIStudioMainWindow
   MsgInfo( "Watch - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnCallStack() CLASS UIStudioMainWindow
   MsgInfo( "Call Stack - Por implementar", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Tools
//----------------------------------------------------------------------------//

METHOD OnOptions() CLASS UIStudioMainWindow
   MsgInfo( "Opciones - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnEditorColors() CLASS UIStudioMainWindow
   MsgInfo( "Colores del editor - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnKeyboardShortcuts() CLASS UIStudioMainWindow
   MsgInfo( "Atajos de teclado - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnCommandLine() CLASS UIStudioMainWindow
   MsgInfo( "Línea de comandos - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnExternalTools() CLASS UIStudioMainWindow
   MsgInfo( "Herramientas externas - Por implementar", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Window
//----------------------------------------------------------------------------//

METHOD OnWindowNext() CLASS UIStudioMainWindow
   ::NextEditorTab()
RETURN NIL

METHOD OnWindowPrev() CLASS UIStudioMainWindow
   ::PrevEditorTab()
RETURN NIL

METHOD OnWindowCloseAll() CLASS UIStudioMainWindow
   ::OnFileCloseAll()
RETURN NIL

METHOD OnWindowList() CLASS UIStudioMainWindow
   MsgInfo( "Lista de ventanas - Por implementar", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Menú Help
//----------------------------------------------------------------------------//

METHOD OnHelpDoc() CLASS UIStudioMainWindow
   hb_Run( "https://github.com/harbour/core/wiki" )
RETURN NIL

METHOD OnHelpHarbour() CLASS UIStudioMainWindow
   hb_Run( "https://harbour.github.io/doc/" )
RETURN NIL

METHOD OnHelpFiveWin() CLASS UIStudioMainWindow
   hb_Run( "https://www.fivetechsoft.com/english/products/fwh.htm" )
RETURN NIL

METHOD OnAbout() CLASS UIStudioMainWindow
   MsgInfo( HBIDE_NAME + " " + HBIDE_VERSION + CRLF + ;
            HBIDE_COPYRIGHT + CRLF + CRLF + ;
            "IDE para Harbour y FiveWin 64-bit" + CRLF + ;
            "Basado en FiveWin + Scintilla", HBIDE_NAME + " - Acerca de" )
RETURN NIL

//----------------------------------------------------------------------------//
// Event handlers - Navegación
//----------------------------------------------------------------------------//

METHOD OnNavigateBack() CLASS UIStudioMainWindow
   MsgInfo( "Navegar atrás - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD OnNavigateForward() CLASS UIStudioMainWindow
   MsgInfo( "Navegar adelante - Por implementar", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Métodos de gestión de editores (tabs)
//----------------------------------------------------------------------------//

METHOD NewEditorTab( cFileName ) CLASS UIStudioMainWindow
   LOCAL oEditor := EditorControl():New( ::oEditorTabs )
   LOCAL nTab := ::oEditorTabs:AddTab( oEditor, IIf(Empty(cFileName),"Untitled.prg",cFileName), cFileName )
   LOCAL lConfigResult
   
   
   AAdd( ::aOpenEditors, oEditor )
   ::nActiveEditor := Len( ::aOpenEditors )
   // ::oEditorTabs:SetActiveTab( nTab )  // AddTab already activates the tab
   
   
   // Configurar editor
   lConfigResult := oEditor:Configure( GetAppState() )
   
   
   IF !Empty( cFileName )
      ENDIF
      
      oEditor:OpenFile( cFileName )
      
      
      GetAppState():AddMRUFile( cFileName )
   
   ::UpdateWindowMenu()
RETURN oEditor

METHOD OpenFile( cFileName ) CLASS UIStudioMainWindow
   LOCAL i, oEditor
   
   FOR i := 1 TO Len( ::aOpenEditors )
      IF Upper( ::aOpenEditors[i]:cFileName ) == Upper( cFileName )
         ::oEditorTabs:SetActiveTab( i )
         ::aOpenEditors[i]:SetFocus()
         RETURN ::aOpenEditors[i]
   NEXT
   
   RETURN ::NewEditorTab( cFileName )

METHOD CloseEditorTab( nIndex ) CLASS UIStudioMainWindow
   LOCAL oEditor, nChoice
   
   IF nIndex < 1 .or. nIndex > Len( ::aOpenEditors )
      RETURN .F.
   
   oEditor := ::aOpenEditors[ nIndex ]
   
   IF oEditor:IsModified()
      nChoice := MsgYesNoCancel( "¿Guardar cambios en " + oEditor:GetTabTitle() + "?", HBIDE_NAME )
      IF nChoice == 0
         RETURN .F.
      ELSEIF nChoice == 1
         IF !oEditor:Save()
            RETURN .F.
   
   // EditorTabs.RemoveTab maneja el ajuste del tab activo internamente
   ::oEditorTabs:RemoveTab( nIndex )
   ADel( ::aOpenEditors, nIndex )
   
   // Sincronizar nActiveEditor con EditorTabs
   ::nActiveEditor := ::oEditorTabs:nActiveTab
   
   IF Len( ::aOpenEditors ) > 0
      ::aOpenEditors[ ::nActiveEditor ]:SetFocus()
   ELSE
      ::nActiveEditor := 0
   
   ::UpdateWindowMenu()
RETURN .T.

METHOD NextEditorTab() CLASS UIStudioMainWindow
   LOCAL nNext
   
   IF Len( ::aOpenEditors ) > 1
      nNext := ::oEditorTabs:nActiveTab + 1
      IF nNext > Len( ::aOpenEditors )
         nNext := 1
      ::oEditorTabs:SetActiveTab( nNext )
RETURN NIL

METHOD PrevEditorTab() CLASS UIStudioMainWindow
   LOCAL nPrev
   
   IF Len( ::aOpenEditors ) > 1
      nPrev := ::oEditorTabs:nActiveTab - 1
      IF nPrev < 1
         nPrev := Len( ::aOpenEditors )
      ::oEditorTabs:SetActiveTab( nPrev )
RETURN NIL

//----------------------------------------------------------------------------//
// Callback de cambio de pestaña (sincroniza con EditorTabs)
//----------------------------------------------------------------------------//

METHOD OnEditorTabChange( nTab ) CLASS UIStudioMainWindow
   ::nActiveEditor := nTab
   // Actualizar statusbar
   ::UpdateStatusBar()
RETURN NIL

//----------------------------------------------------------------------------//
// Callbacks de ProjectTree
//----------------------------------------------------------------------------//

METHOD OnProjectTreeSelectionChange( oTree ) CLASS UIStudioMainWindow
   // Callback cuando cambia la selección en el árbol
   // Se puede usar para actualizar statusbar, etc.
   LOCAL oItem := oTree:GetSelected()
   
   IF oItem != NIL
      // Actualizar statusbar con info del item
      ::UpdateStatusBar()
RETURN NIL

METHOD OnProjectTreeFileActivate( cFile ) CLASS UIStudioMainWindow
   // Callback al hacer doble-click en un archivo en el árbol
   IF File( cFile )
      ::OpenFile( cFile )
RETURN NIL

//----------------------------------------------------------------------------//
// Proyecto y Build
//----------------------------------------------------------------------------//

METHOD OpenProject( cFile ) CLASS UIStudioMainWindow
   LOCAL oLoader := ProjectLoader():New()
   LOCAL oProject
   
   // Determinar tipo de archivo
   LOCAL cExt := Upper( GetFileExt( cFile ) )
   
   IF cExt == "UIP"
      oProject := ProjectLoader():LoadUIP( cFile )
   ELSEIF cExt == "HBP"
      oProject := ProjectLoader():LoadHBP( cFile )
   ELSE
      MsgStop( "Formato de proyecto no soportado: " + cExt, HBIDE_NAME )
      RETURN NIL
   
   IF oProject == NIL
      MsgStop( "Error cargando proyecto: " + ProjectLoader():GetLastError(), HBIDE_NAME )
      RETURN NIL
   
   // Cerrar proyecto actual si hay uno
   ::CloseProject()
   
   // Cargar proyecto en ProjectTree
   ::oProjectTree:LoadProject( oProject )
   
   // Guardar en AppState
   GetAppState():oProject := oProject
   GetAppState():AddMRUProject( cFile )
   
   // Actualizar UI
   ::SetTitle( oProject:GetName() )
   
RETURN oProject

//----------------------------------------------------------------------------//
// Nuevo proyecto
//----------------------------------------------------------------------------//

METHOD NewProject() CLASS UIStudioMainWindow
   LOCAL cDir := cGetFile( "Carpeta del proyecto", "Nuevo Proyecto", , .T. )
   LOCAL cName
   LOCAL oProject
   
   IF Empty( cDir )
      RETURN NIL
   
   // Pedir nombre del proyecto
   cName := ::InputDialog( "Nombre del proyecto:", "Nuevo Proyecto", GetFileName( cDir ) )
   IF Empty( cName )
      RETURN NIL
   
   // Crear proyecto
   oProject := Project():New( cDir, cName )
   
   // Cerrar proyecto actual si hay uno
   ::CloseProject()
   
   // Cargar proyecto en ProjectTree
   ::oProjectTree:LoadProject( oProject )
   
   // Guardar en AppState
   GetAppState():oProject := oProject
   
   // Actualizar UI
   ::SetTitle( oProject:GetName() )
   
RETURN oProject

//----------------------------------------------------------------------------//
// Guardar proyecto
//----------------------------------------------------------------------------//

METHOD SaveProject() CLASS UIStudioMainWindow
   LOCAL oProject := GetAppState():oProject
   
   IF oProject == NIL
      RETURN ::SaveProjectAs()
   
   IF !oProject:Save()
      MsgStop( "Error guardando proyecto", HBIDE_NAME )
      RETURN .F.
   
   MsgInfo( "Proyecto guardado: " + oProject:cFileName, HBIDE_NAME )
RETURN .T.

METHOD SaveProjectAs() CLASS UIStudioMainWindow
   LOCAL oProject := GetAppState():oProject
   LOCAL cFile := cGetFile( "UIStudio Project (*.uip)|*.uip", "Guardar Proyecto Como" )
   
   IF Empty( cFile )
      RETURN .F.
   
   IF oProject == NIL
      RETURN .F.
   
   IF !oProject:SaveAs( cFile )
      MsgStop( "Error guardando proyecto: " + cFile, HBIDE_NAME )
      RETURN .F.
   
   GetAppState():AddMRUProject( cFile )
   MsgInfo( "Proyecto guardado como: " + cFile, HBIDE_NAME )
RETURN .T.

//----------------------------------------------------------------------------//
// Cerrar proyecto
//----------------------------------------------------------------------------//

METHOD CloseProject() CLASS UIStudioMainWindow
   LOCAL oProject := GetAppState():oProject
   LOCAL i, nChoice
   
   IF oProject == NIL
      RETURN .T.
   
   // Verificar si hay archivos modificados
   FOR i := 1 TO Len( ::aOpenEditors )
      IF ::aOpenEditors[ i ]:IsModified()
         nChoice := MsgYesNoCancel( "Hay archivos sin guardar. ¿Guardar antes de cerrar?", HBIDE_NAME )
         IF nChoice == 0
            RETURN .F.
         ELSEIF nChoice == 1
            ::OnFileSaveAll()
         EXIT
   NEXT
   
   // Cerrar todos los editores
   ::OnFileCloseAll()
   
   // Limpiar ProjectTree
   ::oProjectTree:LoadProject( NIL )
   
   // Limpiar AppState
   GetAppState():oProject := NIL
   
   // Actualizar UI
   ::SetTitle( HBIDE_NAME )
   
RETURN .T.

//----------------------------------------------------------------------------//
// Agregar archivo al proyecto
//----------------------------------------------------------------------------//

METHOD AddFileToProject( cFile ) CLASS UIStudioMainWindow
   LOCAL oProject := GetAppState():oProject
   
   IF oProject == NIL
      MsgStop( "No hay proyecto abierto", HBIDE_NAME )
      RETURN .F.
   
   // Verificar si ya está en el proyecto
   IF oProject:HasFile( cFile )
      MsgInfo( "El archivo ya está en el proyecto", HBIDE_NAME )
      RETURN .T.
   
   // Verificar que el archivo existe
   IF !File( cFile )
      MsgStop( "El archivo no existe: " + cFile, HBIDE_NAME )
      RETURN .F.
   
   // Agregar al proyecto
   oProject:AddFile( cFile )
   
   // Actualizar ProjectTree
   ::oProjectTree:LoadProject( GetAppState():oProject )
   
   MsgInfo( "Archivo agregado al proyecto: " + GetFileName( cFile ), HBIDE_NAME )
RETURN .T.

//----------------------------------------------------------------------------//
// Quitar archivo del proyecto
//----------------------------------------------------------------------------//

METHOD RemoveFileFromProject( cFile ) CLASS UIStudioMainWindow
   LOCAL oProject := GetAppState():oProject
   LOCAL i
   
   IF oProject == NIL
      MsgStop( "No hay proyecto abierto", HBIDE_NAME )
      RETURN .F.
   
   // Verificar si está en el proyecto
   IF !oProject:HasFile( cFile )
      MsgInfo( "El archivo no está en el proyecto", HBIDE_NAME )
      RETURN .T.
   
   // Si está abierto, cerrar editor
   FOR i := 1 TO Len( ::aOpenEditors )
      IF Upper( ::aOpenEditors[ i ]:cFileName ) == Upper( cFile )
         ::CloseEditorTab( i )
         EXIT
   NEXT
   
   // Quitar del proyecto
   oProject:RemoveFile( cFile )
   
   // Actualizar ProjectTree
   ::oProjectTree:LoadProject( GetAppState():oProject )
   
   MsgInfo( "Archivo quitado del proyecto: " + GetFileName( cFile ), HBIDE_NAME )
RETURN .T.

METHOD BuildProject( lRebuild ) CLASS UIStudioMainWindow
   LOCAL oBuild := BuildEngine():New( GetAppState():oProject, GetAppState():GetDefaultProfile() )
   
   ::oOutputPanel:Clear()
   ::oOutputPanel:AddLine( "=== Building " + If(lRebuild,"Rebuild","Build") + " ===", HBIDE_MSG_BUILD )
   
   oBuild:bOnOutput := {|cLine| ::oOutputPanel:AddLine( cLine, HBIDE_MSG_BUILD ) }
   oBuild:bOnComplete := {|lSuccess| ::OnBuildComplete( lSuccess ) }
   
   IF lRebuild
      oBuild:RunRebuild()
   ELSE
      oBuild:Run()
RETURN NIL

METHOD OnBuildComplete( lSuccess ) CLASS UIStudioMainWindow
   IF lSuccess
      ::oOutputPanel:AddLine( "=== Build succeeded ===", HBIDE_MSG_INFO )
      ::oStatusBar:PANELS[1] := "Build succeeded"
   ELSE
      ::oOutputPanel:AddLine( "=== Build failed ===", HBIDE_MSG_ERROR )
      ::oStatusBar:PANELS[1] := "Build failed"
      ::oOutputPanel:ShowErrorList()
RETURN NIL

METHOD CleanProject() CLASS UIStudioMainWindow
   MsgInfo( "Clean project - Por implementar", HBIDE_NAME )
RETURN NIL

METHOD RunProject( lDebug ) CLASS UIStudioMainWindow
   MsgInfo( "Run project - Por implementar (requiere build exitoso)", HBIDE_NAME )
RETURN NIL

//----------------------------------------------------------------------------//
// Utilidades
//----------------------------------------------------------------------------//

METHOD UpdateStatusBar() CLASS UIStudioMainWindow
   LOCAL oEditor
   
   IF ::nActiveEditor > 0 .and. ::nActiveEditor <= Len( ::aOpenEditors )
      oEditor := ::aOpenEditors[ ::nActiveEditor ]
      ::oStatusBar:SetPartText( 2, "Ln " + Str( oEditor:GetCurrentLine() ) + ", Col " + Str( oEditor:GetCurrentColumn() ) )
      ::oStatusBar:SetPartText( 3, oEditor:GetEncoding() )
      ::oStatusBar:SetPartText( 4, oEditor:GetEOLMode() )
   
   ::oStatusBar:SetPartText( 5, GetAppState():GetDefaultProfile() )
   ::oStatusBar:SetPartText( 6, Upper( GetAppState():GetDefaultCompiler() ) + " " + Upper( GetAppState():GetDefaultArch() ) )
RETURN NIL

METHOD UpdateWindowMenu() CLASS UIStudioMainWindow
RETURN NIL

//----------------------------------------------------------------------------//
// Métodos públicos para acceso desde otros módulos
//----------------------------------------------------------------------------//

METHOD GetActiveEditor() CLASS UIStudioMainWindow
   IF ::nActiveEditor > 0 .and. ::nActiveEditor <= Len( ::aOpenEditors )
      RETURN ::aOpenEditors[ ::nActiveEditor ]
RETURN NIL

METHOD GetProjectTree() CLASS UIStudioMainWindow
RETURN ::oProjectTree

METHOD GetOutputPanel() CLASS UIStudioMainWindow
RETURN ::oOutputPanel

METHOD GetEditorTabs() CLASS UIStudioMainWindow
RETURN ::oEditorTabs













