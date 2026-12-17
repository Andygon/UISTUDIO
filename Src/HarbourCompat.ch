// HarbourCompat.ch
// Declaraciones de constantes y macros de compatibilidad Harbour
// Las implementaciones de funciones están en HarbourCompatImpl.prg

//----------------------------------------------------------------------------//
// Constantes para INI sections (usadas por AppState)
//----------------------------------------------------------------------------//

#ifndef HBIDE_INI_SECTION_PATHS
#define HBIDE_INI_SECTION_PATHS       "Paths"
#endif

#ifndef HBIDE_INI_SECTION_EDITOR
#define HBIDE_INI_SECTION_EDITOR      "Editor"
#endif

#ifndef HBIDE_INI_SECTION_BUILD
#define HBIDE_INI_SECTION_BUILD       "Build"
#endif

#ifndef HBIDE_INI_SECTION_MAIN
#define HBIDE_INI_SECTION_MAIN        "Main"
#endif

#ifndef HBIDE_INI_SECTION_LAYOUT
#define HBIDE_INI_SECTION_LAYOUT      "Layout"
#endif

//----------------------------------------------------------------------------//
// Constantes para editor
//----------------------------------------------------------------------------//

#ifndef HBIDE_EDITOR_DARKMODE
#define HBIDE_EDITOR_DARKMODE         .T.
#endif

#ifndef HBIDE_EDITOR_FONT
#define HBIDE_EDITOR_FONT             "Consolas"
#endif

#ifndef HBIDE_EDITOR_FONTSIZE
#define HBIDE_EDITOR_FONTSIZE         10
#endif

#ifndef HBIDE_EDITOR_LINE_NUMBERS
#define HBIDE_EDITOR_LINE_NUMBERS     .T.
#endif

#ifndef HBIDE_EDITOR_FOLDING
#define HBIDE_EDITOR_FOLDING          .T.
#endif

#ifndef HBIDE_EDITOR_AUTOCOMPLETE
#define HBIDE_EDITOR_AUTOCOMPLETE     .T.
#endif

#ifndef HBIDE_EDITOR_CALLTIPS
#define HBIDE_EDITOR_CALLTIPS         .T.
#endif

#ifndef HBIDE_EDITOR_TAB_SIZE
#define HBIDE_EDITOR_TAB_SIZE         4
#endif

#ifndef HBIDE_EDITOR_USE_TABS
#define HBIDE_EDITOR_USE_TABS         .F.
#endif

//----------------------------------------------------------------------------//
// Constantes para build
//----------------------------------------------------------------------------//

#ifndef HBIDE_COMP_MSVC
#define HBIDE_COMP_MSVC               "msvc"
#endif

#ifndef HBIDE_COMP_BCC
#define HBIDE_COMP_BCC                "bcc"
#endif

#ifndef HBIDE_COMP_CLANG
#define HBIDE_COMP_CLANG              "clang"
#endif

#ifndef HBIDE_ARCH_X64
#define HBIDE_ARCH_X64                "x64"
#endif

#ifndef HBIDE_ARCH_X86
#define HBIDE_ARCH_X84                "x86"
#endif

#ifndef HBIDE_PROFILE_DEBUG
#define HBIDE_PROFILE_DEBUG           "Debug"
#endif

#ifndef HBIDE_PROFILE_RELEASE
#define HBIDE_PROFILE_RELEASE         "Release"
#endif

#ifndef HBIDE_PROFILE_PROFILE
#define HBIDE_PROFILE_PROFILE         "Profile"
#endif

//----------------------------------------------------------------------------//
// Constantes para layout
//----------------------------------------------------------------------------//

#ifndef HBIDE_DEFAULT_WIDTH
#define HBIDE_DEFAULT_WIDTH           1200
#endif

#ifndef HBIDE_DEFAULT_HEIGHT
#define HBIDE_DEFAULT_HEIGHT          800
#endif

#ifndef HBIDE_TREE_WIDTH
#define HBIDE_TREE_WIDTH              250
#endif

#ifndef HBIDE_OUTPUT_HEIGHT
#define HBIDE_OUTPUT_HEIGHT           200
#endif

#ifndef HBIDE_MAX_MRU
#define HBIDE_MAX_MRU                 10
#endif

//----------------------------------------------------------------------------//
// Macros para verificación de archivos/directorios
//----------------------------------------------------------------------------//

#define HBIDE_FILE_EXISTS( cFile )    File( cFile )
#define HBIDE_DIR_EXISTS( cDir )      MyDirExists( cDir )

//----------------------------------------------------------------------------//
// Tipos de mensajes para OutputPanel
//----------------------------------------------------------------------------//

#ifndef HBIDE_MSG_BUILD
#define HBIDE_MSG_BUILD               1
#endif

#ifndef HBIDE_MSG_DEBUG
#define HBIDE_MSG_DEBUG               2
#endif

#ifndef HBIDE_MSG_ERROR
#define HBIDE_MSG_ERROR               3
#endif

#ifndef HBIDE_MSG_WARNING
#define HBIDE_MSG_WARNING             4
#endif

#ifndef HBIDE_MSG_INFO
#define HBIDE_MSG_INFO                5
#endif

//----------------------------------------------------------------------------//
// Constantes para tipos de proyecto
//----------------------------------------------------------------------------//

#ifndef HBIDE_PROJECT_GUI
#define HBIDE_PROJECT_GUI             "GUI"
#endif

#ifndef HBIDE_PROJECT_CONSOLE
#define HBIDE_PROJECT_CONSOLE         "CONSOLE"
#endif

#ifndef HBIDE_PROJECT_LIB
#define HBIDE_PROJECT_LIB             "LIB"
#endif

#ifndef HBIDE_PROJECT_DLL
#define HBIDE_PROJECT_DLL             "DLL"
#endif