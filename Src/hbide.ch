// UIStudio IDE - Header común
// Definiciones compartidas entre módulos

#ifndef HBIDE_CH
#define HBIDE_CH

//----------------------------------------------------------------------------//
// Versión y metadatos
//----------------------------------------------------------------------------//
#define HBIDE_VERSION         "0.1.0-alpha"
#define HBIDE_NAME            "UIStudio"
#define HBIDE_COPYRIGHT       "Copyright (c) 2026"

//----------------------------------------------------------------------------//
// Configuración de rutas por defecto
//----------------------------------------------------------------------------//
#define HBIDE_DEFAULT_HBROOT  "C:\PRG\HB\HB_64_MSVC22"
#define HBIDE_DEFAULT_FWROOT  "C:\PRG\FWH\fwh2605\fwh64"

//----------------------------------------------------------------------------//
// Tipos de proyecto
//----------------------------------------------------------------------------//
#define HBIDE_PROJ_GUI        "GUI"
#define HBIDE_PROJ_CONSOLE    "CONSOLE"
#define HBIDE_PROJ_LIB        "LIB"
#define HBIDE_PROJ_DLL        "DLL"

//----------------------------------------------------------------------------//
// Perfiles de compilación
//----------------------------------------------------------------------------//
#define HBIDE_PROFILE_DEBUG   "Debug"
#define HBIDE_PROFILE_RELEASE "Release"
#define HBIDE_PROFILE_PROFILE "Profile"

//----------------------------------------------------------------------------//
// Compiladores soportados
//----------------------------------------------------------------------------//
#define HBIDE_COMP_MSVC       "msvc"
#define HBIDE_COMP_BCC        "bcc"
#define HBIDE_COMP_CLANG      "clang"

//----------------------------------------------------------------------------//
// Arquitecturas
//----------------------------------------------------------------------------//
#define HBIDE_ARCH_X64        "x64"
#define HBIDE_ARCH_X86        "x86"

//----------------------------------------------------------------------------//
// Extensiones de archivo
//----------------------------------------------------------------------------//
#define HBIDE_EXT_PRG         ".prg"
#define HBIDE_EXT_CH          ".ch"
#define HBIDE_EXT_HBP         ".hbp"
#define HBIDE_EXT_UIP         ".uip"
#define HBIDE_EXT_RC          ".rc"
#define HBIDE_EXT_H           ".h"
#define HBIDE_EXT_C           ".c"
#define HBIDE_EXT_CPP         ".cpp"
#define HBIDE_EXT_INI         ".ini"

//----------------------------------------------------------------------------//
// Constantes UI
//----------------------------------------------------------------------------//
#define HBIDE_MIN_WIDTH       1024
#define HBIDE_MIN_HEIGHT      768
#define HBIDE_DEFAULT_WIDTH   1400
#define HBIDE_DEFAULT_HEIGHT  900

#define HBIDE_TREE_WIDTH      300
#define HBIDE_OUTPUT_HEIGHT   200
#define HBIDE_STATUSBAR_HEIGHT 24

//----------------------------------------------------------------------------//
// IDs de controles (para menús, toolbar, etc.)
//----------------------------------------------------------------------------//
#define HBIDE_ID_NEW          1001
#define HBIDE_ID_OPEN         1002
#define HBIDE_ID_SAVE         1003
#define HBIDE_ID_SAVEAS       1004
#define HBIDE_ID_CLOSE        1005
#define HBIDE_ID_EXIT         1006
#define HBIDE_ID_UNDO         1007
#define HBIDE_ID_REDO         1008
#define HBIDE_ID_CUT          1009
#define HBIDE_ID_COPY         1010
#define HBIDE_ID_PASTE        1011
#define HBIDE_ID_FIND         1012
#define HBIDE_ID_REPLACE      1013
#define HBIDE_ID_FINDNEXT     1014
#define HBIDE_ID_FINDPREV     1015
#define HBIDE_ID_BUILD        1016
#define HBIDE_ID_REBUILD      1017
#define HBIDE_ID_CLEAN        1018
#define HBIDE_ID_RUN          1019
#define HBIDE_ID_DEBUG        1020
#define HBIDE_ID_STOP         1021
#define HBIDE_ID_BREAKPOINT   1022
#define HBIDE_ID_STEPOVER     1023
#define HBIDE_ID_STEPINTO     1024
#define HBIDE_ID_STEPOUT      1025
#define HBIDE_ID_PROJECT_OPTS 1026
#define HBIDE_ID_OPTIONS      1027
#define HBIDE_ID_ABOUT        1028

//----------------------------------------------------------------------------//
// Tipos de mensaje en OutputPanel
//----------------------------------------------------------------------------//
#define HBIDE_MSG_INFO        0
#define HBIDE_MSG_WARNING     1
#define HBIDE_MSG_ERROR       2
#define HBIDE_MSG_BUILD       3
#define HBIDE_MSG_DEBUG       4

//----------------------------------------------------------------------------//
// Configuración del editor (Scintilla)
//----------------------------------------------------------------------------//
#define HBIDE_EDITOR_TAB_SIZE     4
#define HBIDE_EDITOR_USE_TABS     .F.
#define HBIDE_EDITOR_FONT_SIZE    10
#define HBIDE_EDITOR_FONT_NAME    "Consolas"
#define HBIDE_EDITOR_LINE_NUMBERS .T.
#define HBIDE_EDITOR_FOLDING      .T.
#define HBIDE_EDITOR_AUTOCOMPLETE .T.
#define HBIDE_EDITOR_CALLTIPS     .T.

//----------------------------------------------------------------------------//
// Colores del editor (tema oscuro por defecto)
//----------------------------------------------------------------------------//
#define HBIDE_CLR_EDITOR_BG       RGB( 30, 30, 30 )
#define HBIDE_CLR_EDITOR_FG       RGB( 220, 220, 220 )
#define HBIDE_CLR_LINE_NUM_BG     RGB( 40, 40, 40 )
#define HBIDE_CLR_LINE_NUM_FG     RGB( 120, 120, 120 )
#define HBIDE_CLR_CARET_LINE_BG   RGB( 50, 50, 60 )
#define HBIDE_CLR_SELECTION_BG    RGB( 0, 100, 180 )
#define HBIDE_CLR_SELECTION_FG    RGB( 255, 255, 255 )
#define HBIDE_CLR_FOLD_MARGIN_BG  RGB( 35, 35, 35 )
#define HBIDE_CLR_MARGIN_FG       RGB( 100, 100, 100 )

#define HBIDE_CLR_KEYWORD         RGB( 86, 156, 214 )    // Blue
#define HBIDE_CLR_COMMAND         RGB( 78, 201, 176 )    // Teal
#define HBIDE_CLR_STRING          RGB( 214, 157, 133 )   // Orange
#define HBIDE_CLR_COMMENT         RGB( 106, 153, 85 )    // Green
#define HBIDE_CLR_NUMBER          RGB( 181, 206, 168 )   // Light Green
#define HBIDE_CLR_OPERATOR        RGB( 200, 200, 200 )   // Gray
#define HBIDE_CLR_PREPROCESSOR    RGB( 197, 134, 192 )   // Magenta
#define HBIDE_CLR_CLASS           RGB( 197, 134, 192 )   // Magenta
#define HBIDE_CLR_FUNCTION        RGB( 220, 220, 170 )   // Yellow
#define HBIDE_CLR_IDENTIFIER      RGB( 220, 220, 220 )   // White

//----------------------------------------------------------------------------//
// Configuración INI/Registry
//----------------------------------------------------------------------------//
#define HBIDE_INI_SECTION_MAIN    "UIStudio"
#define HBIDE_INI_SECTION_EDITOR  "Editor"
#define HBIDE_INI_SECTION_BUILD   "Build"
#define HBIDE_INI_SECTION_LAYOUT  "Layout"
#define HBIDE_INI_SECTION_PATHS   "Paths"

//----------------------------------------------------------------------------//
// Utilidades
//----------------------------------------------------------------------------//
#define HBIDE_MAX_MRU             10
#define HBIDE_MAX_UNDO            1000

//----------------------------------------------------------------------------//
// Macros de ayuda
//----------------------------------------------------------------------------//
#define HBIDE_EMPTY(x)        ( Empty( x ) .or. x == NIL )
#define HBIDE_NOT_EMPTY(x)    ( !Empty( x ) .and. x != NIL )
#define HBIDE_FILE_EXISTS(x)  ( File( x ) .and. !hb_DirExists( x ) )
#define HBIDE_DIR_EXISTS(x)   ( hb_DirExists( x ) )

//----------------------------------------------------------------------------//
// Constantes Windows API (TreeView, Virtual Keys, File I/O)
//----------------------------------------------------------------------------//
#define TVS_HASBUTTONS      0x0001
#define TVS_HASLINES        0x0002
#define TVS_LINESATROOT     0x0004
#define TVS_SHOWSELEND      0x0020

#define VK_F                0x46
#define VK_H                0x48
#define VK_G                0x47
#define VK_D                0x44
#define VK_S                0x53

// File I/O constants (Harbour compatible)
#define FO_READ             0
#define FO_WRITE            1
#define FO_READWRITE        2
#define FC_NORMAL           0
#define FC_HIDDEN           1
#define FC_SYSTEM           2
#define FC_ARCHIVE          32

// Scintilla messages
#define SCI_SETMODIFY       2331

//----------------------------------------------------------------------------//
// Debug logging
//----------------------------------------------------------------------------//
#ifdef HBIDE_DEBUG
   #define HBIDE_LOG( cMsg )  hb_MemoWrit( "uistudio_debug.log", Date() + " " + Time() + " " + cMsg + CRLF, .T. )
#else
   #define HBIDE_LOG( cMsg )  /* noop */
#endif

#endif // HBIDE_CH