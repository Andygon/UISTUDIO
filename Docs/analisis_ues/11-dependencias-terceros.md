# Dependencias y Bibliotecas de Terceros - UEStudio

## Resumen

UEStudio incluye **bibliotecas de terceros embebidas** (statically linked o DLLs privadas) para evitar dependencias del sistema y garantizar funcionamiento consistente. Se identifican 3 categorías: **Licensing/Protection**, **Runtime/Utilities**, **UI/Editing**.

---

## 1. Licensing y Protección (Concept Software / UltraEdit)

| Biblioteca | Archivo | Versión | Tamaño | Proveedor | Propósito |
|------------|---------|---------|--------|-----------|-----------|
| **PLUSNative** | `PLUSNative.dll` | 5.23.4.0 | 4.0 MB | Concept Software, Inc. | Motor de licensing/activación |
| **KEYLIB32** | `KEYLIB32.dll` | 4.6.0.4 | 616 KB | Concept Software, Inc. | Gestión de claves/licencias |
| **ProtectionPlusDLL** | `ProtectionPlusDLL.dll` | 1.0.0.61 | 10.2 MB | UltraEdit | Protección contra copia/anti-tamper |

### PLUSNative.dll
- **Descripción**: "PLUSNative Release Win32"
- **Company**: Concept Software, Inc.
- **Copyright**: © 2023 Concept Software, Inc.
- **OriginalFilename**: PLUSNative.dll
- **Uso probable**: Validación de licencias, activación online/offline, feature gating (UEStudio vs UltraEdit vs UltraCompare)

### KEYLIB32.dll
- **Descripción**: "KEYLIB32 4.6.0.4"
- **Product**: "PLUS KEYLIB32"
- **Company**: Concept Software, Inc.
- **Copyright**: © 2010 Concept Software, Inc.
- **Uso probable**: Criptografía de claves, generación/validación de serial numbers

### ProtectionPlusDLL.dll
- **Product**: "UltraEdit"
- **Company**: UltraEdit
- **Copyright**: (C) 2024
- **OriginalFilename**: Protecti.dll (truncado)
- **Tamaño notable**: 10.2 MB - **la DLL más grande después de uesres.dll**
- **Uso probable**: Anti-debug, anti-dump, integrity checks, code obfuscation, anti-tamper

**Observación**: Tres capas de protección (PLUSNative + KEYLIB32 + ProtectionPlus) sugieren esquema de licensing empresarial robusto.

---

## 2. Internacionalización y Unicode (ICU Project)

| Biblioteca | Archivo | Versión | Tamaño | Descripción |
|------------|---------|---------|--------|-------------|
| **ICU Data** | `icudt68.dll` | 68.2.0.0 | 27.3 MB | Datos ICU (locales, collation, timezones, etc.) |
| **ICU i18n** | `icuin68.dll` | 68.2.0.0 | 3.2 MB | Internacionalización (formato fecha/numero, collation, etc.) |
| **ICU Common** | `icuuc68.dll` | 68.2.0.0 | 2.6 MB | Utilidades comunes (UTF conversion, regex, text boundary, etc.) |

### Detalles ICU 68.2
- **Proyecto**: International Components for Unicode (ICU)
- **Company**: The ICU Project / Unicode, Inc.
- **Licencia**: ICU License (permisiva, tipo MIT/BSD)
- **OriginalFilename**: icudt68.dll, icuin68.dll, icuuc68.dll
- **Uso en UEStudio**:
  - Soporte Unicode completo (UTF-8, UTF-16, UTF-32)
  - Normalización Unicode (NFC, NFD, NFKC, NFKD)
  - Collation (ordenación) multi-idioma
  - Formato fecha/hora/número por locale
  - Detección de límites de palabra/línea/oración
  - Expresiones regulares Unicode (regex)
  - Conversión charsets legacy → Unicode

**Versión**: ICU 68.2 (2019) - **Algo antigua** (actual 2024: ICU 75+). Posible razón: estabilidad, compatibilidad binary, tamaño.

---

## 3. Motor JavaScript Embebido

| Biblioteca | Archivo | Tamaño | Notas |
|------------|---------|--------|-------|
| **uejs.dll** | `uejs.dll` | 996 KB | Motor JS propietario (sin VersionInfo) |

### Análisis uejs.dll
- **Sin VersionInfo** - Compilación interna o stripped
- **Tamaño**: ~1 MB - Compatible con **QuickJS** (~200-500 KB) + bindings o **ChakraCore** stripped
- **Usado por**:
  - `extras/welcome/*.js` - Welcome screen
  - `extras/fp/*.js` - File panel
  - `ipm/*.js` - Package managers
  - `plugins/*/*.js` - Sistema de plugins
  - `scripts/*.js` - User scripts

**Hipótesis**: Motor **QuickJS** (Fabrice Bellard) embebido - ligero, ES2023, sin dependencias, fácil embedding. Alternativa: **ChakraCore** (Microsoft) o **Duktape**.

**Verificación pendiente**: `rea inspect-managed-artifact` o `inspect-pe-resources` en `uejs.dll`.

---

## 4. Motor Lua 5.1

| Biblioteca | Archivo | Tamaño | Notas |
|------------|---------|--------|-------|
| **Lua 5.1** | `lua5.1.dll` | 359 KB | Lua 5.1 estándar |

### Detalles
- **Versión**: 5.1 (2006) - **Muy antigua** (actual: 5.4.6)
- **Tamaño**: 359 KB - Típico de Lua 5.1 estándar
- **Sin VersionInfo** - Build estándar
- **Uso probable**: Scripting legacy, macros, automatización antigua
- **Coexistencia**: ¿Por qué Lua + JavaScript? Posiblemente:
  - Lua = Scripting interno/legacy (macros, templates antiguos)
  - JavaScript = UI moderna (welcome, plugins, panels)

---

## 5. Herramientas GNU/Open Source Embarcadas

### `GNU/` Directory
| Herramienta | Archivo | Versión | Tamaño | Licencia | Fuente |
|-------------|---------|---------|--------|----------|--------|
| **Artistic Style** | `astyle.exe` | - | 642 KB | LGPL v3 / MIT | http://astyle.sourceforge.net |
| **Exuberant Ctags** | `ctags.exe` | - | 1.0 MB | GPL v2 | http://ctags.sourceforge.net |
| **CommonMark GFM** | `cmark-gfm.exe/.dll` | - | 217 KB + 477 KB | BSD-2 | https://github.com/github/cmark-gfm |
| **libxml2** | `libxml2.dll` | - | 1.5 MB | MIT | http://xmlsoft.org |
| **xmllint** | `xmllint.exe` | - | 1.3 MB | MIT | http://xmlsoft.org |
| **GNU Sort** | `sort.exe` + Cygwin DLLs | - | 119 KB + 4.8 MB | GPL | https://www.gnu.org/software/coreutils/ |

### Cygwin Dependencies (para sort.exe)
| DLL | Tamaño | Propósito |
|-----|--------|-----------|
| `cygwin1.dll` | 3.5 MB | Cygwin POSIX layer |
| `cyggcc_s-seh-1.dll` | 86 KB | GCC runtime (SEH) |
| `cygiconv-2.dll` | 1.1 MB | Character conversion (iconv) |
| `cygintl-8.dll` | 53 KB | Internationalization (gettext) |

**Licencias**: GPL v2/v3, LGPL, MIT, BSD - **Compatible con uso embebido en app propietaria** (dynamic linking + source available per GNU/GPL).

**Source Code Reference**: `GNU/src/source_code.txt` lista URLs originales de todos los paquetes.

---

## 6. Utilidades del Sistema Windows

| Biblioteca | Archivo | Versión | Proveedor | Propósito |
|------------|---------|---------|-----------|-----------|
| **dbghelp** | `dbghelp.dll` | 6.3.9600.17200 | Microsoft | Debugging support (stack walk, symbol loading, minidump) |
| **WebView2 Loader** | `WebView2Loader.dll` | 1.0.1462.37 | Microsoft | Carga WebView2 (Edge/Chromium embedded) |
| **HTML Tidy** | `idm_tidylib.dll` | - | - | Limpieza/formateo HTML |

### dbghelp.dll
- **Versión**: Windows 8.1 SDK (6.3.9600) - **Antigua** (actual: 10.0.22621+)
- **Uso**: Crash reporting (IDMMonitor.exe), stack traces, symbol resolution para debugger integrado
- **Distribución**: Redistribuible Microsoft - OK embebida

### WebView2Loader.dll
- **Versión**: 1.0.1462.37 (2022 aprox) - **Algo antigua** (actual: 1.0.2xx+)
- **Uso**: Renderizado HTML/CSS/JS en paneles (welcome, file preview, IPM, help)
- **Requisito**: WebView2 Runtime instalado en sistema (Evergreen o Fixed Version)
- **Arquitectura**: Loader shim → busca runtime en sistema → carga `msedgewebview2.dll`

### idm_tidylib.dll
- **Sin VersionInfo** - Build interno de HTML Tidy (libtidyp)
- **Uso**: Limpieza HTML en editor, preview, export

---

## 7. UltraCompare Lite (Incluido)

| Archivo | Versión | Tamaño | Descripción |
|---------|---------|--------|-------------|
| `uclite/ucl.exe` | 22.20.0.28 | 32.5 MB | UltraCompare Professional (Lite) |
| `uclite/ucres.dll` | - | 12.0 MB | Recursos UltraCompare |
| `uclite/ucl.chm` | - | 302 KB | Ayuda |
| `uclite/default data/themes/` | - | 7 temas | Temas de color |

### Integración Git
- `git/uc-difftool.bat`: `uc.exe -lt -t "%1" "%2" -title1 "REMOTE" -title2 "LOCAL"`
- `git/uc-mergetool.bat`: `uc.exe -lt -3 "%1" "%2" "%3" -title1 "REMOTE" -title2 "BASE" -title3 "LOCAL"`

**Valor**: Diferenciación/merge visual integrado sin herramienta externa.

---

## 8. JavaScript Lint (JSL)

| Archivo | Tamaño | Descripción |
|---------|--------|-------------|
| `tools/jsl/jsl.exe` | 572 KB | JavaScript Lint CLI |
| `tools/jsl/jsl.default.conf` | 6 KB | Configuración por defecto |

**Uso**: Validación JS en editor (Tools → JavaScript Lint).

---

## 9. Shell Extensions (Context Menu)

| Archivo | Versión | Tamaño | Arquitectura |
|---------|---------|--------|--------------|
| `uesctmn.dll` | 1.0.0.30 | 1.17 MB | x86 (32-bit) |
| `ues64ctmn.dll` | 1.0.0.30 | 1.29 MB | x64 (64-bit) |

**Descripción**: "Shell Extension DLL" / "UE32CTMN Dynamic Link Library"
**Company**: UltraEdit, Inc.
**Uso**: Menú contextual en Explorer (Edit with UEStudio, Compare with UltraCompare, etc.)
**Ambas versiones**: Para compatibilidad Explorer 32/64-bit en Windows 64-bit.

---

## 10. Error Reporting

| Archivo | Versión | Tamaño | Descripción |
|---------|---------|--------|-------------|
| `ErrorReporting/IDMMonitor.exe` | 1.0.0.2 | 152 KB | Crash monitoring |
| `ErrorReporting/IDMRem.dll` | - | 142 KB | Error reporting DLL |

**IDMMonitor.exe**: "Crash Monitoring and Reporting" - IDM Computer Solutions, Inc.
**Función**: Captura crashes, genera minidumps, envía reportes (opcional).

---

## 11. Desinstalador (Wise/InstallShield)

| Archivo | Versión | Proveedor | Descripción |
|---------|---------|-----------|-------------|
| `uninstall.exe` | 9.5.3.0 | Indigo Rose Corporation | Setup Factory Runtime |
| `Uninstall/wiseremoval32.dll` | - | - | Wise Removal 32-bit |
| `Uninstall/wiseremoval64.dll` | - | - | Wise Removal 64-bit |
| `Uninstall/uninstall.dat` | - | 622 KB | Datos desinstalación |
| `Uninstall/uninstall.xml` | - | 202 KB | Config desinstalación |

**Tecnología**: **Setup Factory** (Indigo Rose) - Instalador comercial.

---

## Matriz de Dependencias por Funcionalidad

| Funcionalidad UEStudio | Dependencias Críticas | Dependencias Opcionales |
|------------------------|----------------------|-------------------------|
| **Editor Core** | `uejs.dll`, `lua5.1.dll`, `uesres.dll` | `idm_tidylib.dll` |
| **Syntax Highlighting** | Wordfiles (internos) | `astyle.exe` (format) |
| **Code Folding/Navigation** | `ctags.exe` (tags) | `cmark-gfm.exe` (MD) |
| **Project/Build** | Configs (internas), `mymake.exe` | `hbmk2` (externo Harbour) |
| **Git Integration** | `git/uc-*.bat`, `uclite/ucl.exe` | Git CLI (externo) |
| **File Compare** | `uclite/ucl.exe`, `ucres.dll` | - |
| **Welcome/Onboarding** | `uejs.dll`, `extras/welcome/*`, `WebView2Loader.dll` | WebView2 Runtime |
| **Package Manager (IPM)** | `uejs.dll`, `ipm/*` | WebView2 Runtime |
| **Scripting/Automation** | `uejs.dll` (JS), `lua5.1.dll` (Lua), `scripts/*` | - |
| **Debugging** | `dbghelp.dll`, `IDMMonitor.exe` | MSVC Debugger (externo) |
| **Licensing/Activation** | `PLUSNative.dll`, `KEYLIB32.dll`, `ProtectionPlusDLL.dll` | - |
| **Unicode/i18n** | `icudt68.dll`, `icuin68.dll`, `icuuc68.dll` | `translations/*.mo` |
| **Shell Integration** | `uesctmn.dll`, `ues64ctmn.dll` | - |
| **Error Reporting** | `IDMMonitor.exe`, `IDMRem.dll`, `dbghelp.dll` | - |

---

## Licencias y Cumplimiento

| Componente | Licencia | Obligaciones UEStudio | Estado |
|------------|----------|----------------------|--------|
| ICU | ICU License (MIT-like) | Attribution, notice | ✅ Incluido en `GNU/licenses/` |
| Artistic Style | LGPL v3 / MIT | Dynamic link OK, source available | ✅ Source ref en `GNU/src/` |
| Ctags | GPL v2 | Source available | ✅ Source ref en `GNU/src/` |
| cmark-gfm | BSD-2 | Attribution | ✅ |
| libxml2 | MIT | Attribution | ✅ |
| Cygwin (sort) | GPL v2 | Source available | ✅ Source ref en `GNU/src/` |
| Lua 5.1 | MIT | Attribution | ⚠️ Sin notice visible |
| QuickJS (hipótesis) | MIT | Attribution | ⚠️ Sin confirmar |
| WebView2 | Microsoft EULA | Runtime distribution | ✅ Loader only |
| dbghelp | Microsoft Redist | Redistributable | ✅ |
| Setup Factory | Commercial | Licensed | ✅ |
| Concept Software (PLUS/KEYLIB) | Commercial | Licensed | ✅ |

---

## Observaciones para UIStudio

### Dependencias a Replicar (MVP)
1. **ICU** - Unicode/i18n esencial para editor moderno → Usar ICU 75+ via vcpkg/Conan
2. **Motor Scripting** - JavaScript (QuickJS/V8) + opcional Lua → QuickJS recomendado (ligero, embebible)
3. **Syntax/Format** - Tree-sitter (moderno) vs wordfiles (legacy) → Tree-sitter para Harbour
4. **Tags/Symbols** - ctags/universal-ctags o LSP → LSP preferible
5. **File Compare** - Integrar diff/match/patch (Google) o lib diff propia
6. **WebView** - WebView2 (Windows) / WebKitGTK (Linux) para welcome, docs, previews
7. **Licensing** - Diseñar propio esquema (no copiar Concept Software)

### Dependencias a EVITAR
- **ProtectionPlusDLL** - Anti-tamper propietario, no replicable
- **Cygwin** - Legacy, usar CRT nativo + herramientas portables
- **Setup Factory** - Usar WiX/Inno Setup/NSIS (open source)
- **ICU 68** - Versión antigua, usar actual

---

*Documentado desde `C:\Program Files\IDM Computer Solutions\UEStudio\` el 10/12/2026*
*Análisis de VersionInfo, strings, arquitectura y referencias fuente*