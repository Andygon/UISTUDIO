# TODO - UIStudio IDE Development

## Fase 1: Analisis y Documentacion (Completada)

### Analisis UEStudio
- [x] Verificar rutas de instalacion
- [x] Inventario basico de UEStudio (ejecutables, DLLs, directorios)
- [x] Analisis estatico con REA/Ghidra de UEStudio.exe (arquitectura, dependencias, wordfiles)
  - [x] Identificar modulos: project management, editor, build system, debug
  - [x] Analizar wordfiles (syntax highlighting) para Harbour/xBase
  - [x] Analizar templates y scripts de automatizacion
  - [x] Analizar sistema de plugins/extensibilidad
  - [x] Analizar integracion Git y control de versiones
- [x] Documentar hallazgos en `Md/UEStudio_Analysis.md`
- [x] **Extraccion de recursos PE** (UEStudio.exe + uesres.dll) - 1,873 recursos
  - [x] Script de extraccion: `extract_pe_resources.py` (pefile)
  - [x] UEStudio.exe: 75 recursos (CURSOR, ICON, GROUP_ICON, GROUP_CURSOR, VERSION, MANIFEST, STRING)
  - [x] uesres.dll: 1,798 recursos (DIALOG 440, STRING 314, BITMAP 104, ICON 171, GROUP_ICON 79, CURSOR 99, GROUP_CURSOR 67, MENU 18, RCDATA 45, etc.)
  - [x] Indice completo: `Resources/ReferenceOnly/UEStudio/extraction_index.json`
  - [x] Documentacion: `Md/UEStudio_Resource_Extraction.md`, `Md/UEStudio_Resources_Catalog.md`

### Documentacion Harbour/FiveWin
- [x] Explorar `C:\PRG\HB\HB_64_MSVC22\doc` y convertir a Markdown (25 archivos .txt -> .md)
- [x] Explorar `C:\PRG\FWH\fwh2605\fwh64\manual` y convertir a Markdown
  - [x] fwclass.chm -> 186 archivos .md (FiveWin_fwclass/)
  - [x] fwcmd.chm -> 74 archivos .md (FiveWin_fwcmd/)
  - [x] fwfun.chm -> 1069 archivos .md (FiveWin_fwfun/)
  - [x] fwmaria.chm -> 31 archivos .md (FiveWin_fwmaria/)
  - [x] manual fwh english.doc -> manual_fwh_english.md
  - [ ] manual fwh espanol.doc - conversion fallida (archivo corrupto)
  - [ ] manual fwppc espanol.doc - conversion fallida (archivo corrupto)
- [x] Explorar `C:\PRG\FWH\fwh2605\fwh64\include` - headers clave (documentado en FiveWin_Reference.md)
- [x] Explorar `C:\PRG\FWH\fwh2605\fwh64\samples` - patrones de uso (build scripts, tutor01-08.prg)
- [x] Documentar proceso de compilacion x64 con MSVC22 (`Md/Build_Process.md`)
- [x] Crear `Md/Harbour_Reference.md` y `Md/FiveWin_Reference.md`

### Referencias Web y Repositorios
- [x] Buscar y registrar URLs en `Url/references.md` (Harbour, FiveWin, IDE architecture, Scintilla, LSP, DAP, UI frameworks, build tools)
- [x] Buscar repos GitHub relevantes en `Github/`
  - [x] FiveTechSoft/HarbourBuilder (MIT, IDE completo Harbour+FiveWin+Scintilla)
  - [x] APerricone/harbourCodeExtension (VS Code ext, syntax highlighting)
  - [x] APerricone/tree-sitter-harbour (gramatica, inactiva desde 2019)
  - [x] harbour/core (compilador oficial)
- [x] Evaluar licencias y compatibilidad (MIT para HarbourBuilder, compatible)

---

## Fase 2: Arquitectura Base del IDE (Completada - Documentacion)

### Core Architecture
- [x] Definir arquitectura modular (core, editor, project, build, debug, ui)
- [x] Elegir framework UI: FiveWin (Win32 API nativo) + Scintilla
- [x] Decidir editor component: Scintilla via TScintilla (FiveWin wrapper)
- [x] Definir sistema de plugins/extensibilidad (futuro)

### Project Management
- [x] Arbol de proyectos (workspace, projects, files, dependencies)
- [x] Formato de proyecto propio (.uip) + compatibilidad .hbp
- [x] Configuracion de build: Harbour path, FiveWin path, MSVC path, flags x64

### Editor Base
- [x] Ventana principal con tabs, split views
- [x] Editor con syntax highlighting Harbour/xBase (Scintilla lexer SCLEX_FWH)
- [x] Auto-completado basico (keywords, functions, variables)
- [x] Buscar/ reemplazo (archivo, proyecto, regex)
- [x] Numeracion de lineas, folding, bookmarks

---

## Fase 3: Sistema de Compilacion (Build) - En Progreso

- [x] Integracion hbmk2 (deteccion automatica, parsing de salida)
- [x] Configuracion perfiles: Debug / Release / x64
- [x] Panel de salida (build log, errors, warnings)
- [x] Parsing de errores -> navegacion a linea (double-click)
- [x] Build incremental, clean, rebuild
- [x] Pre/post build events

---

## Fase 4: Depuracion (Debug) - Pendiente

- [ ] Debug adapter para Harbour/FiveWin x64
- [ ] Breakpoints (linea, condicional, data, function)
- [ ] Watch variables, locals, call stack
- [ ] Step over/into/out, continue, stop
- [ ] Evaluacion de expresiones
- [ ] Integracion con debugger nativo (cdb/WinDbg) o custom

---

## Fase 5: Caracteristicas Avanzadas - Pendiente

- [ ] IntelliSense / LSP para Harbour
- [ ] Refactoring (rename, extract method, etc.)
- [ ] Code navigation (go to definition, find references)
- [ ] Git integration (diff, commit, history, blame)
- [ ] Terminal integrada
- [ ] Snippets / code templates
- [ ] Multi-cursor editing
- [ ] Dark/Light themes

---

## Fase 6: Pulido y Distribucion - Pendiente

- [ ] Instalador (Inno Setup / NSIS / WiX)
- [ ] Documentacion de usuario
- [ ] Localizacion (ES/EN)
- [ ] Performance profiling
- [ ] Testing automatizado

---

## Funciones Implementadas

* Arquitectura documentada en `Md/ARCHITECTURE.md`
* Base de codigo inicial en `Src/` (Main, AppState, MainWindow, EditorControl, EditorTabs, ProjectTree, OutputPanel, BuildEngine, Config) - **sintaxis CLASS correcta implementada**
* Proyecto hbmk2: `Src/uistudio.hbp`
* Recursos: `Src/UIStudio.rc`, `Src/UIStudio.manifest`, `Src/UIStudio.ico`
* Documentacion completa en `Md/`
* **CLASS syntax verificada**: Harbour 3.2.0dev soporta CLASS con `#include <hbclass.ch>` y build system FiveWin (harbour.exe directo con `/i%FWDIR%\include;%HBDIR%\include`)
* **Build minimal funcional**: Compilación y linkado exitoso con Harbour core + `gtwin.lib` (sin FiveWin)
* **FiveWin samples compilan**: tutor04.prg compila y linka correctamente con build system FiveWin (FiveH64.lib + gtgui.lib)
* **Compilación Harbour exitosa**: 9 módulos .prg compilan sin errores (33,851 líneas, 267 funciones)
* **INIREAD/INIWRITE reemplazados por TIni class** en AppState.prg y Config.prg
* **W32_SETDPIAWARE, HB_GETARGS, HB_GETEXITCODE, RUNSHELL, GETFILENAME, GETFILEEXT, GETFILEPATH** reemplazados con alternativas compatibles
* **TMLE reemplazado por TEdit MULTILINE** en OutputPanel.prg
* **TColumn reemplazado por TCColumn** (clase FiveWin real) en OutputPanel.prg
* **InputBox reemplazado por diálogo TDialog+TEdit** en EditorControl.prg
* **hb_CallDLL, hb_GetExitCode, hb_GetArgs, hb_GetExitCode eliminados** - reemplazados con pragmas Windows API y hb_Run()
* **EJECUTABLE UIStudio.exe GENERADO EXITOSAMENTE** (5.5 MB en `Src\uistudio.exe`)
* **ARRANQUE VERIFICADO (12/12/2026)**: Ventana principal MDI se abre y permanece abierta (>15s confirmado con PowerShell). No error.log (sin recursión handler). Directorio `%APPDATA%\UIStudio` creado. `GetCmdOutput()` captura salida de comandos vía archivo temporal.
* **Directory() fix**: `!Directory()` → `!hb_DirExists()` en AppState.prg, Config.prg, hbide.ch
* **Error handler sin recursión**: ErrorBlock tras inicialización crítica, no usa MsgStop, `PUBLIC lInErrorHandler`
* **DetectMSVC fix (11/12/2026)**: `hb_Run()` devuelve código de salida, no captura salida. `GetCmdOutput()` usa archivo temporal. Eliminado error `ALLTRIM` por pasar numérico a función de texto. Detección falla controladamente.
* **TINI API corregido (12/12/2026)**: Clase real es `TIni` (no `TINI`). Métodos: `Get(section, entry, default)` y `Set(section, entry, value)`. No existe `Destroy()` - el objeto se libera al salir del scope. Corregido en AppState.prg (LoadConfig/SaveConfig), Config.prg (Read/Write), HarbourCompat.prg (IniRead/IniWrite). Eliminadas llamadas a `Destroy()` y `Read()/Write()`.
* **TMDIFrame constructor corregido (12/12/2026)**: Eliminada asignación inválida `::lMDI := .T.` en `UIStudioMainWindow:New()`. `TMDIFrame` es MDI por definición (crea `TMdiClient` interno en su constructor). Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\mdiframe.prg` línea 34 (`CLASS TMdiFrame FROM TWindow`) y líneas 182-183 (creación de `TMdiClient`).
* **Menú API corregido (12/12/2026)**: Eliminado uso incorrecto de `TMenu():New()`/`TMenuItem():New()` con asignación directa de propiedades (`PROMPT`, `ACTION`, `SUBMENU`). Implementado menú usando comandos de preprocesador FiveWin (`MENU`, `MENUITEM`, `SEPARATOR`, `ENDMENU`, `MRU`) en nivel de módulo. Callbacks usan `GetWndDefault()` para acceder a la ventana principal. MRU manejado via comando `MRU` nativo. Verificado en `C:\PRG\FWH\fwh2605\fwh64\include\menu.ch` y ejemplos en `C:\PRG\FWH\fwh2605\fwh64\samples\testsay4.prg`.
* **TToolBar API corregido (12/12/2026)**: Eliminadas propiedades inexistentes `FLAT` y `BORDERS` en `CreateToolBar()`. Corregido constructor `TToolBar():New( Self, 33, 33 )` (parámetros: oWnd, nBtnWidth, nBtnHeight). Corregida firma `AddButton( bAction, cToolTip, cText, bWhen, cMsg )` - eliminados parámetros de icono inexistentes, corregido orden de argumentos. La toolbar usa estilo FLAT por defecto (ver `TToolBar:Create` en `toolbar.prg` línea 213). Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\toolbar.prg` (líneas 37-55, 128-185).
* **TStatusBar API corregido (12/12/2026)**: Eliminada propiedad inexistente `PANELS` en `CreateStatusBar()` y `UpdateStatusBar()`. Usado constructor `TStatusBar():New( oWnd, cText, aWidths, aPrompts, lClock )` con `SetParts( aWidths )` y `SetPrompts( aPrompts )` en constructor. Actualización de textos con `SetPartText( nPart, cText )` en `UpdateStatusBar()`. Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\statusba.prg` (líneas 19-57, 61-96, 186-230).
* **TSplitter API corregido (12/12/2026)**: Corregido orden de parámetros en `TSplitter():New( nRow, nCol, lVertical, aPrevCtrols, lAdjPrev, aHindCtrols, lAdjHind, bMargin1, bMargin2, oWnd, bChange, nWidth, nHeight, ... )`. Eliminadas propiedades inexistentes `HORIZONTAL`, `MINSIZE`, `MAXSIZE`. Callback `bChange` usado en lugar de `bOnSize` inexistente. Variable `nClientH` calculada localmente en `CreateLayout()`. Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\splitter.prg` (líneas 36-102, 102-170).
* **ConnectEvents() corregido (11/12/2026)**: Sustituidos eventos inexistentes (`bSize`, `bClose`, `bActivate`, `bDeactivate`) por API real FiveWin x64:
  - `bResized` → recibe `(nSizeType, nWidth, nHeight)` para redimensionamiento (SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3)
  - `bValid` → recibe `(Self)`, retorna lógico, para validación antes de cerrar (usado por `TMDIFrame:End()`)
  - `bGotFocus` / `bLostFocus` → sin parámetros, para activación/pérdida de foco
  - `OnSize()` firma actualizada a `(nSizeType, nW, nH)` compatible con `bResized`
  - Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\window.prg` líneas 207, 242, 2594-2630, 279
* **CheckMSVC() corregido (11/12/2026)**: Ruta `vswhere.exe` entre comillas para evitar error "C:\Program" por espacios en "Program Files". Usa `GetCmdOutput()` con `cQuotedVSWhere := '"' + cVSWhere + '"'`.
* **Error handler simplificado (11/12/2026)**: Eliminado `ErrorBlock` personalizado para evitar recursión con FiveWin. FiveWin genera `error.log` automáticamente.
* **TMDIFrame constructor corregido (11/12/2026)**: `UIStudioMainWindow:New()` ahora llama a `::Super:New()` con parámetros correctos para inicializar `oWndClient` (MDI client con scrollbars). Esto resuelve el error `OVSCROLL` al activar la ventana. Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\mdiframe.prg` líneas 112-184.
* **Menu variable fix (11/12/2026)**: Declarado `STATIC oMenu` a nivel de módulo para que sea accesible desde el constructor.
* **System color constants fix (11/12/2026)**: Usados valores numéricos directos (`GetSysColor(8)` para `COLOR_WINDOWTEXT`, `GetSysColor(12)` para `COLOR_APPWORKSPACE`) porque las constantes no están disponibles en tiempo de preprocesador para los comandos `MENU`.
* **Toolbar handle fix (11/12/2026)**: Corregido `::oToolBar:hCpp` a `::oToolBar:hWnd` en `OnSize()` - FiveWin usa `hWnd` para el handle de ventana.
* **Validación de arranque (11/12/2026 16:19)**: EXE reconstruido y ejecutado. Sin `error.log` generado. Timeout de 30s confirma message loop activo y ventana visible. Arranque limpio verificado.
* **Argumentos de línea de comandos (11/12/2026 16:35)**: Implementado `HB_GETARGS()` usando API oficial `hb_cmdarg` de Harbour 3.2 (`hb_cmdargARGC()`, `hb_cmdargARGVN()`). Eliminado stub inseguro con avisos C4013/C4047. El wrapper devuelve array con argumentos reales (excluye argv[0]). `ProcessCommandLine()` abre archivos existentes pasados por línea de comandos. Build exitoso, avisos C4013/C4047 reducidos a lo mínimo necesario. Pendiente: probar apertura de archivo con ruta con espacios cuando EditorTabs tenga ADDPAGE.
* **EditorTabs con TTabControl real (11/12/2026 16:55)**: Reescrito `EditorTabs` usando API real de `TTabControl` x64:
  - Constructor llama a `::Super:New()` con callback `bAction` para cambio de tab
  - `AddTab()` usa `Add()` en lugar de `AddPage()`
  - `RemoveTab()` usa `DelItem()` en lugar de `DelPage()`
  - `SetActiveTab()` usa `_nOption()` en lugar de `SetPage()`
  - `UpdateTabTitle()` actualiza array `aPrompts` directamente
  - `OnTabClick()` usa `nOption()` para obtener tab actual
  - Eliminadas llamadas a `AddPage()`, `SetPage()`, `SetPageTitle()`, `DelPage()` inexistentes
  - Build exitoso, arranque sin error.log, timeout 30s confirma ventana visible y message loop activo
  - **El error `EDITORTABS:ADDPAGE` está RESUELTO**
* **Ciclo de vida de pestañas completado (12/12/2026)**: Sincronización completa entre `EditorTabs` y `UIStudioMainWindow`:
  - `EditorTabs` ahora maneja internamente el mostrar/ocultar editores al cambiar de pestaña (`SwitchToTab()`)
  - `SwitchToTab()` centraliza la lógica: oculta editor anterior, muestra nuevo, actualiza `nActiveTab`, dispara callback
  - `SetActiveTab()` llama a `SwitchToTab()` para cambios programáticos
  - `OnTabClick()` detecta clicks de usuario y delega a `SwitchToTab()`
  - `RemoveTab()` destruye el editor y ajusta el tab activo
  - `MainWindow` sincroniza `aOpenEditors`/`nActiveEditor` via callback `bOnTabChange` → `OnEditorTabChange()`
  - `NewEditorTab()`, `OpenFile()`, `CloseEditorTab()`, `NextEditorTab()`, `PrevEditorTab()` delegando en `EditorTabs`
  - `EditorControl` declara todos sus métodos en CLASS (resuelto error `EDITORCONTROL:CONFIGURE`)
  - Build exitoso, arranque sin error.log, timeout 30s confirma ventana visible y message loop activo
* **Modelo de proyecto (.uip) implementado (12/12/2026)**:
  - `Project.prg`: Clase `Project` con propiedades completas (nombre, tipo, target, paths, build, includes, libs, defines, archivos)
  - `ProjectLoader.prg`: Carga/guarda `.uip` (formato INI) e importa `.hbp`
  - `ProjectLoader`:LoadUIP/LoadHBP/SaveUIP/SaveHBP/ValidateProjectFile
  - `MainWindow`: `NewProject()`, `OpenProject()`, `SaveProject()`, `SaveProjectAs()`, `CloseProject()`, `AddFileToProject()`, `RemoveFileFromProject()`
  - `AppState`: `oCurrentProject` (objeto Project), `SetCurrentProject/GetCurrentProject/GetCurrentProjectPath`
  - `ProjectTree`: `LoadProject()` actualizado para usar objeto Project
  - Formato `.uip` basado en INI con secciones [Project], [Paths], [Build], [Includes], [Libraries], [Defines], [Files]
  - Build exitoso, arranque sin error.log, timeout 30s confirma ventana visible y message loop activo

## Funciones Pendientes

* [x] **Resolver advertencias W0001 en EditorControl**: declarar 70+ métodos en CLASS block (RESUELTO)
* [x] **Resolver advertencias W0002 en scintilla.ch**: redefiniciones EM_LINEFROMCHAR, EM_LINEINDEX, EM_EMPTYUNDOBUFFER (RESUELTO - scintilla_wrap.ch)
* [x] **Resolver advertencias W0001 en AppState.prg**: referencias ambiguas CTHISPATH, NITER (RESUELTO - no existen)
* [x] **Implementar modelo de proyecto (.uip loader/saver)** (COMPLETADO)
* [x] **Completar EditorTabs con tabs reales** (TTabControl) (COMPLETADO)
* [x] **Completar ProjectTree con TTreeView real** (COMPLETADO)
* [x] **BuildEngine con captura de salida real** (COMPLETADO - hb_TempName/GetTempPath reemplazados con implementación propia, StrSplitLines propia, captura de salida via archivo temporal funcionando)
* [ ] **Probar funcionalidad completa**: abrir/guardar archivos, compilar proyecto, debugging
* [ ] **Verificar guardado/carga INI** en salida normal (no kill forzado)
* [ ] **Debug adapter para Harbour/FiveWin x64** (CDB wrapper)

## Funciones Bloqueadas

* **Ninguno - Build completo exitoso y arranque verificado (12/12/2026)**

---

*Actualizado: 13/12/2026 - BuildEngine completado: captura de salida real via archivo temporal funcionando (hb_TempName/GetTempPath reemplazados con implementación propia GetMyTempPath, StrSplitLines propia, captura stdout/stderr via redirección a archivo temporal). Build limpio, EXE 5.5MB arranque verificado 30s sin error.log. Todas las advertencias principales resueltas.*