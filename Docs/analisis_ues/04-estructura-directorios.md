# Estructura de Directorios y Archivos Funcionales - UEStudio

## Vista General de la Instalación

```
C:\Program Files\IDM Computer Solutions\UEStudio\
├── UEStudio.exe                 # Ejecutable principal (34.8 MB)
├── uestudio.com                 # Versión consola
├── uesres.dll                   # Recursos principales (46.5 MB)
├── PLUSNative.dll               # Licensing/Protection (4.0 MB)
├── ProtectionPlusDLL.dll        # Copy protection (10.2 MB)
├── UEFeaturesDLL.dll            # Features DLL (0.7 MB)
├── ues64ctmn.dll                # Shell extension x64 (1.3 MB)
├── uesctmn.dll                  # Shell extension x86 (1.2 MB)
├── uejs.dll                     # JavaScript engine (1.0 MB)
├── lua5.1.dll                   # Lua 5.1 (0.4 MB)
├── icudt68.dll                  # ICU Data (27.3 MB)
├── icuin68.dll                  # ICU i18n (3.2 MB)
├── icuuc68.dll                  # ICU Common (2.6 MB)
├── dbghelp.dll                  # Debugging support (1.4 MB)
├── idm_tidylib.dll              # HTML Tidy (0.9 MB)
├── KEYLIB32.dll                 # License management (0.6 MB)
├── WebView2Loader.dll           # WebView2 (0.2 MB)
├── version.dll                  # Version helper (18 KB)
├── uespawn.dat                  # Spawn data/templates (17.8 MB)
├── taglist.uet                  # HTML/XML tag list (54 KB)
├── uestudio.lng                 # Language file (558 KB)
├── UEStudio.chm                 # Help file (2.7 MB)
├── changes_ues.txt              # Changelog (116 KB)
├── uninstall.exe                # Uninstaller (5.2 MB)
│
├── configs/                     # CONFIGURACIONES DE COMPILADORES (80+)
│   ├── Harbour*/                # 12 configuraciones Harbour
│   ├── xHarbour*/               # 20+ configuraciones xHarbour
│   ├── Microsoft Visual C++*/   # 5 configuraciones MSVC
│   ├── Borland*/                # 4 configuraciones Borland
│   ├── Turbo*/                  # 3 configuraciones Turbo
│   ├── Visual Studio*/          # 3 configuraciones VS
│   ├── GNU*/                    # 3 configuraciones GNU
│   ├── MinGW Compiler/          # MinGW
│   ├── Open Watcom*/            # 2 configuraciones Watcom
│   ├── Intel C++ Compiler/      # Intel
│   ├── Digital Mars Compiler/   # Digital Mars
│   ├── Lcc win32 Compiler/      # LCC
│   ├── Java Compiler/           # Java
│   ├── ... (50+ más)
│
├── default data/
│   └── themes/                  # 14 temas .ue-theme
│
├── extras/
│   ├── fp/                      # File explorer panel (HTML/JS/CSS)
│   │   ├── fp.html
│   │   ├── style.css
│   │   └── js/                  # arrange.js, localize.js, style.js
│   └── welcome/                 # Welcome screen (HTML/JS/CSS)
│       ├── idmwelcome.html
│       ├── arrange.js
│       ├── strings.js
│       ├── style.css, t2-t5.css
│       └── images/
│
├── git/
│   ├── uc-difftool.bat          # Git diff tool -> uc.exe
│   └── uc-mergetool.bat         # Git merge tool -> uc.exe
│
├── GNU/
│   ├── astyle.exe               # Artistic Style formatter
│   ├── cmark-gfm*.dll           # CommonMark GFM
│   ├── cmark-gfm.exe            # CommonMark CLI
│   ├── ctags.exe                # Exuberant Ctags
│   ├── libxml2.dll              # XML library
│   ├── licenses/                # Licencias GNU tools
│   ├── sort/                    # GNU sort (Cygwin)
│   │   ├── sort.exe
│   │   ├── cygwin1.dll, cyggcc_s-seh-1.dll, cygiconv-2.dll, cygintl-8.dll
│   └── src/
│       └── source_code.txt      # Referencias a fuentes originales
│
├── insert/
│   ├── C# Class.ins             # Snippet C# (1.7 MB)
│   ├── C++ Class.ins            # Snippet C++ (1.7 MB)
│   └── Java Class.ins           # Snippet Java (1.7 MB)
│
├── ipm/                         # Package Manager (HTML/JS)
│   ├── ipm.html, start.html
│   ├── style.css
│   ├── form/, images/, js/, sbexp/, sbscr/
│
├── ipm_UF/                      # UltraFTP Package Manager
│   └── ipm_UF.html
│
├── ipm_UFTP/                    # UFTP Package Manager
│   └── ipm_UFTP.html
│
├── lst/                         # Function/API Lists for Auto-complete
│   ├── gl_js.js                 # JavaScript (38 KB)
│   ├── gl_pascal.cs             # Pascal (76 KB)
│   ├── gl_pb.pb                 # PowerBuilder (29 KB)
│   ├── gl_php.php               # PHP (194 KB)
│   ├── gl_py.py                 # Python (354 KB)
│   ├── gl_rb.rb                 # Ruby (16 B - mínimo)
│   └── gl_vbs.cs                # VBScript (6 KB)
│
├── plugins/                     # Plugin System (JavaScript)
│   ├── code surround/
│   │   ├── CodeSurround.js
│   │   └── manifest.json
│   ├── file splitter/
│   │   ├── SplitFile.js
│   │   └── manifest.json
│   ├── json to xml/
│   │   ├── XmlConverter.js
│   │   ├── json-to-xml.js
│   │   └── manifest.json
│   ├── sql formatter/
│   │   ├── SQLFormatter.js
│   │   ├── sql-formatter-min.js (460 KB)
│   │   └── manifest.json
│   └── tabs to spaces/
│       ├── ConvertTabsToSpacesLeading.js
│       └── manifest.json
│
├── projects/                    # PROJECT TEMPLATES (80+)
│   ├── Harbour/                 # 5 wizards (.wiz)
│   │   ├── dialog.wiz
│   │   ├── dialog_vc32.wiz
│   │   ├── window.wiz
│   │   ├── window_64.wiz
│   │   └── window_vc32.wiz
│   ├── xHarbour*/               # Múltiples versiones
│   ├── Microsoft Visual C++*/   # Project templates
│   ├── Borland*/                # Project templates
│   └── ... (50+ más)
│
├── scripts/                     # Automation Scripts (JavaScript)
│   ├── header.js                # Insert header
│   ├── hello.js                 # Hello world example
│   ├── reverseLine.js           # Reverse line
│   └── stringvar.js             # String variable
│
├── template/
│   └── language/                # Code Templates (17 languages)
│       ├── batch-tpl.xml
│       ├── csharp-tpl.xml
│       ├── css-tpl.xml
│       ├── c_cplusplus-tpl.xml
│       ├── html-tpl.xml
│       ├── java-tpl.xml
│       ├── javascript-tpl.xml
│       ├── mysql-tpl.xml
│       ├── perl-tpl.xml
│       ├── php-tpl.xml
│       ├── powershell-tpl.xml
│       ├── python-tpl.xml
│       ├── ruby-tpl.xml
│       ├── shell-tpl.xml
│       ├── vbscript-tpl.xml
│       ├── visualbasic-tpl.xml
│       └── wf-tpl.xml
│
├── tools/
│   └── jsl/                     # JavaScript Lint
│       ├── jsl.exe
│       └── jsl.default.conf
│
├── translations/
│   └── es/                      # Spanish Translation (gettext .mo)
│       ├── skpp.mo              # Editor strings (30 KB)
│       └── wxstd.mo             # wxWidgets std (116 KB)
│
├── uclite/                      # UltraCompare Lite (Included)
│   ├── ucl.exe                  # UltraCompare Pro (32.5 MB, v22.20.0.28)
│   ├── ucres.dll                # Resources (12 MB)
│   ├── ucl.chm                  # Help (302 KB)
│   └── default data/themes/     # 7 themes
│
├── Uninstall/                   # Uninstaller Resources
│   ├── IRIMG*.BMP/PNG           # Installer images
│   ├── ues_rnd.ico              # Icon
│   ├── uninstall.dat            # Uninstall data (622 KB)
│   ├── uninstall.xml            # Uninstall config (202 KB)
│   ├── wiseremoval32.dll        # Wise removal 32-bit
│   └── wiseremoval64.dll        # Wise removal 64-bit
│
├── wordfiles/                   # SYNTAX HIGHLIGHTING (23 + legacy)
│   ├── batch.uew
│   ├── csharp.uew
│   ├── css.uew
│   ├── c_cplusplus.uew
│   ├── html.uew
│   ├── java.uew
│   ├── javascript.uew
│   ├── json.uew
│   ├── markdown.uew
│   ├── mysql.uew
│   ├── perl.uew
│   ├── php.uew                  # Largest (140 KB)
│   ├── powershell.uew
│   ├── python.uew
│   ├── ruby.uew
│   ├── shell.uew
│   ├── vbscript.uew
│   ├── visualbasic.uew
│   ├── wf.uew
│   ├── xml.uew
│   ├── xbase.uew                # xBase/Clipper (7 KB)
│   ├── xbase++.uew              # Xbase++ (9 KB)
│   └── legacy/                  # 14 versiones anteriores
│
└── ErrorReporting/
    ├── IDMMonitor.exe           # Crash monitoring (152 KB)
    └── IDMRem.dll               # Error reporting DLL (142 KB)
```

## Análisis Funcional de Directorios Clave

### 1. `configs/` - Motor de Compilación
**Función**: Define cómo compilar, linkar y ejecutar proyectos para cada compilador.
**Estructura por compilador**:
```
<Compiler Name>/
└── Application                  # Archivo de configuración principal
```
**Variables de sustitución**: `$P`, `$Pp`, `$Pn`, `$I`, `$Ip`, `$In`, `$Ie`, `$O`, `$Op`, `$On`, `$Oe`, `$R`, `$T`, `$Tp`, `$Tn`, `$Tn`
**Secciones**: `[Settings]`, `[SettingsInfo]`, `[SettingsReps]`, `[Variables]`, `[Environment]`, `[General]`, `[MakeCommands]`, `[Build]`, `[.PRG]`, `[.C]`, `[.RC]`, etc.

### 2. `projects/` - Plantillas de Proyecto
**Función**: Define archivos iniciales y estructura para nuevos proyectos.
**Formato**: `.wiz` (wizard) con secciones `[UDT]`, `[File0]`, `[File1]`, etc.
**Variables**: `$(PRJNAME)`, `$(PRJPATH)`, `$(PRJDIR)`, `USER`, `COMPUTER`, `TIME`, `DATE`
**Ejemplo Harbour**: Incluye `FiveWin.ch`, función `Main()`, ventana de prueba

### 3. `wordfiles/` - Resaltado de Sintaxis
**Función**: Define reglas de coloreo, plegado, autocompletado por lenguaje.
**Formato**: `.uew` con secciones `/L` (lenguaje), `/C1`-`/Cn` (categorías), `/Function String`, `/Indent Strings`, `/TGBegin` (tag groups)
**Específico Harbour/xBase**: `/Function String` para CLASS, METHOD, PROCEDURE, FUNCTION

### 4. `lst/` - Listas de Funciones (IntelliSense)
**Función**: Proporciona listas de funciones/API para autocompletado.
**Formato**: Archivos específicos por lenguaje (`.js`, `.cs`, `.py`, `.php`, `.pb`, `.rb`)

### 5. `template/language/` - Plantillas de Código
**Función**: Snippets de código insertables por lenguaje.
**Formato**: XML con estructura de plantilla

### 6. `plugins/` - Sistema de Extensiones
**Función**: Extensibilidad vía JavaScript.
**Arquitectura**: Cada plugin = `manifest.json` + script principal (`.js`)
**API**: UltraEdit scripting API (acceso a documento activo, selección, etc.)

### 7. `extras/welcome/` - Pantalla de Bienvenida
**Función**: Onboarding visual (temas, layouts, ribbons)
**Tecnología**: HTML5 + JavaScript + CSS (IE11 compatible)

### 8. `extras/fp/` - Panel Explorador/Preview
**Función**: File preview / explorer panel
**Tecnología**: HTML/JS/CSS

### 9. `ipm/`, `ipm_UF/`, `ipm_UFTP/` - Package Managers
**Función**: Gestión de paquetes/componentes (UltraEdit, UltraFTP, UFTP)
**Tecnología**: HTML/JS/CSS

### 10. `GNU/` - Herramientas GNU Embarcadas
**Función**: Formateo, parsing, tagging, sorting sin dependencias externas
**Componentes**: astyle, ctags, cmark-gfm, libxml2, sort (Cygwin)

### 11. `uclite/` - UltraCompare Integrado
**Función**: Comparación de archivos/carpetas integrada
**Versión**: 22.20.0.28 (Professional Lite)

---

*Estructura documentada desde `C:\Program Files\IDM Computer Solutions\UEStudio\` el 10/12/2026*