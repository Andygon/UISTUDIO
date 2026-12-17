# Análisis de UEStudio (Referencia Funcional)

**Fecha**: 10/12/2026  
**Herramientas**: REA 6.5.0 + Ghidra 12.1.4  
**Objetivo**: Entender arquitectura y funciones clave como referencia para UIStudio IDE

---

## Información Básica

| Propiedad | Valor |
|-----------|-------|
| **Ejecutable** | `C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe` |
| **Tamaño** | 34,793,592 bytes (34.8 MB) |
| **SHA-256** | `a51bbf34e0d61e2df6ccb10a472c08503c386b35e632d8809f0c5ac678334bd8` |
| **Arquitectura** | PE x64 (x86:LE:64:default:windows) |
| **Compilador** | MSVC (sin PDB disponible) |

---

## Dependencias Principales (Importaciones)

### DLLs del Sistema Windows
- `KERNEL32.DLL` - APIs base
- `USER32.DLL` - Ventanas, mensajes, UI
- `GDI32.DLL` - Gráficos
- `SHELL32.DLL` - Shell, archivos, carpetas
- `SHLWAPI.DLL` - Utilidades path/strings
- `ADVAPI32.DLL` - Registro, seguridad
- `OLE32.DLL` / `OLEAUT32.DLL` - COM, Automation
- `COMDLG32.DLL` - Diálogos comunes
- `COMDLG32.DLL` - Diálogos comunes
- `WININET.DLL` - Internet/HTTP
- `URLMON.DLL` - Monikers URL
- `WEBSOCKET` - WebSockets (implícito via WebView2)
- `WS2_32.DLL` - Sockets
- `WINMM.DLL` - Multimedia
- `UXTHEME.DLL` - Temas visuales
- `VERSION.DLL` - Información de versión
- `CRYPT32.DLL` - Criptografía
- `BCRYPT.DLL` - CNG
- `RPCRT4.DLL` - RPC
- `NETAPI32.DLL` - Red
- `WLDAP32.DLL` - LDAP
- `IMM32.DLL` - Input Method Editor
- `USP10.DLL` - Uniscribe (texto complejo)
- `OLEACC.DLL` - Accesibilidad
- `NORMALIZ.DLL` - Normalización Unicode

### DLLs Propias de UEStudio (en su carpeta)
| DLL | Tamaño | Propósito |
|-----|--------|-----------|
| `uesres.dll` | 62.9 MB | Recursos principales (iconos, bitmaps, strings, dialogs) |
| `icuin68.dll` | 3.3 MB | ICU i18n (Unicode, locale, collation) |
| `icuuc68.dll` | 2.7 MB | ICU common (UTF, transliteration) |
| `icudt68.dll` | 28.5 MB | ICU data |
| `uejs.dll` | 0.9 MB | Motor JavaScript (probablemente V8 o similar) |
| `WebView2Loader.dll` | 0.15 MB | Cargador WebView2 (Chromium embebido) |
| `idm_tidylib.dll` | 0.89 MB | HTML Tidy (limpieza/reparación HTML) |
| `PLUSNative.dll` | 4.0 MB | Funciones nativas "Plus" |
| `UEFeaturesDLL.dll` | 0.68 MB | Features específicas UE |
| `ProtectionPlusDLL.dll` | 10.2 MB | Protección/licenciamiento |
| `lua5.1.dll` | 0.36 MB | Scripting Lua 5.1 |
| `ues64ctmn.dll` / `uesctmn.dll` | 5.1/1.1 MB | Context menu shell extensions (64/32 bit) |
| `dbghelp.dll` | 1.5 MB | Debugging support |

### Otros Ejecutables en la Carpeta
| Ejecutable | Tamaño | Propósito |
|------------|--------|-----------|
| `uestudio.com` | 0.3 MB | Versión consola |
| `lmeditor.exe` | 4.0 MB | Editor ligero |
| `idmcl.exe` | 3.4 MB | Command line tools |
| `IDMUpdate.exe` | 8.8 MB | Actualizador |
| `UACHelper.exe` | 3.1 MB | Elevación UAC |
| `uetools.exe` | 6.2 MB | Herramientas auxiliares |
| `mymake.exe` | 0.36 MB | Build system propio |
| `xmllint.exe` | 1.3 MB | Validador XML |
| `UEDOS32.exe` | 0.3 MB | Compatibilidad DOS |

---

## Directorios Funcionales Clave

```
UEStudio/
├── wordfiles/          # Syntax highlighting definitions (19 archivos .uew)
│   ├── xbase.uew       # Clipper/Xbase++ (Harbour compatible)
│   ├── xbase++.uew     # Xbase++ completo
│   ├── c_cplusplus.uew # C/C++
│   └── ...             # Otros lenguajes
├── template/
│   └── language/       # Plantillas de código por lenguaje (16 archivos -tpl.xml)
├── scripts/            # Scripts JavaScript de automatización (4 archivos .js)
├── projects/           # Gestión de proyectos
├── configs/            # Configuraciones
├── plugins/            # Sistema de plugins
├── translations/       # Idiomas (uestudio.lng + otros)
├── insert/             # Snippets/inserts
├── lst/                # Listas de funciones/API
├── extras/             # Herramientas extra
├── git/                # Integración Git
├── ipm/                # Package manager (IPM)
├── ipm_UF/             # IPM UltraFTP
├── ipm_UFTP/           # IPM UFTP
├── uclite/             # UC Lite
├── gnu/                # Herramientas GNU
├── default data/       # Datos por defecto
├── ErrorReporting/     # Reporter de errores
└── Uninstall/          # Desinstalador
```

---

## Wordfiles: Syntax Highlighting para xBase/Harbour

### `xbase.uew` (Clipper/Xbase++)
- **Extensiones**: `prg ch xpj arc PRG CH XPJ ARC`
- **Comentarios**: `*` (col 1), `//`, `/* */`
- **Function Strings**: CLASS, METHOD, PROCEDURE, FUNCTION
- **Indent/Unindent**: `{`, `IF/ELSE/CASE/FOR/WHILE/DO` / `}`, `ENDIF/ENDCASE/NEXT/ENDDO`
- **Categorías**:
  - C1: Functions (300+ funciones Harbour/Clipper)
  - C2: Methods (Xbp* classes)
  - C3: Operators
  - C4: Statements/Commands
  - C5: Constants (`{`, `}`, `#include`, `#define`)
  - C6: Xbp Classes (XbpWindow, XbpBrowse, XbpDialog, etc.)

### `xbase++.uew` (Xbase++ Moderno)
- **Extensiones**: `CH XPJ ARC PRG`
- **Comentarios**: `//`, `/* */`, `*` (línea), `#` (preprocesador)
- **Folding**: `{`, `class`, `method`, `procedure`, `function` / `}`, `endclass`, `return`
- **Categorías con estilos**:
  - C1: Functions (STYLE_FUNCTION) - 500+ funciones
  - C2: Methods (STYLE_METHOD)
  - C3: Commands (STYLE_COMMAND) - comandos SQL, DB, UI
  - C4: Keywords (STYLE_KEYWORD) - control flow, declaraciones
  - C5: Events (STYLE_EVENT) - `xbe_*`, `xbeBRW_*`, `xbeDBO_*`, etc.
  - C6: Statements/Preprocessor (STYLE_STATEMENT) - `#command`, `#define`, `#translate`, etc.
  - C7: Operators (STYLE_OPERATOR)

---

## Templates de Código (`template/language/*.xml`)

Plantillas disponibles (sin Harbour/xBase nativo):
- `c_cplusplus-tpl.xml`, `csharp-tpl.xml`, `java-tpl.xml`
- `javascript-tpl.xml`, `php-tpl.xml`, `python-tpl.xml`
- `html-tpl.xml`, `css-tpl.xml`, `xml-tpl.xml`
- `powershell-tpl.xml`, `vbscript-tpl.xml`, `visualbasic-tpl.xml`
- `ruby-tpl.xml`, `perl-tpl.xml`, `mysql-tpl.xml`
- `batch-tpl.xml`, `shell-tpl.xml`, `wf-tpl.xml`

---

## Scripts de Automatización (`scripts/*.js`)

1. `header.js` - Insertar cabecera de archivo
2. `hello.js` - Ejemplo básico
3. `reverseLine.js` - Invertir línea
4. `stringvar.js` - Manipulación de strings

---

## Hallazgos Relevantes para UIStudio

### ✅ Patrones a Adoptar/Adaptar

1. **Wordfile-based Syntax Highlighting**
   - Formato declarativo simple para definir highlighting
   - Categorías separadas: Functions, Methods, Keywords, Operators, Events, Statements
   - Soporte para folding, indentación, comentarios

2. **Arquitectura Modular con DLLs**
   - Core separado de recursos (`uesres.dll` 62 MB)
   - ICU para Unicode/i18n completo
   - WebView2 para UI moderna basada en web
   - JavaScript engine para scripting/extensibilidad
   - Lua como segundo lenguaje de scripting

3. **Gestión de Proyectos**
   - Directorio `projects/` dedicado
   - Integración Git nativa (`git/`)
   - Package manager propio (`ipm/`)

4. **Build System**
   - `mymake.exe` - make propio
   - Integración con compiladores externos

5. **Extensibilidad**
   - Plugins (`plugins/`)
   - Scripts JS (`scripts/`)
   - Templates por lenguaje (`template/language/`)
   - Context menu shell extensions

6. **Editor Features**
   - Múltiples wordfiles por lenguaje
   - Folding basado en braces/keywords
   - Auto-indent/unindent contextual
   - Function/method parsing para navegación

### ⚠️ Limitaciones Observadas

1. **Sin PDB** - No hay símbolos de debug públicos
2. **Protección fuerte** - `ProtectionPlusDLL.dll` (10 MB) sugiere anti-reversing
3. **Análisis completo lento** - 34 MB PE tarda >5 min en Ghidra headless
4. **No hay wordfile Harbour específico** - Usa xbase.uew/xbase++.uew genéricos

---

## Próximos Pasos de Análisis

- [ ] Analizar `uesres.dll` para recursos (dialogs, menus, iconos)
- [ ] Examinar `lst/` para listas de funciones/API
- [ ] Revisar `insert/` para snippets
- [ ] Analizar `projects/` para formato de proyecto
- [ ] Ver `configs/` para estructura de configuración
- [ ] Examinar `plugins/` para API de plugins
- [ ] Probar UEStudio UI directamente (observación de comportamiento)

---

## Nota Legal

> Este análisis es **solo lectura** y **estático** con fines de referencia funcional para diseño de UIStudio. No se extrae, reconstruye ni reutiliza código propietario de UEStudio.