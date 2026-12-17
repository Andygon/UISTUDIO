# Proceso de Compilación x64 - Harbour + FiveWin + MSVC22

**Fecha**: 10/12/2026  
**Basado en**: Scripts oficiales FiveWin (`buildh64.bat`, `buildh32.bat`) y `hbmk2`

---

## Variables de Entorno Requeridas

```cmd
SET HB_ROOT=C:\PRG\HB\HB_64_MSVC22
SET FWH_ROOT=C:\PRG\FWH\fwh2605\fwh64
SET PATH=%HB_ROOT%\bin\win\msvc64;%FWH_ROOT%\dll;%PATH%
```

### Directorios Clave

| Variable | Directorio | Contenido |
|----------|------------|-----------|
| `HB_ROOT` | `C:\PRG\HB\HB_64_MSVC22` | Harbour 64-bit MSVC22 |
| `HB_BIN` | `%HB_ROOT%\bin\win\msvc64` | harbour.exe, hbmk2.exe, hbrun.exe |
| `HB_INC` | `%HB_ROOT%\include` | Headers Harbour (.h, .ch) |
| `HB_LIB` | `%HB_ROOT%\lib\win\msvc64` | Librerías .lib Harbour |
| `FWH_ROOT` | `C:\PRG\FWH\fwh2605\fwh64` | FiveWin 64-bit |
| `FWH_INC` | `%FWH_ROOT%\include` | Headers FiveWin (fivewin.ch, fwh.ch, etc.) |
| `FWH_LIB` | `%FWH_ROOT%\lib` | Librerías .lib FiveWin (FiveH64.lib, FiveHC64.lib) |
| `FWH_DLL` | `%FWH_ROOT%\dll` | DLLs runtime (fivew64.dll, etc.) |
| `MSVC_ROOT` | VS2022 Community | cl.exe, link.exe, rc.exe, vcvarsall.bat |

---

## Método 1: hbmk2 (Recomendado - Portable)

### Proyecto Simple (.hbp)

```text
# MiAplicacion.hbp - Archivo de proyecto hbmk2
# Compilar: hbmk2 MiAplicacion.hbp -comp=msvc -arch=x64

# Configuración general
-inc                    # Build incremental
-gui                    # Aplicación GUI (no consola)
-mt                     # Multi-thread
-winuni                 # Unicode (Wide)
-oMiAplicacion          # Nombre salida
-target=win             # Plataforma Windows
-comp=msvc              # Compilador MSVC
-cpu=x86_64             # Arquitectura 64-bit

# Includes
-i%FWH_ROOT%\include
-i%HB_ROOT%\include

# Librerías FiveWin
-lFiveH64
-lFiveHC64
-lhbhpdf64
-llibhpdf64
-llibmariadb64

# Librerías Harbour (auto-detectadas, pero se pueden forzar)
-lhbrtl
-lhbvm
-lgtgui
-lhblang
-lhbmacro
-lhbrdd
-lrddntx
-lrddcdx
-lrddfpt
-lhbsix
-lhbdebug
-lhbcommon
-lhbpp
-lhbcpage
-lhbwin
-lhbct
-lhbziparc
-lhbmzip
-lhbzlib
-lhbpcre
-lxhb
-lpng
-lhbtip
-lhbzebra
-lhbcurl
-llibcurl

# Librerías Sistema Windows
-lkernel32
-luser32
-lgdi32
-lwinspool
-lcomctl32
-lcomdlg32
-ladvapi32
-lshell32
-lole32
-loleaut32
-luuid
-lodbc32
-lodbccp32
-liphlpapi
-lmpr
-lversion
-lwsock32
-lmsimg32
-loledlg
-lpsapi
-lgdiplus
-lwinmm
-lvfw32
-lws2_32
-lstrmiids
-lucrt
-lUxTheme

# Fuentes
main.prg
funciones.prg
# ... más .prg

# Recursos (opcional)
# MiAplicacion.rc
```

### Compilar con hbmk2

```cmd
# Configurar entorno MSVC x64
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64

# Compilar proyecto
hbmk2 MiAplicacion.hbp

# O con opciones en línea de comandos
hbmk2 main.prg -comp=msvc -arch=x64 -gui -mt -winuni -inc -oMiApp ^
    -i%FWH_ROOT%\include -i%HB_ROOT%\include ^
    -lFiveH64 -lFiveHC64 -lhbhpdf64 -llibhpdf64 ^
    -lhbrtl -lhbvm -lgtgui -lhblang -lhbmacro -lhbrdd ^
    -lrddntx -lrddcdx -lrddfpt -lhbsix -lhbdebug -lhbcommon ^
    -lhbpp -lhbcpage -lhbwin -lhbct -lhbziparc -lhbmzip -lhbzlib ^
    -lhbpcre -lxhb -lpng -lhbtip -lhbzebra -lhbcurl -llibcurl ^
    -lkernel32 -luser32 -lgdi32 -lwinspool -lcomctl32 -lcomdlg32 ^
    -ladvapi32 -lshell32 -lole32 -loleaut32 -luuid -lodbc32 -lodbccp32 ^
    -liphlpapi -lmpr -lversion -lwsock32 -lmsimg32 -loledlg -lpsapi ^
    -lgdiplus -lwinmm -lvfw32 -lws2_32 -lstrmiids -lucrt -lUxTheme
```

---

## Método 2: Script Batch Tradicional (Como FiveWin Oficial)

### `build64.bat` (Adaptado de `buildh64.bat`)

```bat
@ECHO OFF
CLS
ECHO ================================================================
ECHO  UIStudio Build x64 - Harbour + FiveWin + MSVC22
ECHO ================================================================

if A%1 == A GOTO :SYNTAX
if NOT EXIST %1.prg GOTO :NOEXIST

@set oldpath=%Path%
@set oldinclude=%include%
@set oldlib=%lib%
@set oldlibpath=%libpath%
@set current_dir=%cd%
setlocal

REM Configurar entorno MSVC x64
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64

REM Directorios (ajustar según instalación)
if "%FWDIR%" == "" set FWDIR=C:\PRG\FWH\fwh2605\fwh64
if "%HBDIR%" == "" set HBDIR=C:\PRG\HB\HB_64_MSVC22

ECHO Compilando %1.prg ...

set hdir=%HBDIR%
set hdirl=%hdir%\lib\win\msvc64

@cd %current_dir%

REM 1. Compilar Harbour -> C
%hdir%\bin\win\msvc64\harbour %1 /n /i%fwdir%\include;%hdir%\include /w /p /d__64__ %2 %3 > comp.log 2> warnings.log
IF ERRORLEVEL 1 GOTO COMPILEERROR
@type comp.log
@type warnings.log

REM 2. Compilar C -> OBJ (MSVC cl.exe)
cl -TC -W3 -O2 -c -I%hdir%\include -D_WIN64 -D__FLAT__ -I%fwdir%\include %1.c
IF ERRORLEVEL 1 GOTO COMPILEERROR

:ENDCOMPILE

REM 3. Compilar recursos (si existe .rc)
IF EXIST %1.rc rc -r -D__64__ %1

REM 4. Preparar archivo de respuesta para linker
echo %1.obj  > msvc.tmp

REM Librerías FiveWin 64-bit
echo %fwdir%\lib\FiveH64.lib %fwdir%\lib\FiveHC64.lib %fwdir%\lib\libmariadb64.lib >> msvc.tmp
echo %fwdir%\lib\hbhpdf64.lib >> msvc.tmp
echo %fwdir%\lib\libhpdf64.lib >> msvc.tmp

REM Librerías Harbour 64-bit MSVC
echo %hdirl%\hbrtl.lib  >> msvc.tmp
echo %hdirl%\hbvm.lib  >> msvc.tmp
echo %hdirl%\gtgui.lib  >> msvc.tmp
echo %hdirl%\hblang.lib  >> msvc.tmp
echo %hdirl%\hbmacro.lib  >> msvc.tmp
echo %hdirl%\hbrdd.lib  >> msvc.tmp
echo %hdirl%\rddntx.lib  >> msvc.tmp
echo %hdirl%\rddcdx.lib  >> msvc.tmp
echo %hdirl%\rddfpt.lib  >> msvc.tmp
echo %hdirl%\hbsix.lib  >> msvc.tmp
echo %hdirl%\hbdebug.lib  >> msvc.tmp
echo %hdirl%\hbcommon.lib  >> msvc.tmp
echo %hdirl%\hbpp.lib  >> msvc.tmp
echo %hdirl%\hbcpage.lib  >> msvc.tmp
echo %hdirl%\hbwin.lib  >> msvc.tmp
echo %hdirl%\hbct.lib  >> msvc.tmp
echo %hdirl%\hbziparc.lib >> msvc.tmp
echo %hdirl%\hbmzip.lib >> msvc.tmp
echo %hdirl%\hbzlib.lib >> msvc.tmp
echo %hdirl%\hbpcre.lib >> msvc.tmp
echo %hdirl%\minizip.lib >> msvc.tmp
echo %hdirl%\xhb.lib >> msvc.tmp
echo %hdirl%\hbcplr.lib >> msvc.tmp
echo %hdirl%\png.lib >> msvc.tmp
echo %hdirl%\hbtip.lib >> msvc.tmp
echo %hdirl%\hbzebra.lib >> msvc.tmp
echo %hdirl%\hbcurl.lib >> msvc.tmp
echo %hdirl%\libcurl.lib >> msvc.tmp

REM Librerías Sistema Windows
echo kernel32.lib  >> msvc.tmp
echo user32.lib    >> msvc.tmp
echo gdi32.lib     >> msvc.tmp
echo winspool.lib  >> msvc.tmp
echo comctl32.lib  >> msvc.tmp
echo comdlg32.lib  >> msvc.tmp
echo advapi32.lib  >> msvc.tmp
echo shell32.lib   >> msvc.tmp
echo ole32.lib     >> msvc.tmp
echo oleaut32.lib  >> msvc.tmp
echo uuid.lib      >> msvc.tmp
echo odbc32.lib    >> msvc.tmp
echo odbccp32.lib  >> msvc.tmp
echo iphlpapi.lib  >> msvc.tmp
echo mpr.lib       >> msvc.tmp
echo version.lib   >> msvc.tmp
echo wsock32.lib   >> msvc.tmp
echo msimg32.lib   >> msvc.tmp
echo oledlg.lib    >> msvc.tmp
echo psapi.lib     >> msvc.tmp
echo gdiplus.lib   >> msvc.tmp
echo winmm.lib     >> msvc.tmp
echo vfw32.lib     >> msvc.tmp
echo ws2_32.lib    >> msvc.tmp
echo strmiids.lib  >> msvc.tmp
echo ucrt.lib      >> msvc.tmp
echo UxTheme.lib   >> msvc.tmp

REM Archivo de recursos compilado
IF EXIST %1.res echo %1.res >> msvc.tmp

REM 5. Linkear
link @msvc.tmp /nologo /subsystem:windows /NODEFAULTLIB:libucrt /NODEFAULTLIB:msvcrt
IF ERRORLEVEL 1 GOTO LINKERROR

ECHO * Aplicación construida exitosamente: %1.exe *
@set Path=%oldpath%
@set include=%oldinclude%
@set lib=%oldlib%
@set libpath=%oldlibpath%
endlocal
start %1
GOTO EXIT

:COMPILEERROR
@type comp.log
@type warnings.log
ECHO * Errores de compilación *
GOTO EXIT

:LINKERROR
ECHO * Errores de linkado *
GOTO EXIT

:SYNTAX
ECHO    SYNTAX: build64 [Programa]     (sin extensión .prg)
GOTO EXIT

:NOEXIST
ECHO El archivo PRG %1 no existe

:EXIT
```

### Uso

```cmd
build64 MiPrograma
```

---

## Método 3: hbmk2 con .hbc de FiveWin (Moderno)

### Crear `fivewin.hbc` personalizado

```text
# fivewin.hbc - Configuración paquete FiveWin para hbmk2
# Ubicación: %HB_ROOT%\bin\fivewin.hbc o en proyecto

# Platform filter
{win&x86_64}

# Includes
incpaths={%FWH_ROOT%\include}

# Headers
headers=fivewin.ch fwh.ch fwstd.ch scintilla.ch ribbon.ch ...

# Librerías 64-bit MSVC
libs=FiveH64 FiveHC64 hbhpdf64 libhpdf64 libmariadb64

# Flags Harbour
prgflags=/w /p /d__64__

# Flags C compiler
cflags=-D_WIN64 -D__FLAT__

# Flags Linker
ldflags=/subsystem:windows /NODEFAULTLIB:libucrt /NODEFAULTLIB:msvcrt

# Dependencias sistema
libs+=kernel32 user32 gdi32 winspool comctl32 comdlg32 advapi32 shell32 ole32 oleaut32 uuid odbc32 odbccp32 iphlpapi mpr version wsock32 msimg32 oledlg psapi gdiplus winmm vfw32 ws2_32 strmiids ucrt UxTheme
```

### Usar en proyecto

```text
# MiApp.hbp
-inc -gui -mt -winuni -comp=msvc -cpu=x86_64 -oMiApp
-i%HB_ROOT%\include
fivewin.hbc
main.prg
funciones.prg
```

---

## Parsing de Errores para IDE

### Formato Salida Harbour (comp.log)

```
harbour.exe: Compiling 'main.prg'...
main.prg(15) Error E0030  Syntax error ';'
main.prg(22) Warning W0001  Variable 'x' declared but not used
```

**Regex para parsing**:
```regex
^(?<file>[^(]+)\((?<line>\d+)\)\s+(?<type>Error|Warning)\s+(?<code>\w+)\s+(?<msg>.+)$
```

### Formato Salida MSVC cl.exe

```
main.c(45): error C2065: 'variable': undeclared identifier
main.c(50): warning C4101: 'x': unreferenced local variable
```

**Regex para parsing**:
```regex
^(?<file>[^(]+)\((?<line>\d+)\):\s+(?<type>error|warning)\s+(?<code>\w+):\s+(?<msg>.+)$
```

### Formato Salida Linker

```
main.obj : error LNK2019: unresolved external symbol _MyFunc referenced in function _main
```

**Regex para parsing**:
```regex
^(?<file>[^:]+)\s*:\s*(?<type>error|warning)\s+(?<code>LNK\d+):\s+(?<msg>.+)$
```

---

## Perfiles de Build

### Debug
```cmd
# hbmk2
-debug -optim- -O0 -Zi

# Batch
cl -TC -W3 -Od -Zi -c ...
link ... /DEBUG
```

### Release
```cmd
# hbmk2
-optim -O2

# Batch  
cl -TC -W3 -O2 -c ...
link ... /OPT:REF /OPT:ICF
```

### Profile (con instrumentación)
```cmd
# hbmk2
-debug -optim -pg

# Batch
cl -TC -W3 -O2 -Zi -pg -c ...
link ... /PGD:app.pgd
```

---

## Detección Automática en IDE

### Verificar Instalaciones

```cmd
REM Verificar Harbour
where harbour.exe
where hbmk2.exe

REM Verificar FiveWin
dir %FWH_ROOT%\include\fivewin.ch
dir %FWH_ROOT%\lib\FiveH64.lib
dir %FWH_ROOT%\dll\fivew64.dll

REM Verificar MSVC
where cl.exe
where link.exe
where rc.exe
```

### Auto-configuración Recomendada

1. **Detectar** Harbour (registry, PATH, ubicaciones estándar)
2. **Detectar** FiveWin (variable FWDIR, registry, ubicaciones estándar)
3. **Detectar** MSVC (vswhere.exe, registry, PATH)
4. **Validar** que todas las librerías .lib existan
5. **Generar** .hbp o script batch apropiado
6. **Ofrecer** perfiles Debug/Release/Profile

---

## Referencias

- `C:\PRG\FWH\fwh2605\fwh64\samples\buildh64.bat` - Script oficial 64-bit
- `C:\PRG\FWH\fwh2605\fwh64\samples\buildh32.bat` - Script oficial 32-bit
- `C:\PRG\HB\HB_64_MSVC22\bin\hbmk2.exe --help` - Ayuda completa hbmk2
- `C:\PRG\HB\HB_64_MSVC22\doc\gmake.txt` - Info GNU Make compatibilidad
- hbmk2 docs: https://github.com/harbour/hbmk2

---

## Estado Actual del Build (12/12/2026)

### ✅ Build Completo Exitoso
- **Compilación Harbour**: 9 módulos .prg → 33,851 líneas C, 267 funciones/procedures
- **Compilación C (MSVC x64)**: `uistudio.c` → `uistudio.obj` sin errores
- **Compilación de recursos**: `UIStudio.rc` → `UIStudio.res` sin errores
- **Linkado**: `UIStudio.exe` generado exitosamente (5.5 MB)
- **Orden de librerías**: Orden exacto de `tutor04` (funciona) + todas las librerías Harbour

### ✅ Arranque Verificado (12/12/2026)
- Ventana principal MDI se abre y permanece abierta (>15 segundos confirmado con PowerShell)
- No se genera `error.log` (sin recursión del handler de errores)
- Directorio de configuración `%APPDATA%\UIStudio` creado correctamente en `CUIAppState:New()`
- `ErrorBlock()` instalado DESPUÉS de inicialización crítica (`GetAppState():LoadConfig()`, creación de ventana)
- Handler de errores usa `PUBLIC lInErrorHandler` y NO llama a `MsgStop` (evita recursión en FiveWin)

### ⚠️ Advertencias Harbour (70+ W0001 + 3 W0002 + 10 W0001 AppState)
- **EditorControl.prg**: 70+ warnings `W0001` métodos no declarados en CLASS block
- **AppState.prg**: 10 warnings `W0001 Ambiguous reference` para variables de loop `CTHISPATH`, `NITER`
- **scintilla.ch**: 3 warnings `W0002 Redefinition` de `EM_LINEFROMCHAR`, `EM_LINEINDEX`, `EM_EMPTYUNDOBUFFER`

### ✅ Linkado Exitoso (0 símbolos sin resolver)
Todas las funciones faltantes resueltas mediante reemplazo o pragmas Windows API.

### Soluciones Implementadas
| Función original | Reemplazo | Ubicación |
|------------------|-----------|-----------|
| `INIREAD` / `INIWRITE` | `TIni():New():Get()` / `:Set()` | `AppState.prg`, `Config.prg`, `HarbourCompat.prg` |
| `W32_SetDPIAware()` | `#pragma BEGINDUMP` + `SetProcessDPIAware()` | `uistudio.prg` |
| `HB_GetArgs()` | `#pragma BEGINDUMP` + `HB_GETARGS()` usando `hb_cmdargARGC()` / `hb_cmdargARGVN()` | `uistudio.prg` |
| `hb_cmdargARGC()` / `hb_cmdargARGVN()` | API oficial Harbour 3.2 para argumentos de línea de comandos (excluye argv[0]) | `uistudio.prg` |
| `HB_GetExitCode()` | `hb_Run()` captura exit code | `BuildEngine.prg` |
| `RunShell()` | `hb_Run()` | `MainWindow.prg` |
| `GetFileName()` | `GetFileName()` (nativa) | `EditorControl.prg`, etc. |
| `GetFileExt()` / `GetFilePath()` | Funciones nativas | `HarbourCompat.prg` |
| `TMLE` | `TEdit():New()` con `MULTILINE`, `VSCROLL` | `OutputPanel.prg` |
| `TColumn` | `TCColumn()` (clase FiveWin real) | `OutputPanel.prg` |
| `InputBox` | Diálogo `TDialog` + `TEdit` personalizado | `EditorControl.prg` |
| `hb_CallDLL`, `hb_GetExitCode`, `hb_GetArgs` | Eliminados - reemplazados con alternativas | - |
| `Directory()` | `hb_DirExists()` (devuelve lógico) | `AppState.prg:145`, `Config.prg:56`, `hbide.ch` macros |
| `vswhere.exe` sin comillas | `cQuotedVSWhere` | `AppState.prg:215` |
| `hb_Run()` sin captura salida | `GetCmdOutput()` via archivo temporal | `AppState.prg:208` |
| `TINI` / `Read()` / `Write()` / `Destroy()` | `TIni` / `Get()` / `Set()` / sin Destroy | `AppState.prg`, `Config.prg`, `HarbourCompat.prg` |
| `TMDIFrame::lMDI` | Eliminado - `TMDIFrame` es MDI por definición | `MainWindow.prg:695` |
| `TMenu/TMenuItem` properties | `MENU/MENUITEM/SEPARATOR/ENDMENU/MRU` preprocesador | `MainWindow.prg` (nivel módulo) |
| `TToolBar::FLAT` / `BORDERS` | Eliminados - estilo FLAT por defecto en `Create()` | `MainWindow.prg:861` |
| `TToolBar::AddButton()` params | Corrección orden: `(bAction, cToolTip, cText, bWhen, cMsg)` | `MainWindow.prg:856` |
| `TStatusBar::PANELS` | Eliminado - Usar constructor con `aWidths`, `aPrompts` y métodos `SetPartText()` | `MainWindow.prg:903, 1555` |
| `TSplitter::HORIZONTAL/MINSIZE/MAXSIZE` | Eliminados - Orientación via `lVertical`, límites via `bFirstMargin/bLastMargin` | `MainWindow.prg:939-943` |
| `TSplitter::bOnSize` | Eliminado - Callback real es `bChange` | `MainWindow.prg:950-951` |
| `CreateLayout()::nClientH` | Variable local calculada desde dimensiones iniciales de ventana | `MainWindow.prg:917-920` |

### Próximos Pasos Requeridos
1. **Resolver advertencias W0001 en EditorControl**: declarar todos los 70+ métodos en el bloque CLASS
2. **Resolver advertencias W0002 en scintilla.ch**: redefiniciones `EM_LINEFROMCHAR`, `EM_LINEINDEX`, `EM_EMPTYUNDOBUFFER`
3. **Resolver advertencias W0001 en AppState.prg**: variables `CTHISPATH`, `NITER` en bucles
4. **Implementar modelo de proyecto** (.uip loader/saver)
5. **Completar EditorTabs** con tabs reales (TTabControl)
6. **Completar ProjectTree** con TTreeView real
7. **Verificar guardado/carga INI** en salida normal (sin kill forzado)
8. **Probar ejecución completa** de UIStudio.exe (abrir, editar, compilar)
9. **Debug adapter** para Harbour/FiveWin x64 (CDB wrapper)

### Scripts de Build Actuales
- **Oficial**: `build_manual_uistudio.bat` (orden exacto tutor04 + todas librerías)
- **Test FiveWin**: `test_tutor04_link.bat` (funciona correctamente)

---

*Actualizado: 12/12/2026 (séptima actualización: Modelo de proyecto .uip implementado - Project.prg + ProjectLoader.prg, formato INI, importación .hbp)*