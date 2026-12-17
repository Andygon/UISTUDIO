# Plantillas de Proyectos y Wizards - UEStudio

## Resumen

UEStudio utiliza un sistema de **Project Templates** (`.wiz`) que define la estructura inicial de nuevos proyectos. Cada configuración de compilador en `configs/<Compiler>/` tiene su directorio correspondiente en `projects/<Compiler>/` con uno o más wizards.

## Estructura de un Wizard (`.wiz`)

### Sección `[UDT]` - User Defined Template
```
[UDT]
Compiler = <CompilerConfig>\Application
File0 = <archivo1>
File1 = <archivo2>
...
```
- `Compiler`: Referencia a la configuración en `configs/`
- `FileN`: Archivos a crear, opcionalmente con grupo: `File1=main.c, Source Files`

### Secciones `[FileN]` - Contenido de Archivos
```
[File0]
contenido línea 1
contenido línea 2
...
```
- Variables disponibles: `$(PRJNAME)`, `$(PRJPATH)`, `$(PRJDIR)`, `USER`, `COMPUTER`, `TIME`, `DATE`
- Para archivos binarios: `INCLUDEBINARY=ruta\archivo.bin` o formato `:HEX`

---

## Plantillas Harbour (`projects/Harbour/`)

### `window.wiz` - Aplicación Ventana FiveWin (32-bit)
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

**Análisis**:
- Crea `.prg` principal con esqueleto FiveWin básico
- Crea `.rc` para recursos (iconos, manifestos)
- Usa `DEFINE WINDOW` / `ACTIVATE WINDOW` - API FiveWin clásica
- Incluye `FiveWin.ch` - header principal FiveWin
- `winapi.ch` en recurso para constantes Windows API

### `window_64.wiz` - Aplicación Ventana 64-bit
**Contenido idéntico a `window.wiz`** - La diferencia está en el compilador referenciado (Harbour 64-bit vs 32-bit).

### `window_vc32.wiz` - Ventana con Visual C++ 32-bit
Similar estructura, compilador MSVC.

### `dialog.wiz` - Aplicación Basada en Diálogo
```ini
[UDT]
Compiler = Harbour\Application

File0 = $(PRJNAME).prg
File1 = $(PRJNAME).rc

[File0]
#include "FiveWin.ch"

function Main()
   local oDlg
   
   DEFINE DIALOG oDlg RESOURCE "IDD_MAIN"
   
   ACTIVATE DIALOG oDlg
   
return nil

[File1]
#include <winapi.ch>
```
**Diferencia**: Usa `DEFINE DIALOG` + `ACTIVATE DIALOG` con recurso `IDD_MAIN`.

### `dialog_vc32.wiz` - Diálogo con Visual C++ 32-bit
Versión MSVC del wizard de diálogo.

---

## Plantillas xHarbour (`projects/xHarbour*/`)

**Observación**: Los directorios `projects/xHarbour*/` existen pero no se listaron sus archivos `.wiz` en el inventario inicial. Probablemente contienen wizards similares adaptados a las particularidades de xHarbour (Borland C++ backend).

---

## Variables de Sustitución en Wizards

| Variable | Descripción | Ejemplo |
|----------|-------------|---------|
| `$(PRJNAME)` | Nombre del proyecto | `MiApp` |
| `$(PRJPATH)` | Ruta completa al proyecto | `C:\Proyectos\MiApp` |
| `$(PRJDIR)` | Directorio del proyecto | `C:\Proyectos\MiApp\` |
| `USER` | Usuario Windows | `Andres` |
| `COMPUTER` | Nombre equipo | `DESKTOP-ABC123` |
| `TIME` | Hora actual | `14:30:00` |
| `DATE` | Fecha actual | `10/12/2026` |

---

## Integración con Configuraciones de Compilador

### Flujo: Nuevo Proyecto → Wizard → Configuración

1. **Usuario**: File → New Project → Selecciona "Harbour Window Application"
2. **UEStudio**: Lee `projects/Harbour/window.wiz`
3. **Extrae**: `Compiler = Harbour\Application`
4. **Carga**: `configs/Harbour/Application` → Configuración de build
5. **Crea**: Archivos `$(PRJNAME).prg`, `$(PRJNAME).rc` con contenido del wizard
6. **Asocia**: Proyecto usa configuración `Harbour\Application` para compilar

### Archivo de Proyecto Generado (`.prj` / `.uep`)
Contiene referencias a:
- Configuración de compilador
- Archivos fuente
- Grupos de archivos (Source Files, Resource Files, Header Files, etc.)
- Opciones de build (Debug/Release)
- Argumentos de línea de comandos
- Directorio de trabajo

---

## Plantillas de Código (`template/language/`)

Archivos XML (`.xml`) para snippets insertables via Insert → Template.

### Ejemplo: `c_cplusplus-tpl.xml` (3,673 B)
Estructura típica:
```xml
<Templates>
  <Template name="if" shortcut="if">
    <Description>if statement</Description>
    <Text>if (${condition})&#xA;{&#xA;    ${cursor}&#xA;}</Text>
  </Template>
  <Template name="for" shortcut="for">
    <Description>for loop</Text>
    <Text>for (int ${i}=0; ${i}<${count}; ${i}++)&#xA;{&#xA;    ${cursor}&#xA;}</Text>
  </Template>
  ...
</Templates>
```

### Plantillas Disponibles (17 lenguajes)
| Archivo | Lenguaje | Tamaño |
|---------|----------|--------|
| `batch-tpl.xml` | Batch | 68 B |
| `csharp-tpl.xml` | C# | 3,487 B |
| `css-tpl.xml` | CSS | 1,054 B |
| `c_cplusplus-tpl.xml` | C/C++ | 3,673 B |
| `html-tpl.xml` | HTML | 2,409 B |
| `java-tpl.xml` | Java | 2,485 B |
| `javascript-tpl.xml` | JavaScript | 1,066 B |
| `mysql-tpl.xml` | MySQL | 805 B |
| `perl-tpl.xml` | Perl | 894 B |
| `php-tpl.xml` | PHP | 9,719 B |
| `powershell-tpl.xml` | PowerShell | 217 B |
| `python-tpl.xml` | Python | 867 B |
| `ruby-tpl.xml` | Ruby | 689 B |
| `shell-tpl.xml` | Shell | 68 B |
| `vbscript-tpl.xml` | VBScript | 982 B |
| `visualbasic-tpl.xml` | Visual Basic | 975 B |
| `wf-tpl.xml` | Workflow | 68 B |

**Nota**: **No hay plantilla para Harbour/xBase** (`harbour-tpl.xml` o `xbase-tpl.xml` ausente).

---

## Snippets/Inserts (`insert/`)

Archivos `.ins` binarios (1.7 MB cada uno) para:
- `C# Class.ins`
- `C++ Class.ins`
- `Java Class.ins`

**Formato**: Binario propietario - no legible directamente.
**Uso**: Insert → Insert Template/Class → Selección de clase predefinida.

**Ausente**: Inserts para Harbour/xBase (clases FiveWin, estructuras DB, etc.)

---

## LST Files - Listas de Funciones (`lst/`)

Archivos de texto plano con listas de funciones para autocompletado (IntelliSense).

| Archivo | Lenguaje | Tamaño | Formato |
|---------|----------|--------|---------|
| `gl_js.js` | JavaScript | 38 KB | JS array/object |
| `gl_pascal.cs` | Pascal | 76 KB | C# syntax |
| `gl_pb.pb` | PowerBuilder | 29 KB | PB syntax |
| `gl_php.php` | PHP | 194 KB | PHP array |
| `gl_py.py` | Python | 354 KB | Python list/dict |
| `gl_rb.rb` | Ruby | 16 B | Mínimo |
| `gl_vbs.cs` | VBScript | 6 KB | C# syntax |

**Ausente**: `gl_harbour.*`, `gl_xbase.*`, `gl_fivewin.*`

---

## Análisis de Cobertura para Harbour/FiveWin

### ✅ Disponible
- Wizards para apps ventana y diálogo (32/64-bit, VC++)
- Configuración compilador completa (Harbour + FiveWin + Borland C++)
- Wordfiles xBase y Xbase++ con 1000+ funciones
- Function Strings para CLASS/METHOD/PROCEDURE/FUNCTION
- Code folding básico (`{`, `IF/ENDIF`, `DO/ENDDO`, etc.)

### ❌ Faltante / Insuficiente
| Elemento | Estado | Impacto |
|----------|--------|---------|
| Plantilla código Harbour (`.xml`) | **Ausente** | No snippets Insert → Template |
| Inserts Harbour/FiveWin (`.ins`) | **Ausente** | No class/structure snippets |
| LST file Harbour/FiveWin | **Ausente** | Autocompletado limitado |
| Tag Groups nativos xBase | **Ausentes** | Navegación #include, FUNCTION, CLASS no funciona |
| Wizard Proyecto 64-bit nativo | Solo copia 32-bit | No configuración MSVC 64-bit específica |
| Wizard Librería (DLL/Static) | **Ausente** | Solo EXE ventana/diálogo |
| Wizard Test Unitario | **Ausente** | No soporte testing |

---

## Propuesta para UIStudio - Wizards Necesarios

### Mínimos Viables (MVP)
1. **Harbour Console App** - `function Main()`, `hbmk2` build
2. **Harbour FiveWin GUI** - `DEFINE WINDOW`, `ACTIVATE WINDOW`, recursos
3. **Harbour FiveWin Dialog** - `DEFINE DIALOG`, `ACTIVATE DIALOG`
4. **Harbour Static Library** - `.hbp` library, sin `Main()`
5. **Harbour Dynamic Library (DLL)** - `DLLFUNCTION`, exportación

### Avanzados
6. **Harbour hbnetio/HTTP** - Servidor web básico
7. **Harbour GTWVG/GUI** - Modo texto/gráfico alternativo
8. **FiveWin Report** - `REPORT` + `PREVIEW`
9. **Multi-module Project** - Main + módulos + librerías

### Configuración Build Moderna (MSVC 2022 x64)
```ini
# Reemplazar Borland C++ 5.5 con MSVC 2022 x64
CPATH = C:\PRG\HB\HB_64_MSVC22
FWH = C:\PRG\FWH\fwh2605\fwh64
# cl.exe, link.exe, rc.exe, lib.exe del Windows SDK
# hbmk2 como build driver
```

---

*Documentado desde `C:\Program Files\IDM Computer Solutions\UEStudio\projects\` y `template\` el 10/12/2026*