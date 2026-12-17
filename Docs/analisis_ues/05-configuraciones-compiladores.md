# Configuraciones de Compiladores - Harbour/xHarbour/FiveWin

## Resumen

UEStudio incluye **configuraciones nativas completas** para Harbour, xHarbour y FiveWin (FWH), lo que confirma que es un IDE diseñado específicamente para desarrollo xBase/Harbour.

## Configuraciones Harbour (`configs/Harbour*/`)

### Versiones Disponibles (12 configuraciones)
| Directorio | Descripción |
|------------|-------------|
| `Harbour0906` | Harbour 0.90.6 |
| `Harbour1002` | Harbour 1.0.0.2 |
| `Harbour1006` | Harbour 1.0.0.6 |
| `Harbour1007` | Harbour 1.0.0.7 |
| `Harbour1201` | Harbour 1.2.0.1 |
| `Harbour1301` | Harbour 1.3.0.1 |
| `Harbour1301 MSVC2012` | Harbour 1.3.0.1 con MSVC 2012 |
| `Harbour1312` | Harbour 1.3.1.2 |
| `Harbour1509` | Harbour 1.5.0.9 |
| `Harbour1606` | Harbour 1.6.0.6 |
| `Harbour27` | Harbour 2.7 (¿desarrollo?) |
| `Harbource0808` | Harbour CVS 2008-08 |

## Configuraciones xHarbour (`configs/xHarbour*/`)

### Versiones Disponibles (20+ configuraciones)
| Directorio | Descripción |
|------------|-------------|
| `xHarbour Compiler` | Configuración principal (ver detalle abajo) |
| `xHarbour Compiler 1` | Variante |
| `xHarbour0308` | xHarbour 2003-08 |
| `xHarbour0407` | xHarbour 2004-07 |
| `xharbour0508` | xHarbour 2005-08 |
| `xHarbour0608` | xHarbour 2006-08 |
| `xharbour0707` | xHarbour 2007-07 |
| `xHarbour0708` | xHarbour 2007-08 |
| `xHarbour0710` | xHarbour 2007-10 |
| `xHarbour0810` | xHarbour 2008-10 |
| `xHarbour0811` | xHarbour 2008-11 |
| `xHarbour0904` | xHarbour 2009-04 |
| `xHarbour1002` | xHarbour 2010-02 |
| `xHarbour1006` | xHarbour 2010-06 |
| `xHarbour1007` | xHarbour 2010-07 |
| `xHarbour1201` | xHarbour 2012-01 |
| `xHarbour1207` | xHarbour 2012-07 |
| `xHarbour1301` | xHarbour 2013-01 |
| `xHarbour1301+` | xHarbour 2013-01+ |
| `xHarbour1312` | xHarbour 2013-12 |
| `xHarbour1509` | xHarbour 2015-09 |
| `xHarbour1606` | xHarbour 2016-06 |
| `xHarbour27` | xHarbour 2.7 |

---

## Análisis Detallado: `configs/xHarbour Compiler/Application`

Este es el archivo de configuración principal para xHarbour. Contiene la integración completa con FiveWin.

### Variables de Entorno Base
```ini
[Variables]
FWH = C:\FiveWin
CPATH = C:\xHarbour
BPATH = C:\Borland\BCC55

FWHI = $(FWH)\include
FWHL = $(FWH)\lib
```

### Opciones de GUI (FiveWin)
```ini
[Settings]
Category&02 = xHarbour Options
GUI = none|FWH
3rd Party Rdd = None|RddAds
```

### Inclusión de Rutas FiveWin
```ini
GUII = {[$(GUI)=][none=][FWH=;$(FWHI)]}
GUIL = {[$(GUI)=][none=][FWH=;$(FWHL)]}
GUII&1 = {[$(GUI)=][none=][FWH=/i$(FWHI)]}
```

### Opciones de Compilador (Harbour -> C)
```ini
COPT = /n /gc0 /q $(Compiler Options) /i$(CPATH)\INCLUDE $(User Include Path&1) $(GUII&1) $(User Defines) $(Automatic Memvar Declaration) $(Variables Are Assumed) $(Generate Preprocessed Output) $(Warning Level)
```
- `/n` - No banner
- `/gc0` - Compatibility mode
- `/q` - Quiet

### Opciones de Compilador C (Borland C++ 5.5)
```ini
BOPT = -c -D__EXPORT__ -I$(CPATH)\INCLUDE;$(BPATH)\INCLUDE$(User Include Path)$(GUII) $(DEFS)
```

### Opciones de Linker (ILINK32 - Borland)
```ini
LOPT = -L$(BPATH)\LIB\OBJ;$(BPATH)\LIB;$(CPATH)\LIB$(GUIL) -Gn -M -m -s -Tpe -x $(GLnk) $(Linker Options)
```

### Bibliotecas Base (Single-threaded)
```ini
LIB1 = lang.lib vm.lib rtl.lib rdd.lib macro.lib pp.lib dbfntx.lib dbfcdx.lib dbffpt.lib common.lib codepage.lib ct.lib tip.lib pcrepos.lib hsx.lib hbsix.lib import32.lib cw32.lib
```

### Bibliotecas Multi-threaded
```ini
LIBM = lang.lib vmmt.lib rtlmt.lib rddmt.lib macromt.lib ppmt.lib dbfntxmt.lib dbfcdxmt.lib dbffptmt.lib common.lib codepage.lib ctmt.lib tipmt.lib pcrepos.lib hsxmt.lib hbsixmt.lib import32.lib cw32mt.lib
```

### Selección de Bibliotecas
```ini
LIBX = {[$(Use MT Library)=][no=$(LIB1)][yes=$(LIBM)]}
DEFS = {[$(Use MT Library)=][no=][yes=-DHB_THREAD_SUPPORT -D__MT__]}
```

### Bibliotecas GUI (FiveWin)
```ini
GLIB = {[$(GUI)=][none=gtwin.lib][FWH=fivehx.lib fivehc.lib gtgui.lib gtnul.lib]}
```

### Bibliotecas Finales
```ini
LIBS = $(Use xHarbour Dll) {[$(BuildMode)=][Debug=debug.lib]} $(GLIB) $(LIBX) {[$(3rd Party Rdd)=][RddAds=rddads.lib ace32.lib]}
```

### Linker Flags por GUI
```ini
GLnk = {[$(GUI)=][none=-ap][FWH=-aa]}
DCon = {[$(GUI)=][none=1][FWH=0]}
LinkWith = {[$(GUI)=][none=c0x32.obj][FWH=c0w32.obj]}
```

### Entorno de Construcción
```ini
[Environment]
PATH = $(CPATH)\BIN;$(BPATH)\BIN;%PATH%
INCLUDE = $(CPATH)\INCLUDE;$(BPATH)\INCLUDE$(User Include Path);$(GUII)
LIB = $(CPATH)\LIB;$(BPATH)\LIB;$(GUIL)
OBJ = $(CPATH)\OBJ;
BuildMode = %UESMode%
```

### Comandos de Compilación

#### .PRG -> .C (Harbour Compiler)
```ini
[.PRG]
Out = $In.c
DebugFlag = /b
ReleaseFlag = /l
Cmd0 = harbour $I $(COPT) $R /o$O
IncFiles = 1
CaseSensitive = 0
IncDirs = .;$(INCLUDE);
IncKeyWords = #include;
Comments = /*.*/.//.eol.
```

#### .C -> .OBJ (Borland C++ Compiler)
```ini
[.C]
Out = $In.obj
Cmd0 = bcc32 $(BOPT) -o$O $I
```

#### .RC -> .RES (Borland Resource Compiler)
```ini
[.RC]
Out = $In.res
Cmd0 = brcc32 -r -32 -fo$O $I
IncFiles = 1
CaseSensitive = 0
IncDirs = .;$(INCLUDE);
IncKeyWords = #include;
Comments = /*.*/.//.eol.
```

#### Link Final
```ini
[Build]
Out = $T
Depends = $FGO $FGR
Cmd0 = ILINK32 $(LOPT) $R $(LinkWith) $FGO,$On,,$(LIBS) $FGL,$FGD,$FGR
```

---

## Configuración FiveWin (FWH) - Puntos Clave

### 1. Variables Requeridas
- `FWH` = Ruta raíz de FiveWin (ej: `C:\FiveWin`)
- `FWHI` = `$(FWH)\include` - Headers FiveWin
- `FWHL` = `$(FWH)\lib` - Librerías FiveWin

### 2. Bibliotecas FiveWin Requeridas
```
fivehx.lib     # FiveWin Harbour Extensions
fivehc.lib     # FiveWin Harbour Core
gtgui.lib      # GT GUI Library
gtnul.lib      # GT Null Library
```

### 3. Startup Object
- **Consola**: `c0x32.obj`
- **GUI (FiveWin)**: `c0w32.obj`

### 4. Linker Switches
- **Consola**: `-ap` (application)
- **GUI**: `-aa` (Windows app)

### 5. Console Subsystem
- **Consola**: `DCon = 1` (muestra consola)
- **GUI**: `DCon = 0` (oculta consola)

### 6. Defines Multi-thread
```c
-DHB_THREAD_SUPPORT -D__MT__
```

### 7. Bibliotecas MT vs ST
- **ST**: `lang.lib vm.lib rtl.lib rdd.lib macro.lib pp.lib dbfntx.lib dbfcdx.lib dbffpt.lib common.lib codepage.lib ct.lib tip.lib pcrepos.lib hsx.lib hbsix.lib import32.lib cw32.lib`
- **MT**: `lang.lib vmmt.lib rtlmt.lib rddmt.lib macromt.lib ppmt.lib dbfntxmt.lib dbfcdxmt.lib dbffptmt.lib common.lib codepage.lib ctmt.lib tipmt.lib pcrepos.lib hsxmt.lib hbsixmt.lib import32.lib cw32mt.lib`

---

## Plantillas de Proyecto Harbour (`projects/Harbour/`)

### `window.wiz` - Ventana Principal FiveWin
```ini
[UDT]
Compiler = Harbour\Application

File0 = $(PRJNAME).prg
File1 = $(PRJNAME).rc

[File0]
#include "FiveWin.ch"

function Main()
   local oWnd
   DEFINE WINDOW oWnd TITLE "Test"
   ACTIVATE WINDOW oWnd
return nil

[File1]
#include <winapi.ch>
```

### `window_64.wiz` - Ventana 64-bit
Similar a `window.wiz` pero para configuración 64-bit.

### `dialog.wiz` / `dialog_vc32.wiz` - Diálogos
Plantillas para aplicaciones basadas en diálogos.

---

## Wordfiles para Harbour/xBase

### `wordfiles/xbase.uew` - Clipper/Xbase++
```ini
/L10"Clipper/Xbase++"
Line Comment = *
Line Comment Valid Columns = [1]
Line Comment Alt = //
Block Comment On = /*
Block Comment Off = */
String Chars = "'"
File Extensions = prg ch xpj arc PRG CH XPJ ARC

/Function String 1 = "%[CLASS]+CLASS"
/Function String 2 = "%[METHOD]+METHOD"
/Function String 3 = "%[PROCEDURE]+PROCEDURE"
/Function String 4 = "%[FUNCTION]+FUNCTION"
```

**Categorías de resaltado**:
- `/C1 FUNCTIONS` - 1000+ funciones Harbour/xBase
- `/C2 METHODS` - Métodos OOP (Xbase++)
- `/C3 Operators` - Operadores
- `/C4 STATEMENTS` - Sentencias de control
- `/C5 DATABASE` - Comandos de base de datos
- `/C6 NETWORK` - Red
- `/C7 WINDOW` - Ventanas/UI
- `/C8 REPORT` - Reportes
- `/C9 ERROR` - Manejo de errores
- `/C10 OTHER` - Otros

### `wordfiles/xbase++.uew` - Xbase++
```ini
/L15"Xbase++"
Line Comment = //
Block Comment On = /*
Block Comment Off = */
String Chars = "'[]"
DisableMLS Nocase
File Extensions = CH XPJ ARC PRG

/Function String 1 = "%[CLASS]+CLASS"
/Function String 2 = "%[METHOD]+METHOD"
/Function String 3 = "%[PROCEDURE]+PROCEDURE"
/Function String 4 = "%[FUNCTION]+FUNCTION"
```

**Extensiones Xbase++**:
- Clases Xbp* (XbpWindow, XbpDialog, XbpBrowse, XbpPushButton, etc.)
- Métodos OOP completos
- Soporte para `::` (operador de envío de mensajes)

---

## LST Files - Autocompletado Harbour

**Observación**: No hay archivos `gl_harbour.*` o `gl_xbase.*` en `lst/`. Los archivos existentes son para:
- JavaScript, Pascal, PowerBuilder, PHP, Python, Ruby, VBScript

**Hipótesis**: El autocompletado para Harbour/xBase se deriva directamente de los wordfiles (`/Function String` y categorías `/C1`-`/Cn`) y/o de los archivos `.ch` (headers) parseados.

---

## Resumen de Capacidades Confirmadas

| Característica | Estado | Evidencia |
|----------------|--------|-----------|
| Compilador Harbour | ✅ Configurado | `configs/Harbour*/Application`, `configs/xHarbour*/Application` |
| Compilador xHarbour | ✅ Configurado | 20+ versiones en `configs/` |
| FiveWin (FWH) Integration | ✅ Nativa | Variables `FWH`, `FWHI`, `FWHL`, libs `fivehx.lib`, `fivehc.lib` |
| Borland C++ 5.5 como backend | ✅ Confirmado | `BPATH = C:\Borland\BCC55`, `bcc32`, `ilink32`, `brcc32` |
| Multi-thread support | ✅ Configurable | `Use MT Library = no|yes`, libs MT/ST separadas |
| Debug/Release builds | ✅ Configurado | `BuildMode = %UESMode%`, flags `/b` `/l` |
| Plantillas proyecto FiveWin | ✅ 5 wizards | `projects/Harbour/*.wiz` |
| Resaltado sintaxis xBase | ✅ Wordfile | `wordfiles/xbase.uew` (7 KB) |
| Resaltado sintaxis Xbase++ | ✅ Wordfile | `wordfiles/xbase++.uew` (9 KB) |
| Tag groups (Requires/Includes/Functions) | ✅ Configurado | `/TGBegin` en wordfiles |
| Code folding | ✅ Configurado | `/Open Fold Strings`, `/Close Fold Strings` |
| Auto-indent | ✅ Configurado | `/Indent Strings`, `/Unindent Strings` |

---

## Limitaciones Observadas

1. **Borland C++ 5.5 hardcoded**: `BPATH = C:\Borland\BCC55` - no configurable por usuario en el template base
2. **Rutas FiveWin hardcoded**: `FWH = C:\FiveWin` - requiere modificación manual
3. **Solo 32-bit en config base**: `c0x32.obj`, `c0w32.obj`, `-Tpe` (PE 32-bit)
4. **No hay configuración MSVC nativa para Harbour** en el template xHarbour principal (solo Borland)
5. **Falta LST file para Harbour**: Autocompletado limitado a wordfiles
6. **Versiones antiguas**: Harbour 0.90-1.6, xHarbour 2003-2016 - ¿soporte para Harbour 3.x/4.x moderno?

---

*Documentado desde `C:\Program Files\IDM Computer Solutions\UEStudio\configs\` y `projects\` el 10/12/2026*