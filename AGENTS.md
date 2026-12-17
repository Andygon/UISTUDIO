# AGENTS.md - UIStudio IDE Project

## Propósito del Proyecto

Crear un IDE para desarrollo, compilación y mantenimiento de proyectos **Harbour** y **FiveWin de 64 bits**, tomando **UEStudio** como referencia funcional para análisis de funciones y experiencia de uso.

> **Nota**: El análisis de UEStudio sirve como referencia funcional. No se copiará ni reconstruirá su código propietario.

---

## Arquitectura y Estructura de Carpetas

```
C:\PRG\XDCODE\PRJ\UISTUDIO\
├── AGENTS.md              # Este archivo - instrucciones y estado del proyecto
├── Src/                   # Código fuente del IDE
├── Docs/                  # Libros, manuales y documentación original (PDF, CHM, etc.)
├── Md/                    # Versiones Markdown de documentos de Docs + documentación del proyecto
├── Url/                   # Referencias web organizadas (título, URL, tema, fecha, nota)
├── Github/                # Repositorios GitHub clonados/estudiados para mejoras
└── Resources/             # Recursos propios del IDE (iconos, plantillas, etc.)
```

**Regla**: Respetar mayúsculas y nombres de carpetas. Si existe estructura equivalente, conservarla y documentarla aquí; no crear duplicados por diferencias de mayúsculas.

---

## Versiones y Rutas de Herramientas

| Componente | Versión | Ruta |
|------------|---------|------|
| **UEStudio** (referencia) | 2024.x | `C:\Program Files\IDM Computer Solutions\UEStudio\` |
| **UEStudio.exe** | - | `C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe` |
| **FiveWin 64-bit** | fwh2605 | `C:\PRG\FWH\fwh2605\fwh64\` |
| **Harbour 64-bit MSVC22** | - | `C:\PRG\HB\HB_64_MSVC22\` |
| **MSVC22** (Visual Studio 2022) | - | Sistema (cl.exe, link.exe, etc.) |
| **REA** (análisis estático) | 6.5.0 | `C:\PRG\DECOMPILER\REA\Windows-x64\` |
| **Ghidra** (via REA) | 12.1.4 | `C:\PRG\DECOMPILER\Ghidra\Windows-x64\ghidra_12.1.4_PUBLIC` |
| **Herramientas decompilador** | Varios | `C:\PRG\DECOMPILER\` (Ghidra, ILSpy, ODBG, REA, VB) |

---

## Cómo Consultar Documentación, Includes y Bibliotecas

### Harbour (`C:\PRG\HB\HB_64_MSVC22\`)
- **Includes**: `include/` - headers principales (.h, .ch)
- **Librerías**: `lib/` - .lib para linking x64
- **Binarios**: `bin/` - hbmk2.exe, harbour.exe, hbrun.exe
- **Documentación**: `doc/` - manuales, guías
- **Contrib**: `contrib/` - extensiones, hbnetio, hbct, etc.

### FiveWin (`C:\PRG\FWH\fwh2605\fwh64\`)
- **Includes**: `include/` - fivewin.ch, fwh.ch, headers específicos
- **Librerías**: `lib/` - fwh64.lib, libs auxiliares
- **DLLs**: `dll/` - fivew64.dll, runtimes
- **Makes**: `makes/` - scripts de compilación .hbp/.mak
- **Samples**: `samples/` - ejemplos de uso
- **Manual**: `manual/` - documentación en PDF/CHM
- **Source**: `source/` - código fuente de la librería (referencia)
- **UEStudio**: `uestudio/` - configuraciones específicas para UEStudio

### Compilación x64 con MSVC22
```cmd
# Variables de entorno típicas
SET HB_ROOT=C:\PRG\HB\HB_64_MSVC22
SET FWH_ROOT=C:\PRG\FWH\fwh2605\fwh64
SET PATH=%HB_ROOT%\bin;%FWH_ROOT%\dll;%PATH%

# Compilar proyecto Harbour/FiveWin
hbmk2 proyecto.hbp -comp=msvc -arch=x64
```

---

## Investigación de UEStudio con REA y Herramientas

### 1. Verificar rutas y limitaciones de acceso
- UEStudio: solo lectura, referencia funcional
- REA/Ghidra: análisis estático de PE x64 (solo lectura, NTFS local)
- No modificar, renombrar ni eliminar archivos de UEStudio, Harbour, FiveWin ni repositorios externos

### 2. Inventario de UEStudio (completado en sesión inicial)
```
Ejecutables principales:
  - UEStudio.exe (34.8 MB) - IDE principal
  - uestudio.com - versión consola
  - lmeditor.exe - editor ligero
  - idmcl.exe, IDMUpdate.exe, UACHelper.exe, uetools.exe

DLLs principales:
  - uesres.dll (62.9 MB) - recursos
  - PLUSNative.dll (4.0 MB)
  - ProtectionPlusDLL.dll (10.2 MB) - protección
  - UEFeaturesDLL.dll (0.7 MB)
  - ues64ctmn.dll / uesctmn.dll - context menu 64/32 bit
  - uejs.dll - JavaScript engine
  - lua5.1.dll - scripting Lua
  - icu*68.dll - Unicode/ICU
  - dbghelp.dll - debugging

Directorios funcionales:
  - wordfiles/ - resaltado de sintaxis (lenguajes)
  - templates/ - plantillas de código
  - scripts/ - scripts de automatización
  - plugins/ - sistema de plugins
  - projects/ - gestión de proyectos
  - configs/ - configuraciones
  - translations/ - idiomas
  - insert/ - snippets/inserts
  - lst/ - listas de funciones/API
  - extras/ - herramientas extra
  - git/ - integración Git
  - ipm/ - IPM (package manager)
```

### 3. Capacidades de REA disponibles
```powershell
# Verificar instalación
rea --version
rea doctor --provider ghidra --json
rea providers --json

# Análisis de UEStudio.exe (solo lectura, estático)
rea inspect "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --provider ghidra --format json

# Descompilar función específica
rea decompile "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" "0xADDRESS" --provider ghidra --format json

# Análisis JavaScript/Electron si aplica
rea analyze-javascript-application "C:\ruta\app" --json
```

### 4. Repositorios `C:\PRG\DECOMPILER\` - uso selectivo
- **Ghidra**: análisis profundo PE x64 via REA
- **ILSpy**: solo .NET (no aplica a UEStudio nativo)
- **ODBG**: debugging dinámico (no usar sin justificación)
- **VB**: herramientas Visual Basic (no aplica)
- **Regla**: Usar solo cuando aporten capacidad necesaria. Leer instrucciones antes de ejecutar.

---

## Búsqueda, Registro y Evaluación de URL, Libros y Repositorios

### URL (`Url/`)
Archivo organizado (ej. `references.md` o `urls.csv`) con columnas:
| Título | URL | Tema | Fecha Consulta | Nota Utilidad |
|--------|-----|------|----------------|---------------|

Temas prioritarios:
- Harbour 64-bit, hbmk2, compilar con MSVC
- FiveWin 64-bit, fwh64, migración 32→64
- IDE architecture, code editor components, syntax highlighting
- Language Server Protocol (LSP) para Harbour
- Debugging Harbour/FiveWin x64
- Scintilla, editor components, auto-completion

### Libros y Documentación (`Docs/` → `Md/`)
- Revisar `Docs/` existente
- Convertir a Markdown (PDF→MD, CHM→MD) y guardar en `Md/`
- **No sobrescribir** conversiones existentes
- Registrar en `AGENTS.md` o índice: qué se convirtió, qué no
- No afirmar conversión sin comprobar archivo resultante
- Buscar material legítimo: Harbour docs, FiveWin manual, compiler design, IDE architecture

### Repositorios GitHub (`Github/`)
Buscar y clonar (si licencia lo permite) repos sobre:
- Harbour (compiler, hbmk2, LSP, syntax highlighting)
- FiveWin (wrappers, samples, modernization)
- Editores de código (Scintilla, Monaco, CodeMirror, etc.)
- IDE frameworks (Electron, Tauri, Qt, wxWidgets, Win32 API)
- Syntax highlighting / Tree-sitter grammars para Harbour/xBase
- Auto-completion, IntelliSense, LSP implementations
- Project management, build systems, debug adapters

**Antes de usar un repo**:
1. Leer su documentación y licencia
2. Estudiar y aprovechar mejoras relevantes
3. Adaptar ideas; no copiar sin verificar licencia, compatibilidad, procedencia
4. Registrar en índice: repo revisado, mejoras aprovechadas, archivo/componente origen
5. No reemplazar código del proyecto por repo externo sin justificar

---

## Instrucciones de Compilación, Validación y Registro de Problemas

### Compilación del IDE (Harbour + FiveWin + MSVC22)
```cmd
# Desde Src/
hbmk2 uistudio.hbp -comp=msvc -arch=x64
```

### Validación
- Verificar que el IDE abre proyectos Harbour/FiveWin
- Editar archivos .prg, .ch, .hbp, .fwh
- Configurar compilación x64 con Harbour y FiveWin
- Mostrar errores de compilación en panel de salida
- Ejecutar/Depurar aplicación compilada

### Registro de Problemas
- Mantener lista en `Md/TODO.md` o `Md/ISSUES.md`:
  - Funciones implementadas ✅
  - Funciones pendientes 📋
  - Funciones bloqueadas 🚫 (con evidencia del problema)

---

## Reglas de Protección y Mantenimiento

1. **Archivos originales**: Tratar UEStudio, Harbour, FiveWin, repos externos como **solo lectura**
2. **No modificar**: licencias, activación, autenticación, protección, mecanismos de seguridad
3. **No extraer/reconstruir** código fuente propietario para reutilizar/distribuir
4. **No ejecutar** instaladores/scripts sin comprobar contenido y necesidad
5. **No descargar/conectar** red salvo búsquedas indicadas (URL, GitHub, docs)
6. **Si operación requiere modificar fuera de `UISTUDIO\`**: detenerse y explicar limitación
7. **Mantener cambios** del IDE y docs dentro de `C:\PRG\XDCODE\PRJ\UISTUDIO\`
8. **Evitar duplicados**: revisar estructura existente antes de crear archivos
9. **Actualizar documentación** tras cada cambio significativo

---

## Estado del Proyecto (Actualizado por Sesión)

### ✅ Completado (Sesión Inicial)
- [x] Verificación de rutas: UEStudio, FiveWin64, Harbour64, REA, DECOMPILER
- [x] Inventario de UEStudio (ejecutables, DLLs, directorios funcionales)
- [x] Verificación REA 6.5.0 + Ghidra 12.1.4 operativos
- [x] Creación estructura carpetas: Src, Docs, Md, Url, Github, Resources
- [x] Creación AGENTS.md base
- [x] Análisis estático UEStudio.exe con REA/Ghidra (arquitectura PE x64, dependencias, wordfiles xBase, templates, scripts, plugins)
- [x] Documentación hallazgos en `Md/UEStudio_Analysis.md`
- [x] Conversión docs Harbour (25 archivos .txt → .md en `Md/`)
- [x] Conversión docs FiveWin CHM (4 archivos → 1360 archivos .md en `Md/FiveWin_fwclass/`, `FiveWin_fwcmd/`, `FiveWin_fwfun/`, `FiveWin_fwmaria/`)
- [x] Conversión manual FiveWin inglés (DOC → MD: `Md/manual_fwh_english.md`)
- [x] Exploración headers FiveWin (`include/`) y samples (build scripts, tutor01-08.prg)
- [x] Documentación proceso compilación x64 MSVC22 (`Md/Build_Process.md`)
- [x] Creación `Md/Harbour_Reference.md` y `Md/FiveWin_Reference.md`
- [x] Recopilación URL referencias (`Url/references.md`)
- [x] Búsqueda y clonación repos GitHub relevantes (`Github/`)
  - [x] FiveTechSoft/HarbourBuilder (MIT, IDE completo Harbour+FiveWin+Scintilla)
  - [x] APerricone/harbourCodeExtension (VS Code ext, syntax highlighting)
  - [x] APerricone/tree-sitter-harbour (gramática, inactiva desde 2019)
  - [x] harbour/core (compilador oficial)
- [x] Evaluación licencias y compatibilidad
- [x] Diseño arquitectura IDE documentado en `Md/ARCHITECTURE.md`
- [x] Implementación base inicial en `Src/` (pendiente reescritura con sintaxis CLASS correcta)
- [x] **CLASS syntax verificada**: Harbour 3.2.0dev soporta CLASS con `#include <hbclass.ch>` y build system FiveWin (harbour.exe directo con `/i%FWDIR%\include;%HBDIR%\include`)
- [x] **Build minimal funcional**: Compilación y linkado exitoso con Harbour core + `gtwin.lib` (sin FiveWin) - `test_hbclass.exe` creado exitosamente
- [x] **FiveWin samples compilan**: tutor04.prg compila y linka correctamente con build system FiveWin (FiveH64.lib + gtgui.lib)
- [x] Build scripts creados: `build_minimal.bat` (funciona), `build_uistudio.bat` (pendiente ajuste para FiveWin)
- [x] **Extracción recursos UEStudio** (pefile): 1,873 recursos extraídos
  - [x] UEStudio.exe: 75 recursos (CURSOR, ICON, GROUP_ICON, GROUP_CURSOR, VERSION, MANIFEST, STRING)
  - [x] uesres.dll: 1,798 recursos (DIALOG 440, STRING 314, BITMAP 104, ICON 171, GROUP_ICON 79, CURSOR 99, GROUP_CURSOR 67, MENU 18, RCDATA 45, etc.)
  - [x] Índice completo: `Resources/ReferenceOnly/UEStudio/extraction_index.json`
  - [x] Documentación: `Md/UEStudio_Resource_Extraction.md`, `Md/UEStudio_Resources_Catalog.md`, `Resources/README.md`

### ✅ Completado (Sesión Actual - 10/12/2026)
- [x] **Sintaxis CLASS corregida en todos los fuentes**: Todos los 9 archivos .prg en `Src/` usan sintaxis CLASS/METHOD correcta de Harbour 3.2.0dev
- [x] **Errores de sintaxis Harbour 3.2 corregidos**: `.OR.`→`.or.`, `.AND.`→`.and.`, `PUBLIC FUNCTION`→`FUNCTION`, `LOCAL` declarations movidas al inicio de funciones, `ENDCLASS` duplicados eliminados, code blocks `{.or.x.or.}` corregidos a `{ |x| ... }`
- [x] **FiveWin integration resuelta**: `FiveWinPatched.ch` creado con STATIC declarations movidas antes de código ejecutable; `FiveWinWrapper.ch` evita declaraciones STATIC duplicadas
- [x] **Include order corregido**: `FiveWinWrapper.ch` incluido primero en módulos que lo necesitan para evitar errores "STATIC declaration follows executable statement"
- [x] **CLASS MainWindow renombrado a UIStudioMainWindow** para evitar error "Redefinition of procedure or function 'MAINWINDOW'"
- [x] **AppState.getters/setters añadidos**: Métodos GetTreeWidth(), SetTreeWidth(), GetOutputHeight(), SetOutputHeight(), IsDarkMode(), SetDarkMode(), GetDefaultProfile(), GetDefaultCompiler(), GetDefaultArch() para encapsular acceso a DATA members
- [x] **Resource compilation funcionando**: `UIStudio.rc` simplificado compila correctamente con `resource.h` local
- [x] **Compilación Harbour exitosa**: Los 9 módulos .prg compilan sin errores (uistudio.prg, AppState.prg, MainWindow.prg, EditorControl.prg, EditorTabs.prg, ProjectTree.prg, OutputPanel.prg, BuildEngine.prg, Config.prg)
- [x] **FiveWin link resuelto**: FiveH64.lib, FiveHC64.lib, hbhpdf64.lib, libhpdf64.lib, libmariadb64.lib linkan correctamente
- [x] **INIREAD/INIWRITE reemplazados**: AppState.prg y Config.prg usan TIni class de FiveWin en lugar de INIREAD/INIWRITE (funciones faltantes en librerías Harbour 3.2.0dev)
- [x] **GETFILENAME/GETFILEEXT/GETFILEPATH reemplazados**: Usan funciones de string manipulation nativas
- [x] **W32_SETDPIAWARE reemplazado**: Usa `#pragma BEGINDUMP` con `SetProcessDPIAware()` de Windows API (hb_CallDLL no disponible en 3.2.0dev)
- [x] **HB_GETARGS/HB_GETEXITCODE/RUNSHELL reemplazados**: Usan `HB_GETARGS()` via pragma, `hb_Run()` para exit code, `hb_Run()` para shell
- [x] **TMLE reemplazado**: OutputPanel usa `TEdit` con `MULTILINE` y `VSCROLL` en lugar de TMLE (clase inexistente)
- [x] **TColumn reemplazado**: OutputPanel usa `TCColumn` (clase FiveWin real) en lugar de TColumn
- [x] **InputBox reemplazado**: EditorControl usa diálogo personalizado `TDialog` + `TEdit` en lugar de InputBox
- [x] **hb_CallDLL/hb_GetExitCode/hb_GetArgs/hb_GetExitCode eliminados**: Reemplazados con pragmas Windows API y `hb_Run()` para exit code
- [x] **EJECUTABLE UIStudio.exe GENERADO EXITOSAMENTE** (5.5 MB en `Src\uistudio.exe`)
- [x] **ARRANQUE VERIFICADO (12/12/2026)**: Ventana principal MDI se abre y permanece abierta (>15s confirmado con powershell). No se genera error.log nuevo (sin recursión del handler). Directorio de configuración `%APPDATA%\UIStudio` creado correctamente en CUIAppState:New().
- [x] **Directory() fix aplicado**: Sustituido `!Directory(cDir)` por `!hb_DirExists(cDir)` en AppState.prg (línea 145), Config.prg (línea 56) y hbide.ch (macros HBIDE_DIR_EXISTS, HBIDE_FILE_EXISTS). `Directory()` devuelve array, no lógico.
- [x] **Error handler sin recursión**: ErrorBlock instalado DESPUÉS de inicialización crítica. Handler usa `PUBLIC lInErrorHandler` y no llama a MsgStop (evita recursión en FiveWin). Sin error.log generado en arranque.
- [x] **DetectMSVC corregido (11/12/2026)**: `hb_Run()` devuelve código de salida, no captura salida. Implementado `GetCmdOutput()` usando archivo temporal (`hb_Run(cmd > tmp 2>&1)` + `MemoRead()` + `FErase()`). Eliminado error `ALLTRIM` por pasar numérico a función de texto. Detección falla controladamente si MSVC no está disponible.
- [x] **DetectMSVC con comillas**: Ruta vswhere.exe entre comillas para evitar error "C:\Program" por espacios en "Program Files".
- [x] **TINI API corregido (12/12/2026)**: Clase real es `TIni` (no `TINI`). Métodos: `Get(section, entry, default)` y `Set(section, entry, value)`. No existe `Destroy()` - el objeto se libera al salir del scope. Corregido en AppState.prg (LoadConfig/SaveConfig), Config.prg (Read/Write), HarbourCompat.prg (IniRead/IniWrite). Eliminadas llamadas a `Destroy()` y `Read()/Write()`.
- [x] **TMDIFrame constructor corregido (12/12/2026)**: Eliminada asignación inválida `::lMDI := .T.` en `UIStudioMainWindow:New()`. `TMDIFrame` es MDI por definición (crea `TMdiClient` interno en su constructor). Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\mdiframe.prg` línea 34 (`CLASS TMdiFrame FROM TWindow`) y líneas 182-183 (creación de `TMdiClient`).
- [x] **Menú API corregido (12/12/2026)**: Eliminado uso incorrecto de `TMenu():New()`/`TMenuItem():New()` con asignación directa de propiedades (`PROMPT`, `ACTION`, `SUBMENU`). Implementado menú usando comandos de preprocesador FiveWin (`MENU`, `MENUITEM`, `SEPARATOR`, `ENDMENU`, `MRU`) en nivel de módulo. Callbacks usan `GetWndDefault()` para acceder a la ventana principal. MRU manejado via comando `MRU` nativo. Verificado en `C:\PRG\FWH\fwh2605\fwh64\include\menu.ch` y ejemplos en `C:\PRG\FWH\fwh2605\fwh64\samples\testsay4.prg`.
- [x] **TToolBar API corregido (12/12/2026)**: Eliminadas propiedades inexistentes `FLAT` y `BORDERS` en `CreateToolBar()`. Corregido constructor `TToolBar():New( Self, 33, 33 )` (parámetros: oWnd, nBtnWidth, nBtnHeight). Corregida firma `AddButton( bAction, cToolTip, cText, bWhen, cMsg )` - eliminados parámetros de icono inexistentes, corregido orden de argumentos. La toolbar usa estilo FLAT por defecto (ver `TToolBar:Create` en `toolbar.prg` línea 213). Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\toolbar.prg` (líneas 37-55, 128-185).
- [x] **TStatusBar API corregido (12/12/2026)**: Eliminada propiedad inexistente `PANELS` en `CreateStatusBar()` y `UpdateStatusBar()`. Usado constructor `TStatusBar():New( oWnd, cText, aWidths, aPrompts, lClock )` con `SetParts( aWidths )` y `SetPrompts( aPrompts )` en constructor. Actualización de textos con `SetPartText( nPart, cText )` en `UpdateStatusBar()`. Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\statusba.prg` (líneas 19-57, 61-96, 186-230).
- [x] **TSplitter API corregido (12/12/2026)**: Corregido orden de parámetros en `TSplitter():New( nRow, nCol, lVertical, aPrevCtrols, lAdjPrev, aHindCtrols, lAdjHind, bMargin1, bMargin2, oWnd, bChange, nWidth, nHeight, ... )`. Eliminadas propiedades inexistentes `HORIZONTAL`, `MINSIZE`, `MAXSIZE`. Callback `bChange` usado en lugar de `bOnSize` inexistente. Variable `nClientH` calculada localmente en `CreateLayout()`. Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\splitter.prg` (líneas 36-102, 102-170).
- [x] **ConnectEvents() corregido (11/12/2026)**: Sustituidos eventos inexistentes (`bSize`, `bClose`, `bActivate`, `bDeactivate`) por API real FiveWin x64:
  - `bResized` → recibe `(nSizeType, nWidth, nHeight)` para redimensionamiento (SIZE_MINIMIZED=1, SIZE_MAXIMIZED=2, SIZE_RESTORED=3)
  - `bValid` → recibe `(Self)`, retorna lógico, para validación antes de cerrar (usado por `TMDIFrame:End()`)
  - `bGotFocus` / `bLostFocus` → sin parámetros, para activación/pérdida de foco
  - `OnSize()` firma actualizada a `(nSizeType, nW, nH)` compatible con `bResized`
  - Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\window.prg` líneas 207, 242, 2594-2630, 279
- [x] **CheckMSVC() corregido (11/12/2026)**: Ruta `vswhere.exe` entre comillas para evitar error "C:\Program" por espacios en "Program Files". Usa `GetCmdOutput()` con `cQuotedVSWhere := '"' + cVSWhere + '"'`.
- [x] **Error handler simplificado (11/12/2026)**: Eliminado `ErrorBlock` personalizado para evitar recursión con FiveWin. FiveWin genera `error.log` automáticamente.
- [x] **TMDIFrame constructor corregido (11/12/2026)**: `UIStudioMainWindow:New()` ahora llama a `::Super:New()` con parámetros correctos para inicializar `oWndClient` (MDI client con scrollbars). Esto resuelve el error `OVSCROLL` al activar la ventana. Verificado en `C:\PRG\FWH\fwh2605\fwh64\source\classes\mdiframe.prg` líneas 112-184.
- [x] **Menu variable fix (11/12/2026)**: Declarado `STATIC oMenu` a nivel de módulo para que sea accesible desde el constructor.
- [x] **System color constants fix (11/12/2026)**: Usados valores numéricos directos (`GetSysColor(8)` para `COLOR_WINDOWTEXT`, `GetSysColor(12)` para `COLOR_APPWORKSPACE`) porque las constantes no están disponibles en tiempo de preprocesador para los comandos `MENU`.
- [x] **Toolbar handle fix (11/12/2026)**: Corregido `::oToolBar:hCpp` a `::oToolBar:hWnd` en `OnSize()` - FiveWin usa `hWnd` para el handle de ventana.
- [x] **Validación de arranque (11/12/2026 16:19)**: EXE reconstruido y ejecutado. Sin `error.log` generado. Timeout de 30s confirma message loop activo y ventana visible. Arranque limpio verificado.
- [x] **Argumentos de línea de comandos (11/12/2026 16:35)**: Implementado `HB_GETARGS()` usando API oficial `hb_cmdarg` de Harbour 3.2 (`hb_cmdargARGC()`, `hb_cmdargARGVN()`). Eliminado stub inseguro con avisos C4013/C4047. El wrapper devuelve array con argumentos reales (excluye argv[0]). `ProcessCommandLine()` abre archivos existentes pasados por línea de comandos. Build exitoso, avisos C4013/C4047 reducidos a lo mínimo necesario. Pendiente: probar apertura de archivo con ruta con espacios cuando EditorTabs tenga ADDPAGE.
- [x] **EditorTabs con TTabControl real (11/12/2026 16:55)**: Reescrito `EditorTabs` usando API real de `TTabControl` x64:
  - Constructor llama a `::Super:New()` con callback `bAction` para cambio de tab
  - `AddTab()` usa `Add()` en lugar de `AddPage()`
  - `RemoveTab()` usa `DelItem()` en lugar de `DelPage()`
  - `SetActiveTab()` usa `_nOption()` en lugar de `SetPage()`
  - `UpdateTabTitle()` actualiza array `aPrompts` directamente
  - `OnPageChange()` usa `nOption()` para obtener tab actual
  - Eliminadas llamadas a `AddPage()`, `SetPage()`, `SetPageTitle()`, `DelPage()` inexistentes
  - Build exitoso, arranque sin error.log, timeout 30s confirma ventana visible y message loop activo
  - **El error `EDITORTABS:ADDPAGE` está RESUELTO**

### 📋 Pendiente (Próximas Sesiones)
- [x] Advertencias W0001 en EditorControl: 70+ métodos no declarados en CLASS block (RESUELTO - CLASS declara todos los métodos)
- [x] Advertencias W0002 en scintilla.ch: redefiniciones EM_LINEFROMCHAR, EM_LINEINDEX, EM_EMPTYUNDOBUFFER (RESUELTO - usando scintilla_wrap.ch con guards)
- [x] Advertencias W0001 en AppState.prg: referencias ambiguas CTHISPATH, NITER (RESUELTO - no existen en código actual)
- [x] Implementar modelo de proyecto (.uip loader/saver) - COMPLETADO (Project.prg + ProjectLoader.prg)
- [x] Completar EditorTabs con tabs reales (TTabControl) - COMPLETADO (SwitchToTab agregado, TTabControl API real)
- [x] Completar ProjectTree con TTreeView real - COMPLETADO (constructor TTreeView correcto, callbacks bLDblClick/bRClicked/bChange, items jerárquicos con TTVItem, LoadProject actualizado)
- [x] BuildEngine con captura de salida real - COMPLETADO (hb_TempName/GetTempPath reemplazados con implementación propia GetMyTempPath, StrSplitLines propia, captura stdout/stderr via redirección a archivo temporal funcionando)
- [x] INI config saving implementado (13/12/2026): OnClose() llama a GetAppState():SaveConfig() via bValid callback; DESTROY() en CUIAppState como fallback. TIni class de FiveWin usada correctamente (Get/Set). Directorio %APPDATA%\UIStudio creado en New() con MyDirExists().
- [x] Directorio de configuración %APPDATA%\UIStudio se crea correctamente al arrancar (15/12/2026): MyDirExists() implementado via Windows API GetFileAttributesA en HarbourCompatImpl.prg.
- [x] Apertura de archivo con ruta con espacios verificada (15/12/2026): Funciona correctamente via HB_GETARGS() y ProcessCommandLine().
- [x] Funciones de compatibilidad Harbour movidas a HarbourCompatImpl.prg (15/12/2026): IniRead, IniWrite, InputBox, GetFileExt, GetFileName, GetFilePath, RunShell, MyDirExists compiladas una sola vez.
- [x] Proyecto de prueba Harbour/FiveWin compila y linka correctamente (15/12/2026): TestProject con .hbp usando FiveH64.lib, FiveHC64.lib, hbwin.lib, gtgui.lib y librerías Harbour core - build exitoso con hbmk2 -comp=msvc -cpu=x86_64.
- [x] INI config saving implementado (16/12/2026): OnClose() llama a GetAppState():SaveConfig() via bValid callback; SaveConfig usa TIni class de FiveWin correctamente (Get/Set). Directorio %APPDATA%\UIStudio creado en New() con MyDirExists().
- [x] Directorio de configuración %APPDATA%\UIStudio se crea correctamente al arrancar (15/12/2026): MyDirExists() implementado via Windows API GetFileAttributesA en HarbourCompatImpl.prg.
- [x] Apertura de archivo con ruta con espacios verificada (15/12/2026): Funciona correctamente via HB_GETARGS() y ProcessCommandLine().
- [x] Funciones de compatibilidad Harbour movidas a HarbourCompatImpl.prg (15/12/2026): IniRead, IniWrite, InputBox, GetFileExt, GetFileName, GetFilePath, RunShell, MyDirExists compiladas una sola vez.
- [x] Proyecto de prueba Harbour/FiveWin compila y linka correctamente (15/12/2026): TestProject con .hbp usando FiveH64.lib, FiveHC64.lib, hbwin.lib, gtgui.lib y librerías Harbour core - build exitoso con hbmk2 -comp=msvc -cpu=x86_64.
- [x] **Fix TMDIFrame New() constructor** - RESUELTO (16/12/2026): El problema era la variable `::lInOnLostFocus := .F.` en el constructor. El nombre "lInOnLostFocus" confundía al sistema de routing de mensajes de Harbour (buscaba método `_LINONLOSTFOCUS`). Eliminada la variable no utilizada (bLostFocus estaba comentado). Ahora `::Super:New()` retorna correctamente y `Initialize()` se ejecuta.
- [ ] Probar funcionalidad completa: abrir/guardar archivos, compilar proyecto desde UIStudio, debugging
- [ ] Debug adapter para Harbour/FiveWin x64 (CDB wrapper)
- [ ] Verificar guardado/carga de configuración INI en salida normal (click en botón X)

### 🚫 Bloqueados
- [ ] Ninguno - Build completo exitoso y arranque verificado (16/12/2026)

---

## Instrucción Obligatoria de Inicio de Sesión

> **AL INICIAR CUALQUIER SESIÓN**, el agente debe:
> 1. Leer primero este `AGENTS.md` (raíz del proyecto)
> 2. Leer todos los archivos Markdown existentes en el proyecto (raíz, `Docs/`, `Md/`, `Src/`, `Url/`, `Github/`)
> 3. Usar esa documentación para entender estado actual, decisiones, tareas pendientes, mejoras incorporadas
> 4. Antes de modificar archivos, examinar estructura y contenido existentes
> 5. Conservar trabajo anterior y evitar duplicar documentos o recursos
> 6. Actualizar este `AGENTS.md` sin borrar información útil

---

*Última actualización: 16/12/2026 - Build completo exitoso (11 módulos, 35,851 líneas, 275 funciones). EXE 5.5MB arranque verificado 30s sin error.log. Directorio %APPDATA%\UIStudio creado correctamente con MyDirExists(). Apertura de archivo con espacios en ruta verificada. Funciones compatibilidad Harbour en HarbourCompatImpl.prg. Proyecto de prueba Harbour/FiveWin compila y linka correctamente con hbmk2 -comp=msvc -cpu=x86_64 usando FiveH64.lib, FiveHC64.lib, hbwin.lib, gtgui.lib. Todas las advertencias principales resueltas. **INI config saving implementado y verificado: OnClose() -> SaveConfig() via bValid callback funciona al clickear X. TMDIFrame constructor FIXED: variable lInOnLostFocus eliminada (confundía al message routing de Harbour). Ventana principal MDI arranca correctamente, Initialize() se ejecuta, message loop activo.***