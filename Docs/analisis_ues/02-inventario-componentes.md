# Inventario de Archivos y Componentes - UEStudio

## Ejecutables Principales

| Archivo | Tamaño | Versión | Descripción | Empresa |
|---------|--------|---------|-------------|---------|
| `UEStudio.exe` | 34,793,592 B (33.2 MB) | 24.0.0.28 | IDE Principal | UltraEdit, Inc. |
| `uestudio.com` | 316,536 B | - | Versión consola | - |
| `lmeditor.exe` | 4,293,240 B | 1.0.0.1 | Log Message Editor | UltraEdit, Inc. |
| `idmcl.exe` | 3,422,704 B | - | (sin versioninfo) | - |
| `IDMUpdate.exe` | 8,808,056 B | 2.0.0.91 | EasyUpdate | UltraEdit, Inc. |
| `UACHelper.exe` | 3,182,712 B | 1.0.0.6 | UAC Helper Utility | UltraEdit, Inc. |
| `UEDOS32.exe` | 307,832 B | - | (sin versioninfo) | - |
| `uehh.exe` | 92,792 B | - | (sin versioninfo) | - |
| `uetools.exe` | 6,293,112 B | - | (sin versioninfo) | - |
| `mymake.exe` | 366,712 B | - | (sin versioninfo) | - |
| `xmllint.exe` | 1,329,784 B | - | XML validator (libxml2) | - |
| `uninstall.exe` | 5,186,168 B | 9.5.3.0 | Setup Factory Runtime | Indigo Rose Corp. |

## DLLs Principales

| Archivo | Tamaño | Versión | Descripción | Empresa |
|---------|--------|---------|-------------|---------|
| `uesres.dll` | 46,451,320 B (44.3 MB) | 24.0.0.28 | Recursos principales | UltraEdit, Inc. |
| `PLUSNative.dll` | 4,031,096 B | 5.23.4.0 | PLUSNative Release Win32 | Concept Software, Inc. |
| `ProtectionPlusDLL.dll` | 10,206,328 B | 1.0.0.61 | Protección de copia | UltraEdit |
| `UEFeaturesDLL.dll` | 680,056 B | 1.0.0.12 | UE Features | UltraEdit, Inc. |
| `ues64ctmn.dll` | 1,292,408 B | 1.0.0.30 | Shell Extension 64-bit | UltraEdit, Inc. |
| `uesctmn.dll` | 1,170,552 B | 1.0.0.30 | Shell Extension 32-bit | UltraEdit, Inc. |
| `uejs.dll` | 995,824 B | - | JavaScript Engine | - |
| `lua5.1.dll` | 359,416 B | - | Lua 5.1 | Lua.org |
| `icudt68.dll` | 28,579,448 B | 68.2.0.0 | ICU Data | Unicode Consortium |
| `icuin68.dll` | 3,334,776 B | 68.2.0.0 | ICU i18n | Unicode Consortium |
| `icuuc68.dll` | 2,754,168 B | 68.2.0.0 | ICU Common | Unicode Consortium |
| `dbghelp.dll` | 1,508,016 B | 6.3.9600 | Windows Image Helper | Microsoft |
| `idm_tidylib.dll` | 891,000 B | - | HTML Tidy | - |
| `KEYLIB32.dll` | 615,920 B | 4.6.0.4 | PLUS KEYLIB32 | Concept Software, Inc. |
| `WebView2Loader.dll` | 158,840 B | 1.0.1462.37 | WebView2 Loader | Microsoft |
| `version.dll` | 18,432 B | - | Version helper | - |
| `ucres.dll` | 12,026,776 B | - | UltraCompare Resources | - |

## Directorios Funcionales

| Directorio | Contenido | Descripción |
|------------|-----------|-------------|
| `configs/` | 80+ subdirectorios | Configuraciones de compiladores |
| `default data/themes/` | 14 archivos `.ue-theme` | Temas de color del editor |
| `extras/fp/` | HTML/JS/CSS | File explorer / preview panel |
| `extras/welcome/` | HTML/JS/CSS/imágenes | Pantalla de bienvenida |
| `git/` | 2 scripts `.bat` | Integración Git (diff/merge) |
| `GNU/` | binarios + licencias | Herramientas GNU (sort, astyle, ctags, libxml2) |
| `insert/` | 3 archivos `.ins` | Snippets C#, C++, Java |
| `ipm/` | HTML/JS/CSS + directorios | Package Manager (IPM) |
| `ipm_UF/` | HTML | UltraFTP package manager |
| `ipm_UFTP/` | HTML | UFTP package manager |
| `lst/` | 7 archivos `gl_*.js/.cs/.py/.php` | Listas de funciones para autocompletado |
| `plugins/` | 5 plugins JS | Sistema de extensiones |
| `projects/` | 80+ subdirectorios | Plantillas de proyecto por compilador |
| `scripts/` | 4 archivos `.js` | Scripts de automatización |
| `template/language/` | 17 archivos `.xml` | Plantillas de código por lenguaje |
| `tools/jsl/` | `jsl.exe` + config | JavaScript Lint |
| `translations/es/` | 2 archivos `.mo` | Traducción español (gettext) |
| `uclite/` | UltraCompare Lite | Comparador de archivos incluido |
| `Uninstall/` | Recursos desinstalador | Imágenes, datos, DLLs |
| `wordfiles/` | 23 archivos `.uew` + legacy | Definiciones de resaltado de sintaxis |

## Archivos de Datos y Configuración

| Archivo | Tamaño | Descripción |
|---------|--------|-------------|
| `changes_ues.txt` | 116,484 B | Historial de cambios |
| `uespawn.dat` | 17,780,224 B | Datos de spawn/plantillas (binario) |
| `taglist.uet` | 54,041 B | Tag list para HTML/XML |
| `uestudio.lng` | 558,498 B | Archivo de idioma |
| `UEStudio.chm` | 2,800,531 B | Ayuda en formato CHM |

## Subdirectorios de `configs/` (Compiladores Soportados - Muestra)

### Harbour/xHarbour/FiveWin
- `Harbour0906` ... `Harbour1606`, `Harbour27`, `Harbour1201`, `Harbour1301`, `Harbour1312`, `Harbour1509`, `Harbour1606`
- `Harbource0808`
- `xHarbour Compiler`, `xHarbour Compiler 1`
- `xHarbour0308` ... `xHarbour1606`, `xHarbour27`, `xHarbour1201`, `xHarbour1301`, `xHarbour1312`, `xHarbour1509`, `xHarbour1606`

### Microsoft
- `Microsoft Visual C++ Compiler`
- `Microsoft Visual C++ Toolkit 2003`
- `Visual Studio 2005`, `2008`, `2010`
- `Microsoft .NET`
- `Microsoft MASM32 Compiler`
- `Microsoft Quick C Compiler`

### Borland/Embarcadero
- `Borland C++ Compiler`
- `Borland Inprise Compiler`
- `Borland Pascal 7`
- `Turbo C Compiler`, `Turbo C++ Compiler`, `Turbo Pascal 6`
- `Turbo Assembler`

### GNU/Open Source
- `GNU Prolog`
- `MinGW Compiler`
- `Cygwin Compiler`
- `DJGPP Compiler`
- `Open Watcom C++ Compiler` (v1.7 y actual)
- `SDCC`
- `Netwide Assembler`
- `Flat Assembler`
- `GoAsm Assembler`

### Otros
- `Intel C++ Compiler`
- `Digital Mars Compiler`
- `Lcc win32 Compiler`
- `Java Compiler`
- `Salford FTN77`
- `PowerBASIC Compiler`
- `PureBasic Compiler`
- `TMT Pascal`
- `WiX Compiler`
- `WinAVR Compiler`
- `Keil C51 Compiler`
- `Microchip C Compiler`
- `PICC Compiler`
- `HLA Compiler (masm32+)`
- `Cosmic ST7 C Compiler`
- `ImageCraft Compiler`
- `Hi-Tech` (8051, PICC-18, XA)
- `R3C Compiler`
- `Tasking C Compiler`
- `Renesas NC30 Compiler`
- `ARM Compiler`, `ARM IAR C++ Compiler`
- `A386 Assembler`, `CC386 Compiler`, `Pass32 Assembler`
- `Kick Assembler`, `Lazy Assembler`
- `Pacific C Compiler`
- `Small C Compiler`
- `SPHiNX C-- Compiler`
- `KPIT GNUSH Compiler`
- `Diab C++ Compiler`
- `GNAT Ada95 Compiler`
- `G95 Fortran Compiler`
- `ErLang`
- `Clipper`
- `COBOL Compiler`
- `Delphi`
- `Alaska XBase++`

## Subdirectorios de `projects/` (Plantillas de Proyecto - Muestra)

Misma lista que `configs/` - cada compilador tiene sus plantillas de proyecto.

### Harbour (ejemplo)
- `dialog.wiz` - Diálogo
- `dialog_vc32.wiz` - Diálogo VC++ 32-bit
- `window.wiz` - Ventana principal
- `window_64.wiz` - Ventana 64-bit
- `window_vc32.wiz` - Ventana VC++ 32-bit

## Wordfiles (Resaltado de Sintaxis) - `wordfiles/`

| Archivo | Tamaño | Lenguaje |
|---------|--------|----------|
| `batch.uew` | 2,661 B | Batch/DOS |
| `csharp.uew` | 2,244 B | C# |
| `css.uew` | 27,858 B | CSS |
| `c_cplusplus.uew` | 4,539 B | C/C++ |
| `html.uew` | 24,735 B | HTML |
| `java.uew` | 8,934 B | Java |
| `javascript.uew` | 9,769 B | JavaScript |
| `json.uew` | 355 B | JSON |
| `markdown.uew` | 316 B | Markdown |
| `mysql.uew` | 4,067 B | MySQL |
| `perl.uew` | 4,933 B | Perl |
| `php.uew` | 140,489 B | PHP |
| `powershell.uew` | 21,133 B | PowerShell |
| `python.uew` | 6,639 B | Python |
| `ruby.uew` | 9,158 B | Ruby |
| `shell.uew` | 4,522 B | Shell |
| `vbscript.uew` | 9,498 B | VBScript |
| `visualbasic.uew` | 8,363 B | Visual Basic |
| `wf.uew` | 1,954 B | Workflow |
| `xml.uew` | 15,575 B | XML |
| `xbase.uew` | 7,043 B | xBase/Clipper |
| `xbase++.uew` | 9,296 B | Xbase++ |

### Legacy (`wordfiles/legacy/`)
Versiones anteriores de: csharp, css, c_cplusplus, html, java, javascript, mysql, perl, php, python, ruby, vbscript, visualbasic, xml

## LST Files (Listas de Funciones/API) - `lst/`

| Archivo | Tamaño | Lenguaje |
|---------|--------|----------|
| `gl_js.js` | 38,201 B | JavaScript |
| `gl_pascal.cs` | 76,404 B | Pascal (C# syntax) |
| `gl_pb.pb` | 28,752 B | PowerBuilder |
| `gl_php.php` | 194,070 B | PHP |
| `gl_py.py` | 354,267 B | Python |
| `gl_rb.rb` | 16 B | Ruby (mínimo) |
| `gl_vbs.cs` | 5,948 B | VBScript (C# syntax) |

## Templates de Lenguaje - `template/language/`

| Archivo | Tamaño | Lenguaje |
|---------|--------|----------|
| `batch-tpl.xml` | 68 B | Batch |
| `csharp-tpl.xml` | 3,487 B | C# |
| `css-tpl.xml` | 1,054 B | CSS |
| `c_cplusplus-tpl.xml` | 3,673 B | C/C++ |
| `html-tpl.xml` | 2,409 B | HTML |
| `java-tpl.xml` | 2,485 B | Java |
| `javascript-tpl.xml` | 1,066 B | JavaScript |
| `mysql-tpl.xml` | 805 B | MySQL |
| `perl-tpl.xml` | 894 B | Perl |
| `php-tpl.xml` | 9,719 B | PHP |
| `powershell-tpl.xml` | 217 B | PowerShell |
| `python-tpl.xml` | 867 B | Python |
| `ruby-tpl.xml` | 689 B | Ruby |
| `shell-tpl.xml` | 68 B | Shell |
| `vbscript-tpl.xml` | 982 B | VBScript |
| `visualbasic-tpl.xml` | 975 B | Visual Basic |
| `wf-tpl.xml` | 68 B | Workflow |

## Scripts - `scripts/`

| Archivo | Tamaño | Descripción |
|---------|--------|-------------|
| `header.js` | 1,517 B | Insertar cabecera |
| `hello.js` | 1,105 B | Ejemplo Hello World |
| `reverseLine.js` | 1,618 B | Invertir línea |
| `stringvar.js` | 1,608 B | Variable de cadena |

## Plugins - `plugins/`

| Plugin | Versión | Script | Descripción |
|--------|---------|--------|-------------|
| Code Surround | 1.2 | CodeSurround.js | Envoltura de código con delimitadores |
| Split File | 1.1 | SplitFile.js | División de archivos grandes |
| JSON to XML | 1.1 | XmlConverter.js + json-to-xml.js | Conversión JSON a XML |
| SQL Formatter | 1.3 | SQLFormatter.js + sql-formatter-min.js | Formateo SQL |
| Tabs to Spaces | 1.0 | ConvertTabsToSpacesLeading.js | Conversión tabs iniciales a espacios |

## Temas - `default data/themes/`

14 temas `.ue-theme` (35-55 KB cada uno):
- Charcoal, Classic, Espresso, Glitch, Midnight
- Modern Light, Monokai Pro, One Dark, Predawn
- Slate, Sterling, Studio Dark, Titanium, Twilight

## Traducciones - `translations/es/`

| Archivo | Tamaño | Descripción |
|---------|--------|-------------|
| `skpp.mo` | 29,878 B | Catálogo gettext (editor) |
| `wxstd.mo` | 115,544 B | Catálogo gettext (wxWidgets std) |

## UltraCompare Lite - `uclite/`

| Archivo | Tamaño | Versión | Descripción |
|---------|--------|---------|-------------|
| `ucl.exe` | 32,461,208 B | 22.20.0.28 | UltraCompare Professional (Lite) |
| `ucres.dll` | 12,026,776 B | - | Recursos UltraCompare |
| `ucl.chm` | 301,943 B | - | Ayuda UltraCompare |
| `default data/themes/` | 7 temas | - | Temas UltraCompare |

## GNU Tools - `GNU/`

| Archivo | Tamaño | Descripción |
|---------|--------|-------------|
| `astyle.exe` | 642,032 B | Artistic Style - formateador código |
| `cmark-gfm.dll` | 217,208 B | CommonMark GFM parser |
| `cmark-gfm-extensions.dll` | 477,36 B | Extensiones GFM |
| `cmark-gfm.exe` | 32,152 B | CLI CommonMark |
| `ctags.exe` | 1,022,584 B | Exuberant Ctags - índice símbolos |
| `libxml2.dll` | 1,489,016 B | XML parsing library |
| `sort.exe` | 119,440 B | GNU sort (via Cygwin) |
| `cygwin1.dll` | 3,579,960 B | Cygwin runtime |
| `cyggcc_s-seh-1.dll` | 85,648 B | GCC runtime |
| `cygiconv-2.dll` | 1,098,384 B | iconv |
| `cygintl-8.dll` | 53,392 B | gettext |

---

*Inventario generado automáticamente desde `C:\Program Files\IDM Computer Solutions\UEStudio\` el 10/12/2026*
*Modo: Solo lectura - No se modificaron archivos*