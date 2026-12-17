# Arquitectura de UIStudio IDE

**Fecha**: 10/12/2026  
**Versión**: 1.0 (Borrador inicial)

---

## Decisión Principal: Tecnología del IDE

### Elección: **Harbour + FiveWin 64-bit (Win32 API nativo)**

**Justificación**:
1. **Coherencia con el objetivo**: El IDE se desarrolla *para* Harbour/FiveWin, así que debe estar escrito *en* Harbour/FiveWin.
2. **FiveWin ya provee**:
   - `TApplication`, `TWindow`, `TMDIFrame`, `TMDIChild` - Ventanas MDI nativas
   - `TMenu`, `TMenuItem`, `TToolBar`, `TStatusBar` - UI completa
   - `TSplitter`, `TTabControl`, `TTreeView`, `TListView` - Contenedores y navegación
   - **`TScintilla`** - Wrapper completo de Scintilla (editor profesional) ya incluido en `source\classes\scintila.prg`
   - `TDialog`, `TFileDialog`, `TColorDialog` - Diálogos nativos
   - `TINI`, `TRegistry` - Configuración persistente
   - `TBrowse`, `TReport` - Grids y reportes
3. **HarbourBuilder (FiveTechSoft)** demuestra que es viable: IDE completo escrito en Harbour/FiveWin + Scintilla, MIT license, multiplataforma (Win32, Cocoa, GTK3).
4. **Scintilla ya integrado**: FiveWin incluye `scintilla.ch`, `scilexer.h` y la clase `TScintilla` (1300+ líneas) con:
   - Syntax highlighting configurable (keywords, strings, comments, numbers, operators)
   - Code folding (braces, keywords)
   - Auto-completion (SCI_AUTOCSHOW)
   - Call tips (SCI_CALLTIPSHOW)
   - Line numbers, margins, markers
   - Find/Replace, Bookmarks
   - UTF-8 support
   - Printing
5. **Compilación nativa x64**: MSVC22 + hbmk2 probado y documentado en `Md\Build_Process.md`.

### Componentes Externos Necesarios

| Componente | Integración | Licencia | Estado |
|------------|-------------|----------|--------|
| **Scintilla** | Wrapper `TScintilla` ya en FiveWin (`source\classes\scintila.prg`) | MIT | ✅ Incluido |
| **Lexilla** | DLL separada para lexers (viene con Scintilla) | MIT | ✅ Incluido en FWH |
| **hbmk2** | Build system Harbour (invocar como proceso hijo) | GPL+exception | ✅ En HB_ROOT/bin |
| **MSVC22** | cl.exe, link.exe, rc.exe (compilador C) | Propietario | ✅ Sistema |
| **Git** | git.exe (invocar como proceso hijo) | GPL | ✅ Sistema |

### Componentes NO Usados (Descartados)

| Tecnología | Motivo de Descarte |
|------------|-------------------|
| Electron / Tauri / WebView2 | Requiere runtime web; no nativo; sobrecarga |
| Qt / wxWidgets | C++ frameworks; añaden dependencias pesadas; licencias complejas |
| WinUI 3 / .NET | Requiere .NET runtime; no compatible con Harbour |
| Monaco / CodeMirror | Editores web; requieren WebView2/Electron |
| Tree-sitter | Parser C; posible futuro para LSP, pero Scintilla ya provee lexer |
| LSP standalone | No existe LSP maduro para Harbour todavía (ver investigación) |

---

## Arquitectura Modular

```
UIStudio IDE (Harbour/FiveWin x64)
├── Core
│   ├── Main.prg                 # Entry point, TApplication
│   ├── AppState.prg             # Estado global (ventanas, archivos, proyecto)
│   ├── Config.prg               # Configuración (INI, Registry)
│   └── Logger.prg               # Logging interno
│
├── UI (FiveWin)
│   ├── MainWindow.prg           # Ventana principal MDI (TMDIFrame)
│   ├── Toolbar.prg              # Barra de herramientas principal
│   ├── MenuBar.prg              # Menú principal
│   ├── StatusBar.prg            # Barra de estado
│   ├── ProjectTree.prg          # Árbol de proyectos (TTreeView)
│   ├── OutputPanel.prg          # Panel de salida (build, debug, find)
│   ├── Inspector.prg            # Inspector de propiedades (opcional v1)
│   └── Dialogs.prg              # Diálogos comunes
│
├── Editor (Scintilla via TScintilla)
│   ├── EditorControl.prg        # Wrapper TScintilla + tabs
│   ├── SyntaxHighlight.prg      # Configuración lexer Harbour/xBase
│   ├── AutoComplete.prg         # Autocompletado (keywords, functions, vars)
│   ├── CallTips.prg             # Call tips / signature help
│   ├── Folding.prg              # Code folding
│   ├── FindReplace.prg          # Buscar/Reemplazar
│   └── FileTabs.prg             # Gestión de pestañas de archivos
│
├── Project Management
│   ├── Project.prg              # Modelo de proyecto (.uip + .hbp compat)
│   ├── ProjectLoader.prg        # Carga/guarda .uip
│   ├── BuildConfig.prg          # Configuración build (paths, flags, perfiles)
│   └── FileWatcher.prg          # Detección cambios externos (opcional)
│
├── Build System
│   ├── BuildEngine.prg          # Invoca hbmk2 / batch scripts
│   ├── BuildParser.prg          # Parsing salida (errores, warnings)
│   ├── ErrorList.prg            # Lista de errores navegable
│   └── Profiles.prg             # Perfiles Debug/Release/Profile
│
├── Debug (Futuro)
│   ├── DebugAdapter.prg         # DAP o wrapper CDB/WinDbg
│   ├── Breakpoints.prg          # Gestión breakpoints
│   ├── WatchWindow.prg          # Variables watch/locals
│   └── CallStack.prg            # Pila de llamadas
│
├── Git Integration (Futuro)
│   ├── GitClient.prg            # Wrapper git.exe
│   ├── GitStatus.prg            # Status en project tree
│   └── GitHistory.prg           # Log/blame
│
└── Resources
    ├── Icons/                   # Iconos aplicación
    ├── Scintilla/               # SciLexer64.dll, Lexilla64.dll
    └── Templates/               # Plantillas código (.prg, .ch, .hbp)
```

---

## Flujo de Datos Principal

```
Usuario abre UIStudio
       │
       ▼
Main() → TApplication → MainWindow (TMDIFrame)
       │
       ├── Toolbar + MenuBar + StatusBar
       ├── ProjectTree (izquierda, TTreeView en TControlBar)
       ├── EditorTabs (centro, TTabControl + TScintilla por tab)
       │       ├── SyntaxHighlight (SCLEX_FWH = 517)
       │       ├── AutoComplete (SCI_AUTOCSHOW)
       │       └── Folding (SCI_SETFOLDLEVEL)
       ├── OutputPanel (abajo, TControlBar + TMLE/TListBox)
       │       ├── BuildLog
       │       ├── ErrorList (double-click → EditorTab:GoToLine)
       │       └── DebugLog
       └── StatusBar (línea, col, encoding, modo build)
```

---

## Formato de Proyecto Propio (.uip)

```ini
; UIStudio Project File (.uip)
; Compatible con .hbp de hbmk2

[Project]
Name=MiAplicacion
Type=GUI          ; GUI | CONSOLE | LIB | DLL
Target=MiAplicacion.exe
MainFile=main.prg
HarbourFlavor=harbour   ; harbour | xharbour | xharbour.com

[Paths]
HarbourRoot=C:\PRG\HB\HB_64_MSVC22
FiveWinRoot=C:\PRG\FWH\fwh2605\fwh64
MSVCRoot=auto           ; auto-detect via vswhere
OutputDir=.\bin
IntermediateDir=.\obj

[Build]
Compiler=msvc           ; msvc | bcc | clang
Architecture=x64        ; x64 | x86
Profile=Debug           ; Debug | Release | Profile
Incremental=1           ; 0|1
Threads=4               ; -jobs=N

[Includes]
; Additional include paths
Path1=.\include
Path2=.\src

[Libraries]
; Additional libraries
Lib1=FiveH64
Lib2=FiveHC64

[Defines]
; Preprocessor defines
Define1=__64__
Define2=_WIN64

[Files]
; Source files (relative to project dir)
main.prg
funciones.prg
clases.prg
recursos.rc
```

**Compatibilidad .hbp**: El IDE puede importar/exportar `.hbp` simple. El `.uip` añade metadatos de UI (ventanas, breakpoints, bookmarks, layout).

---

## Configuración del Editor (Scintilla)

### Lexer Harbour/xBase
FiveWin provee lexer personalizado: `SCLEX_FWH = 517`, `SCLEX_FWH1 = 518`, `SCLEX_FWHC = 519` (ver `scilexer.h`).

```harbour
// Configuración básica en EditorControl.prg
METHOD ConfigureScintilla() CLASS EditorControl
    // Cargar DLLs (FiveWin las provee en dll/)
    ::hLib := LoadLibrary( FWH_ROOT + "\dll\SciLexer64.dll" )
    ::hLexLib := LoadLibrary( FWH_ROOT + "\dll\Lexilla64.dll" )
    
    // Crear control
    ::oScintilla := TScintilla():New( 0, 0, 100, 100, ::oParent, ;
        CLR_WHITE, CLR_BLACK, SCLEX_FWH, "SciLexer64.dll" )
    
    // Configurar lexer
    ::oScintilla:Send( SCI_SETLEXER, SCLEX_FWH )
    ::oScintilla:Send( SCI_SETCODEPAGE, SC_CP_UTF8 )
    
    // Keywords (harbour + fivewin commands)
    ::oScintilla:Send( SCI_SETKEYWORDS, 0, cHarbourKeywords )
    ::oScintilla:Send( SCI_SETKEYWORDS, 1, cFiveWinCommands )
    ::oScintilla:Send( SCI_SETKEYWORDS, 2, cFiveWinClasses )
    ::oScintilla:Send( SCI_SETKEYWORDS, 3, cPreprocessor )
    ::oScintilla:Send( SCI_SETKEYWORDS, 4, cOperators )
    
    // Estilos (colores)
    ::oScintilla:StyleSet( STYLE_DEFAULT, CLR_WHITE, CLR_BLACK, 10, "Consolas" )
    ::oScintilla:StyleSet( SCE_FWH_COMMENT, CLR_GREEN, CLR_BLACK, , , .T. )
    ::oScintilla:StyleSet( SCE_FWH_STRING, CLR_ORANGE, CLR_BLACK )
    ::oScintilla:StyleSet( SCE_FWH_NUMBER, CLR_LIGHTGREEN, CLR_BLACK )
    ::oScintilla:StyleSet( SCE_FWH_KEYWORD, CLR_BLUE, CLR_BLACK, , , .T. )
    ::oScintilla:StyleSet( SCE_FWH_COMMAND, CLR_TEAL, CLR_BLACK )
    ::oScintilla:StyleSet( SCE_FWH_CLASS, CLR_MAGENTA, CLR_BLACK, , , .T. )
    
    // Margins
    ::oScintilla:Send( SCI_SETMARGINTYPEN, 1, SC_MARGIN_NUMBER )  // Line numbers
    ::oScintilla:Send( SCI_SETMARGINWIDTHN, 1, 40 )
    ::oScintilla:Send( SCI_SETMARGINTYPEN, 2, SC_MARGIN_SYMBOL )  // Folding
    ::oScintilla:Send( SCI_SETMARGINWIDTHN, 2, 16 )
    ::oScintilla:Send( SCI_SETMARGINMASKN, 2, SC_MASK_FOLDERS )
    ::oScintilla:Send( SCI_SETMARGINSENSITIVEN, 2, .T. )
    
    // Folding
    ::oScintilla:Send( SCI_SETFOLDLEVEL, ... )  // Auto en lexer
    ::oScintilla:Send( SCI_SETAUTOMATICFOLD, SC_AUTOMATICFOLD_SHOW | SC_AUTOMATICFOLD_CLICK )
    
    // Auto-completion
    ::oScintilla:Send( SCI_AUTOCSETIGNORECASE, 1 )
    ::oScintilla:Send( SCI_AUTOCSETFILLUPS, "(" )  // Trigger on '('
    
    // Call tips
    ::oScintilla:Send( SCI_CALLTIPSETPOSITION, .T. )
    
    // Indentation
    ::oScintilla:Send( SCI_SETINDENT, 4 )
    ::oScintilla:Send( SCI_SETUSETABS, .F. )
    ::oScintilla:Send( SCI_SETTABWIDTH, 4 )
    ::oScintilla:Send( SCI_SETINDENTATIONGUIDES, SC_IV_LOOKBOTH )
    
    // Caret
    ::oScintilla:Send( SCI_SETCARETWIDTH, 2 )
    ::oScintilla:Send( SCI_SETCARETLINEVISIBLE, 1 )
    ::oScintilla:Send( SCI_SETCARETLINEBACK, CLR_LIGHTGRAY )
    
    // Selection
    ::oScintilla:Send( SCI_SETSELFORE, 1, CLR_WHITE )
    ::oScintilla:Send( SCI_SETSELBACK, 1, CLR_BLUE )
    
    // Events
    ::oScintilla:bCharAdded := {|nChar| ::OnCharAdded( nChar ) }
    ::oScintilla:bUpdateUI := {|| ::OnUpdateUI() }
    ::oScintilla:bMarginClick := {|nMargin, nPos| ::OnMarginClick( nMargin, nPos ) }
    ::oScintilla:bDwellStart := {|nPos, nLine| ::OnDwellStart( nPos, nLine ) }
RETURN Self
```

---

## Build Engine (hbmk2 Integration)

```harbour
// BuildEngine.prg
CLASS BuildEngine
    DATA cProjectFile
    DATA cProfile          // Debug | Release
    DATA cHarbourRoot
    DATA cFiveWinRoot
    DATA cMSVCRoot
    DATA aOutputLines      // Líneas de salida para panel
    DATA aErrors           // { {file, line, type, code, msg}, ... }
    DATA bOnOutput         // Callback línea a línea
    DATA bOnComplete       // Callback fin build
    
    METHOD New( cProjectFile, cProfile )
    METHOD Run()
    METHOD RunAsync()
    METHOD ParseOutput( cLine )
    METHOD GetErrors()
    METHOD Cancel()
    
    // hbmk2 command line
    METHOD GetCommandLine()
    
    // Parsing regex (ver Md\Build_Process.md)
    STATIC cRxHarbour := '^(?<file>[^(]+)\((?<line>\d+)\)\s+(?<type>Error|Warning)\s+(?<code>\w+)\s+(?<msg>.+)$'
    STATIC cRxMSVC := '^(?<file>[^(]+)\((?<line>\d+)\):\s+(?<type>error|warning)\s+(?<code>\w+):\s+(?<msg>.+)$'
    STATIC cRxLink := '^(?<file>[^:]+)\s*:\s*(?<type>error|warning)\s+(?<code>LNK\d+):\s+(?<msg>.+)$'
ENDCLASS
```

---

## Debug Adapter (Fase Futura)

Opción A: **DAP Server** (Language Server Protocol para Debug)
- Implementar DAP en Harbour (JSON-RPC over stdio/socket)
- Cliente en UIStudio, servidor Harbour que usa `hbdebug.lib` + `cdb.exe`

Opción B: **Wrapper CDB/WinDbg** (Más simple, nativo Windows)
- Invocar `cdb.exe -G -lines -c "g; q"` 
- Parsear salida para breakpoints, locals, call stack
- UIStudio controla vía pipes/stdin-stdout

**Recomendación**: Opción B para MVP. DAP completo requiere más infraestructura.

---

## Referencias y Código Existente Aprovechable

| Fuente | Archivo | Uso en UIStudio |
|--------|---------|-----------------|
| FiveWin `source\classes\scintila.prg` | `TScintilla` class | **Editor base** - Copiar/adaptar |
| FiveWin `include\scintilla.ch` | Constantes Scintilla | **Editor config** - Incluir directo |
| FiveWin `include\scilexer.h` | Lexer IDs, estilos | **Syntax highlight** - Incluir directo |
| HarbourBuilder `source\hbbuilder_win.prg` | App structure, UI layout | **Referencia arquitectura** - Estudiar |
| HarbourBuilder `source\core\classes.prg` | Clases form designer | **Futuro: Form Designer** - Referencia |
| FiveWin `samples\start\tutor*.prg` | Patrones uso FiveWin | **Ejemplos** - Referencia |

---

## Próximos Pasos (Implementation Order)

1. **Semana 1**: `Src/Main.prg` + `Src/AppState.prg` + `Src/MainWindow.prg` - Ventana principal MDI vacía
2. **Semana 2**: `Src/EditorControl.prg` - Integración TScintilla + tabs + syntax highlight
3. **Semana 3**: `Src/ProjectTree.prg` + `Src/Project.prg` - Árbol proyectos + .uip
4. **Semana 4**: `Src/BuildEngine.prg` + `Src/OutputPanel.prg` - Compilación + parsing errores
5. **Semana 5**: `Src/Config.prg` + persistencia layout + menús completos
6. **Semana 6+**: Debug, Git, Form Designer, LSP

---

## Bloqueos Conocidos

1. **Scintilla DLLs x64**: FiveWin incluye `Scintilla.dll` (32-bit) en `samples\system\`. Necesario compilar/obtener `SciLexer64.dll` y `Lexilla64.dll` para x64. HarbourBuilder los incluye en `resources/x64/`.
2. **Lexer Harbour completo**: `SCLEX_FWH` existe pero hay que verificar keywords completas. HarbourBuilder usa C++ lexer + keywords extra.
3. **hbmk2 output parsing**: Regex definidas en `Md\Build_Process.md` pero requieren validación con salida real.
4. **Debug adapter**: No hay DAP para Harbour. CDB wrapper es viable pero requiere testing.

---

*Documento vivo - Actualizar conforme avance implementación*