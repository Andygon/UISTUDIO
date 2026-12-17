# Referencia Rápida Harbour 64-bit (MSVC22)

**Fecha**: 10/12/2026  
**Fuente**: `C:\PRG\HB\HB_64_MSVC22\doc\` + `include\` + `hbmk2 --help`

---

## Estructura de Instalación

```
C:\PRG\HB\HB_64_MSVC22\
├── bin\win\msvc64\         # Ejecutables (harbour.exe, hbmk2.exe, hbrun.exe)
├── include\                # Headers (.h, .ch)
│   ├── hbapi.h             # API C principal
│   ├── hbvm.h              # VM
│   ├── hbrtl.h             # Runtime library
│   ├── hbset.h             # Settings
│   ├── hbch.h              # Core header (hb.ch)
│   ├── hb.ch               # Header Harbour estándar
│   ├── *.ch                # Headers extensión
├── lib\win\msvc64\         # Librerías estáticas .lib
├── doc\                    # Documentación (25 archivos .txt)
├── contrib\                # Extensiones (hbct, hbnetio, hbziparc, etc.)
└── tests\                  # Tests
```

---

## Headers Principales (include/)

| Header | Descripción |
|--------|-------------|
| `hb.ch` | Header core - siempre incluido automáticamente |
| `hbapi.h` | API C para extensiones |
| `hbvm.h` | Interfaz VM |
| `hbrtl.h` | Runtime library |
| `hbset.h` | Settings/Configuración |
| `hbapiitm.h` | Item API |
| `hbapierr.h` | Error API |
| `hbapilib.h` | Library API |
| `hbapichar.h` | Char/Unicode API |
| `hbdate.h` | Fecha/Hora API |
| `hbmath.h` | Matemáticas API |
| `hbfileio.h` | File I/O API |
| `hbthread.h` | Threading API |
| `hbunicode.h` | Unicode API |
| `hbgt.h` | GT (Terminal) API |
| `hbpp.h` | Preprocesador API |

---

## Palabras Clave del Lenguaje

### Control de Flujo
```harbour
IF <cond> ... [ELSEIF <cond>] ... [ELSE] ... ENDIF
DO CASE ... CASE <cond> ... [OTHERWISE] ... ENDCASE
FOR <var> = <exp1> TO <exp2> [STEP <exp3>] ... [LOOP] ... [EXIT] ... NEXT
FOR EACH <var> IN <array|hash> ... [LOOP] ... [EXIT] ... NEXT
WHILE <cond> ... [LOOP] ... [EXIT] ... ENDDO
DO WHILE <cond> ... [LOOP] ... [EXIT] ... ENDDO
BEGIN SEQUENCE ... [BREAK] ... RECOVER [USING <var>] ... END SEQUENCE
RETURN [exp]
EXIT
LOOP
```

### Declaraciones
```harbour
FUNCTION <name>([<params>]) ... RETURN <exp>
PROCEDURE <name>([<params>]) ... RETURN
STATIC FUNCTION|PROCEDURE <name> ...
INIT PROCEDURE <name> ...
EXIT PROCEDURE <name> ...

LOCAL <var> [:= <exp>] [, ...]
STATIC <var> [:= <exp>] [, ...]
PUBLIC <var> [:= <exp>] [, ...]
PRIVATE <var> [:= <exp>] [, ...]
GLOBAL <var> [:= <exp>] [, ...]   // alias PUBLIC
MEMVAR <var> [, ...]              // referencia a PRIVATE/PUBLIC
FIELD <var> [, ...]               // referencia a campo DB

LOCAL ARRAY <name>[<dim>]
STATIC ARRAY <name>[<dim>]

#define <macro> <replacement>
#translate <pattern> => <result>
#command <pattern> => <result>
#xcommand <pattern> => <result>
#xtranslate <pattern> => <result>
#undef <macro>
#if <cond> ... #else ... #endif
#ifdef <macro> ... #endif
#ifndef <macro> ... #endif
#error <msg>
#warning <msg>
#pragma <directive>
```

### Clases (OOP)
```harbour
CLASS <name> [FROM <parent>] [MODULE <mod>]
   [HIDDEN:]
   [PROTECTED:]
   [VISIBLE:]       // default
   [EXPORTED:]

   VAR <name> [AS <type>] [:= <exp>] [ACCESS|ASSIGN|READONLY]
   METHOD <name>([<params>]) [AS <type>]
   CLASS VAR <name> ...
   CLASS METHOD <name> ...
   INLINE METHOD <name> ...
   SYNC METHOD <name> ...
   OPERATOR <op> ...
   PROPERTY <name> ...
   EVENT <name> ...
ENDCLASS

// Instancia
oObj := <ClassName>():New([<params>])
oObj:Method([<params>])
oObj:Var := <exp>
<exp> := oObj:Var

// Herencia
CLASS Child FROM Parent
   METHOD New(...)  // constructor
      ::Parent:New(...)  // llamar padre
      RETURN Self
ENDCLASS

// Self, Super
Self:Method()          // método actual
Super:Method()         // método padre
```

---

## Funciones Core (hb.ch / RTL)

### Array
| Función | Descripción |
|---------|-------------|
| `Array(<dim1>[, <dimN>])` | Crear array |
| `AAdd(<a>, <val>)` | Agregar elemento |
| `ADel(<a>, <pos>)` | Eliminar elemento |
| `AIns(<a>, <pos>, <val>)` | Insertar elemento |
| `ACopy(<aSrc>, <aDst>, [<nStart>], [<nCount>], [<nDstPos>])` | Copiar array |
| `AClone(<a>)` | Clonar profundo |
| `ASize(<a>, <n>)` | Cambiar tamaño |
| `AScan(<a>, <val>|<bBlock>, [<nStart>], [<nCount>])` | Buscar |
| `ASort(<a>, [<nStart>], [<nCount>], [<bBlock>])` | Ordenar |
| `AEval(<a>, <bBlock>, [<nStart>], [<nCount>])` | Evaluar cada elemento |
| `AFill(<a>, <val>, [<nStart>], [<nCount>])` | Llenar |
| `ATail(<a>)` | Último elemento |
| `Len(<a>)` | Longitud |

### Hash / Map
| Función | Descripción |
|---------|-------------|
| `hb_HNew()` | Crear hash |
| `hb_HSet(<h>, <key>, <val>)` | Set key |
| `hb_HGet(<h>, <key>)` | Get key |
| `hb_HDel(<h>, <key>)` | Delete key |
| `hb_HHasKey(<h>, <key>)` | Has key |
| `hb_HKeys(<h>)` | Array de keys |
| `hb_HValues(<h>)` | Array de values |
| `hb_HPairs(<h>)` | Array de {key,val} |
| `hb_HClear(<h>)` | Limpiar |
| `hb_HSize(<h>)` | Tamaño |

### Strings
| Función | Descripción |
|---------|-------------|
| `AllTrim(<c>)` | Trim ambos lados |
| `LTrim(<c>)` / `RTrim(<c>)` | Trim izquierda/derecha |
| `Upper(<c>)` / `Lower(<c>)` | Mayús/minús |
| `SubStr(<c>, <nStart>, [<nCount>])` | Subcadena |
| `At(<cSearch>, <cTarget>)` | Posición 1ra ocurrencia |
| `RAt(<cSearch>, <cTarget>)` | Posición última |
| `StrTran(<c>, <cSearch>, <cReplace>, [<nMax>])` | Reemplazar |
| `StrZero(<n>, <len>, [<dec>])` | Número con ceros |
| `Transform(<val>, <cPic>)` | Formatear con picture |
| `Chr(<n>)` / `Asc(<c>)` | Char ↔ ASCII |
| `Space(<n>)` | Espacios |
| `Replicate(<c>, <n>)` | Repetir string |
| `Str(<n>, [<len>], [<dec>])` | Número a string |
| `Val(<c>)` | String a número |
| `PadL(<c>, <n>, [<cPad>])` / `PadR()`, `PadC()` | Padding |
| `Left(<c>, <n>)` / `Right(<c>, <n>)` | Izq/Der |
| `Stuff(<c>, <nStart>, <nDel>, <cIns>)` | Insertar/borrar |
| `hb_StrFormat(<cFmt>, ...)` | Format estilo printf |
| `hb_StrToUtf8(<c>)` / `hb_Utf8ToStr(<c>)` | UTF-8 |

### Fechas y Tiempo
| Función | Descripción |
|---------|-------------|
| `Date()` | Fecha actual |
| `Time()` | Hora actual |
| `Seconds()` | Segundos desde medianoche |
| `CtoD(<c>)` | String a Date |
| `DtoC(<d>)` | Date a String |
| `CtoT(<c>)` | String a Timestamp |
| `TtoC(<ts>)` | Timestamp a String |
| `Day(<d>)` / `Month(<d>)` / `Year(<d>)` | Componentes |
| `Dow(<d>)` | Día semana (1=Dom) |
| `CDow(<d>)` | Nombre día |
| `CMonth(<d>)` | Nombre mes |
| `DMY(<d>)` / `MDY(<d>)` | Formato DDMM/ MMDD |
| `DateValid(<d>)` | Validar fecha |
| `SetDateFormat(<c>)` | Formato fecha |
| `SetDateCountry(<n>)` | País formato |
| `hb_DateToStr(<d>, <cFmt>)` | Formato custom |

### Matemáticas
| Función | Descripción |
|---------|-------------|
| `Abs(<n>)` | Valor absoluto |
| `Int(<n>)` / `Floor(<n>)` / `Ceiling(<n>)` | Entero/Redondeo |
| `Round(<n>, <dec>)` | Redondear decimales |
| `Sqrt(<n>)` | Raíz cuadrada |
| `Exp(<n>)` / `Log(<n>)` / `Log10(<n>)` | Exp/Log |
| `Sin(<n>)` / `Cos(<n>)` / `Tan(<n>)` | Trigonométricas |
| `ASin(<n>)` / `ACos(<n>)` / `ATan(<n>)` | Inversas |
| `ATan2(<y>, <x>)` | ATan2 |
| `Min(<n1>, <n2>)` / `Max(<n1>, <n2>)` | Min/Max |
| `Mod(<n1>, <n2>)` | Módulo |
| `Random([<nSeed>])` | Aleatorio 0-1 |
| `hb_RandomInt(<nMin>, <nMax>)` | Entero aleatorio |

### Base de Datos (RDD)
| Función | Descripción |
|---------|-------------|
| `DbUseArea([<lNew>], [<cDriver>], <cName>, [<cAlias>], [<lShared>], [<lReadonly>])` | Abrir tabla |
| `DbCreate(<cFile>, <aStruct>, [<cDriver>], [<cAlias>], [<lShared>], [<lReadonly>])` | Crear tabla |
| `DbCloseArea()` / `DbCloseAll()` | Cerrar |
| `DbSkip(<n>)` | Mover registro |
| `DbGoTop()` / `DbGoBottom()` | Primero/Último |
| `DbSeek(<key>, [<lSoft>])` | Buscar |
| `DbGoto(<nRec>)` | Ir a registro |
| `RecNo()` / `RecCount()` | Nº registro / Total |
| `Eof()` / `Bof()` | Fin/Inicio archivo |
| `DbAppend()` | Agregar registro |
| `DbDelete()` / `DbRecall()` | Borrar/Recuperar |
| `DbCommit()` / `DbCommitAll()` | Commit |
| `DbRlock()` / `DbRUnlock()` | Bloqueo registro |
| `DbLock()` / `DbUnlock()` | Bloqueo tabla |
| `FieldGet(<n>)` / `FieldPut(<n>, <val>)` | Get/Put campo |
| `FieldName(<n>)` / `FieldPos(<c>)` | Nombre/Posición campo |
| `FieldType(<n>)` / `FieldDec(<n>)` / `FieldLen(<n>)` | Tipo/Dec/Long |
| `DbSetOrder(<n>)` | Orden índice |
| `DbSetRelation(<cKey>, <cChild>, <bExpr>, [<lSelective>])` | Relación |
| `OrdListAdd(<cBag>, [<cOrder>])` | Agregar índice |
| `OrdSetFocus(<n>|<cOrder>)` | Cambiar orden activo |
| `OrdKeyCount()` / `OrdKeyNo()` | Count/No key |
| `DbEval(<bBlock>, [<bFor>], [<bWhile>], [<nNext>], [<nRec>], [<lRest>])` | Evaluar |

### Archivos (Low-level)
| Función | Descripción |
|---------|-------------|
| `FOpen(<cFile>, [<nMode>])` | Abrir (FC_READ, FC_WRITE, FC_READWRITE, FC_SHARED, ...) |
| `FCreate(<cFile>, [<nAttr>])` | Crear |
| `FClose(<nHandle>)` | Cerrar |
| `FRead(<nHandle>, <nBytes>)` | Leer |
| `FWrite(<nHandle>, <cBuffer>)` | Escribir |
| `FSeek(<nHandle>, <nOffset>, [<nOrigin>])` | Posicionar (FS_SET, FS_RELATIVE, FS_END) |
| `FSize(<nHandle>)` | Tamaño |
| `FEof(<nHandle>)` | EOF |
| `FError()` | Último error |
| `FRename(<cOld>, <cNew>)` | Renombrar |
| `FErase(<cFile>)` | Borrar |
| `File(<cFile>)` | Existe |
| `Directory(<cMask>, [<nAttr>])` | Listar |
| `CurDir([<cDrive>])` | Directorio actual |
| `CurDrive()` | Unidad actual |
| `ChangeDir(<cDir>)` | Cambiar dir |
| `MakeDir(<cDir>)` / `RemoveDir(<cDir>)` | Crear/Borrar dir |
| `DiskSpace([<nDrive>])` | Espacio libre |

### Sistema y Procesos
| Función | Descripción |
|---------|-------------|
| `Run(<cCmd>)` / `RunShell(<cCmd>)` | Ejecutar comando |
| `hb_Run(<cCmd>, [<lWait>], [<cStdIn>], [<cStdOut>], [<cStdErr>])` | Ejecutar avanzado |
| `GetEnv(<cVar>)` / `SetEnv(<cVar>, <cVal>)` | Env vars |
| `hb_GetEnv(<cVar>)` / `hb_SetEnv(<cVar>, <cVal>)` | Unicode |
| `hb_Sleep(<nMillis>)` | Sleep ms |
| `hb_Millisec()` | Millisegundos |
| `hb_Microsec()` | Microsegundos |
| `hb_OS()` / `hb_Platform()` | SO/Plataforma |
| `Version()` | Versión Harbour |
| `hb_Version()` / `hb_VersionStr()` | Detalle versión |
| `hb_Compiler()` | Compilador usado |

### Memoria y Punteros
| Función | Descripción |
|---------|-------------|
| `hb_MemAlloc(<n>)` / `hb_MemFree(<ptr>)` | Alloc/Free |
| `hb_MemReAlloc(<ptr>, <n>)` | Realloc |
| `hb_StrAlloc(<c>)` | String a buffer C |
| `hb_StrPtr(<c>)` | Puntero a string |
| `hb_Parc(<n>)` / `hb_Retc(<c>)` | Parámetros C |
| `HB_PUINT` / `HB_PULONG` / `HB_PTR` | Tipos puntero portable |

### Threading
| Función | Descripción |
|---------|-------------|
| `hb_ThreadCreate(<bStart>, [<pArg>])` | Crear hilo |
| `hb_ThreadJoin(<hThread>)` | Esperar hilo |
| `hb_ThreadDetach(<hThread>)` | Detach |
| `hb_ThreadSleep(<nMillis>)` | Sleep hilo |
| `hb_MutexCreate()` / `hb_MutexLock()` / `hb_MutexUnlock()` / `hb_MutexDestroy()` | Mutex |
| `hb_CondCreate()` / `hb_CondWait()` / `hb_CondSignal()` / `hb_CondBroadcast()` | Condition var |

### Codeblock / Eval
| Función | Descripción |
|---------|-------------|
| `Eval(<bBlock>, [<args...>])` | Evaluar codeblock |
| `AEval(<a>, <bBlock>, ...)` | Evaluar array |
| `DbEval(<bBlock>, ...)` | Evaluar DB |
| `hb_EvalBlock(<bBlock>)` | Evaluar (C API) |
| `hb_BlockOr(<b1>, <b2>)` | OR lógico blocks |

### Errores
| Función | Descripción |
|---------|-------------|
| `ErrorBlock(<bBlock>)` | Set error handler |
| `ErrorLevel()` | Último error level |
| `ErrorType()` | Tipo error |
| `ErrorMessage()` | Mensaje error |
| `ErrorFuncName()` | Función error |
| `ErrorLine()` | Línea error |
| `ErrorFileName()` | Archivo error |
| `ErrorParams()` | Parámetros error |
| `ErrorTryCatch(<bTry>, <bCatch>)` | Try/Catch |

### Unicode / Codepages
| Función | Descripción |
|---------|-------------|
| `hb_CdpToUtf8(<c>, <cCdp>)` | CDP → UTF-8 |
| `hb_Utf8ToCdp(<c>, <cCdp>)` | UTF-8 → CDP |
| `hb_StrToUtf8(<c>)` / `hb_Utf8ToStr(<c>)` | CP actual ↔ UTF-8 |
| `hb_CdpId()` | CDP actual ID |
| `hb_CdpSelect(<cCdp>)` | Seleccionar CDP |
| `SetCp(<nCdp>)` / `GetCp()` | Codepage |

---

## Opciones Compilador (harbour.exe)

```cmd
harbour <prg> [opciones]

/n                    # No banner
/w                    # Warnings
/w0 /w1 /w2 /w3       # Nivel warnings
/p                    # Preprocesar solo
/c                    # Compilar a .c (no linkar)
/i<path>              # Include path
/d<macro>[=<val>]     # Define macro
/u<macro>             # Undef macro
/o<file>              # Output file
/gh                   # Generar .hrb (portable binary)
/b                    # Debug info
/im                   # Include main
/q                    # Quiet
/v                    # Verbose
```

### Defines Comunes
```cmd
/d__64__              # 64-bit (FiveWin)
/d__FLAT__            # Flat memory model
/d__XPP__             # Compatibilidad Xbase++
/d__CLIPPER__         # Compatibilidad Clipper
/dHB_COMPAT_C53       # Compatibilidad Clipper 5.3
/dHB_COMPAT_FPW       # Compatibilidad FoxPro
/dHB_COMPAT_XBJ       # Compatibilidad xBase++
```

---

## hbmk2 - Build Tool

### Uso Básico
```cmd
# Compilar .prg simple
hbmk2 main.prg

# Proyecto .hbp
hbmk2 MiApp.hbp

# Opciones clave
-comp=msvc            # Compilador MSVC
-arch=x64             # 64-bit
-gui                  # GUI app
-std                  # Console app
-mt                   # Multi-thread
-st                   # Single-thread
-winuni               # Unicode
-winansi              # ANSI
-inc                  # Incremental
-debug                # Debug info
-optim                # Optimizaciones
-oNombre              # Output name
-lLib                 # Link library
-LPath                # Library path
-IPath                # Include path
```

### Proyecto .hbp (Ejemplo)
```text
# MiApp.hbp
-inc -gui -mt -winuni -comp=msvc -arch=x64 -oMiApp
-iC:\PRG\FWH\fwh2605\fwh64\include
-iC:\PRG\HB\HB_64_MSVC22\include
-lFiveH64 -lFiveHC64 -lhbhpdf64 -llibhpdf64
main.prg
funciones.prg
clases.prg
MiApp.rc
```

### Macros .hbp
```text
${hb_root}            # Dir hbmk2
${hb_dir}             # Dir archivo actual
${hb_name}            # Nombre archivo (sin ext)
${hb_curdir}          # CWD
${hb_tempdir}         # Temp dir
${hb_targetname}      # Nombre target
${hb_targettype}      # Tipo (hbexe, hblib, hbdyn, ...)
${hb_plat}            # Plataforma
${hb_comp}            # Compilador
${hb_ver}             # Versión hex (030200)
${hb_verstr}          # Versión string (3.2.0dev)
${hb_bin}             # Dir binarios Harbour
${hb_lib}             # Dir libs Harbour
${hb_inc}             # Dir includes Harbour
${hb_outputdir}       # Dir output
${hb_outputname}      # Nombre output
${FWDIR}              # Env var FiveWin
${HBDIR}              # Env var Harbour
```

### Filtros Condicionales
```text
{win}                 # Windows
{win&x86_64}          # Windows 64-bit
{msvc}                # MSVC
{allmsvc}             # Cualquier MSVC
{gui}                 # GUI target
{std}                 # Console target
{mt}                  # Multi-thread
{debug}               # Debug enabled
{winuni}              # Unicode
{winansi}             # ANSI
```

---

## Estructura Proyecto Recomendada

```
MiProyecto/
├── MiProyecto.hbp          # Proyecto principal
├── hbmk.hbm                # Opciones globales (opcional)
├── main.prg                # Function Main()
├── src/
│   ├── *.prg               # Módulos
│   └── *.ch                # Headers locales
├── include/
│   └── *.ch                # Headers compartidos
├── res/
│   ├── MiProyecto.rc       # Recursos Windows
│   ├── icon.ico            # Icono app
│   ├── manifest.xml        # Manifest (DPI aware, etc.)
│   └── *.bmp/*.png         # Imágenes
├── data/
│   ├── *.dbf               # Tablas
│   ├── *.cdx               # Índices CDX
│   └── *.fpt               # Memos
├── lib/
│   └── *.hbc               # Paquetes .hbc locales
└── build.bat               # Script build (opcional)
```

---

## Debugging

### Harbour Debug (-b flag)
```cmd
harbour main.prg -b        # Compilar con debug
hbmk2 main.prg -b          # Con hbmk2
```

### Debugger Windows (WinDbg/CDB)
```cmd
# Compilar con info debug
cl -Zi -Od ...
link -DEBUG ...

# WinDbg
windbg MiApp.exe

# CDB (consola)
cdb MiApp.exe
```

### hbrun (Interactive Shell)
```cmd
hbrun                      # Shell interactivo
hbrun script.hb            # Ejecutar script
hbrun -d script.hb         # Debug script
```

---

## Extensiones (Contrib)

| Paquete | Header | Descripción |
|---------|--------|-------------|
| `hbct` | `hbct.ch` | Herramientas compresión/archivos |
| `hbziparc` | `hbziparc.ch` | ZIP/TAR/GZIP |
| `hbzlib` | `hbzlib.ch` | zlib |
| `hbmzip` | `hbmzip.ch` | minizip |
| `hbcurl` | `hbcurl.ch` | libcurl HTTP/FTP |
| `hbtip` | `hbtip.ch` | TIP (protocolos internet) |
| `hbnetio` | `hbnetio.ch` | I/O red |
| `hbssl` | `hbssl.ch` | OpenSSL |
| `hbodbc` | `sql.ch` | ODBC |
| `hbmysql` | `mysql.ch` | MySQL/MariaDB |
| `hbpgsql` | `pgsql.ch` | PostgreSQL |
| `hbsqlite3` | `sqlite3.ch` | SQLite |
| `hbpng` | `png.ch` | PNG |
| `hbhpdf` | `hbhpdf.ch` | Haru PDF |
| `hbgtgui` | `gtgui.ch` | GT GUI |
| `hbwin` | `hbwin.ch` | Win32 API |
| `hbpp` | `hbpp.ch` | Preprocesador |
| `xhb` | `xhb.ch` | xHarbour compat |

### Usar en hbmk2
```text
hbmk2 main.prg hbct.hbc hbziparc.hbc hbcurl.hbc hbssl.hbc
```

---

## Referencias Completas (Markdown)

| Documento | Ubicación |
|-----------|-----------|
| class_tp.md | `Md/class_tp.md` |
| clipper.md | `Md/clipper.md` |
| cmpopt.md | `Md/cmpopt.md` |
| codebloc.md | `Md/codebloc.md` |
| codestyl.md | `Md/codestyl.md` |
| c_std.md | `Md/c_std.md` |
| destruct.md | `Md/destruct.md` |
| dirstruc.md | `Md/dirstruc.md` |
| gmake.md | `Md/gmake.md` |
| gtapi.md | `Md/gtapi.md` |
| gtslang.md | `Md/gtslang.md` |
| hdr_tpl.md | `Md/hdr_tpl.md` |
| howtorel.md | `Md/howtorel.md` |
| howtovcs.md | `Md/howtovcs.md` |
| locks.md | `Md/locks.md` |
| oldnews.md | `Md/oldnews.md` |
| pcode.md | `Md/pcode.md` |
| pp.md | `Md/pp.md` |
| pragma.md | `Md/pragma.md` |
| statics.md | `Md/statics.md` |
| todo.md | `Md/todo.md` (Harbour TODO) |
| tracing.md | `Md/tracing.md` |
| transfrm.md | `Md/transfrm.md` |
| vm.md | `Md/vm.md` |
| windll.md | `Md/windll.md` |
| xhb-diff.md | `Md/xhb-diff.md` |

---

## URLs Oficiales

| Recurso | URL |
|---------|-----|
| Harbour Project | https://harbour-project.org/ |
| Harbour GitHub | https://github.com/harbour/core |
| hbmk2 GitHub | https://github.com/harbour/hbmk2 |
| Harbour Docs | https://harbour.github.io/doc/ |
| Harbour Wiki | https://github.com/harbour/core/wiki |

---

*Generado: 10/12/2026 - Basado en Harbour 3.2.0dev MSVC22 x64*