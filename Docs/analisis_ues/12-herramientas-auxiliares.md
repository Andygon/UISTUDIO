# Herramientas Auxiliares Incluidas - UEStudio

## Resumen

UEStudio incluye **10+ ejecutables auxiliares** que extienden la funcionalidad del IDE principal. Cada herramienta tiene un propósito específico y se invoca desde el IDE o línea de comandos.

---

## 1. IDMUpdate.exe - Actualizador Automático

| Atributo | Valor |
|----------|-------|
| **Archivo** | `IDMUpdate.exe` |
| **Tamaño** | 8,808,056 B (8.4 MB) |
| **Versión** | 2.0.0.91 |
| **Descripción** | EasyUpdate |
| **Producto** | EasyUpdate |
| **Empresa** | UltraEdit, Inc. |
| **Copyright** | © UltraEdit, Inc. All rights reserved |

### Funcionalidad
- Comprobación automática de actualizaciones al inicio
- Descarga e instalación de parches/versiones nuevas
- Configuración: Frecuencia, canal (stable/beta), proxy
- Interfaz: Ventana progreso, changelog, reinicio automático

### Integración UEStudio
- Menú: **Help → Check for Updates**
- Configuración: **Advanced → Configuration → Updates**
- Ejecución silenciosa en background

---

## 2. UACHelper.exe - Elevación de Privilegios

| Atributo | Valor |
|----------|-------|
| **Archivo** | `UACHelper.exe` |
| **Tamaño** | 3,182,712 B (3.0 MB) |
| **Versión** | 1.0.0.6 |
| **Descripción** | UAC helper utility |
| **Producto** | IDM UAC Helper |
| **Empresa** | UltraEdit, Inc. |
| **Copyright** | Copyright (C) 2023 |

### Funcionalidad
- Ejecuta operaciones que requieren elevación (Admin)
- Instalación de shell extensions (`uesctmn.dll`, `ues64ctmn.dll`)
- Registro de asociaciones de archivo (.prg, .ch, .hbp, etc.)
- Modificación de registro HKLM
- Instalación de servicios/depurador

### Integración UEStudio
- Invocado automáticamente al instalar/actualizar
- Diálogo UAC nativo de Windows
- Operaciones atómicas (todo o nada)

---

## 3. uetools.exe - Herramientas Varias

| Atributo | Valor |
|----------|-------|
| **Archivo** | `uetools.exe` |
| **Tamaño** | 6,293,112 B (6.0 MB) |
| **Versión** | Sin VersionInfo |

### Funcionalidad (Inferida por nombre y tamaño)
- Utilidades de mantenimiento del IDE
- Limpieza de archivos temporales
- Reconstrucción de índices/cachés
- Reparación de configuración corrupta
- Migración de settings entre versiones
- Diagnóstico de instalación

---

## 4. uehh.exe - Ayuda HTML/Help Handler

| Atributo | Valor |
|----------|-------|
| **Archivo** | `uehh.exe` |
| **Tamaño** | 92,792 B (90 KB) |
| **Versión** | Sin VersionInfo |

### Funcionalidad
- Handler para archivos `.chm` (HTML Help)
- Navegación contextual (F1 en palabra clave → tema ayuda)
- Búsqueda en índice/help
- Integración con `UEStudio.chm` (2.7 MB)

---

## 5. mymake.exe - Build System Propio

| Atributo | Valor |
|----------|-------|
| **Archivo** | `mymake.exe` |
| **Tamaño** | 366,712 B (358 KB) |
| **Versión** | Sin VersionInfo |

### Funcionalidad
- Motor de build interno de UEStudio
- Parsea configuraciones `configs/<Compiler>/Application`
- Ejecuta comandos de compilación/link en orden
- Maneja dependencias (timestamp checking)
- Paralelización de compilaciones (múltiples .c → .obj)
- Captura salida → Ventana Output/Build
- Parsing de errores/warnings → Lista de errores (doble click → línea)

### Integración
- **Build → Compile** (Ctrl+F7)
- **Build → Build** (F7)
- **Build → Rebuild All** (Ctrl+Shift+F7)
- **Build → Execute** (Ctrl+F5)

---

## 6. idmcl.exe - Command Line Interface

| Atributo | Valor |
|----------|-------|
| **Archivo** | `idmcl.exe` |
| **Tamaño** | 3,422,704 B (3.3 MB) |
| **Versión** | Sin VersionInfo |

### Funcionalidad (Inferida)
- **IDM Command Line** - Versión CLI del editor
- Edición no interactiva de archivos (sed-like)
- Operaciones batch: search/replace, format, convert
- Automatización via scripts/batch files
- Integración con CI/CD pipelines

### Uso Típico
```cmd
idmcl.exe /find "TODO" /replace "FIXME" *.prg
idmcl.exe /format /indent=4 /tabsize=4 main.prg
idmcl.exe /compile project.uep /config=Release
```

---

## 7. UEDOS32.exe - Utilidad DOS/Console

| Atributo | Valor |
|----------|-------|
| **Archivo** | `UEDOS32.exe` |
| **Tamaño** | 307,832 B (300 KB) |
| **Versión** | Sin VersionInfo |

### Funcionalidad
- Ejecución de comandos DOS/consola desde el IDE
- Captura de salida stdout/stderr
- Redirección a ventana Output
- Soporte para comandos largos (> 8192 chars)
- Manejo de paths con espacios/unicode

---

## 8. xmllint.exe - Validador XML

| Atributo | Valor |
|----------|-------|
| **Archivo** | `xmllint.exe` |
| **Tamaño** | 1,329,784 B (1.3 MB) |
| **Versión** | Sin VersionInfo |
| **Origen** | libxml2 (GNU) - `GNU/src/source_code.txt` |

### Funcionalidad
- Validación XML contra DTD/XSD
- Formateo/pretty-print XML
- XPath queries
- Canonicalización XML
- Detección de encoding

### Integración UEStudio
- **Tools → XML → Validate**
- **Tools → XML → Format**
- Asociado a archivos `.xml`, `.xsd`, `.dtd`, `.config`

---

## 9. lmeditor.exe - Log Message Editor

| Atributo | Valor |
|----------|-------|
| **Archivo** | `lmeditor.exe` |
| **Tamaño** | 4,293,240 B (4.1 MB) |
| **Versión** | 1.0.0.1 |
| **Descripción** | Log Message Editor |
| **Producto** | UEStudio |
| **Empresa** | UltraEdit, Inc. |
| **Copyright** | Copyright (C) 2024 |

### Funcionalidad
- Editor especializado para archivos de log
- Parsing de formatos comunes (syslog, Apache, IIS, custom)
- Filtrado por nivel (ERROR, WARN, INFO, DEBUG)
- Búsqueda/resaltado de patrones
- Export a CSV/HTML
- Análisis estadístico (frecuencia errores, timeline)

### Integración
- **File → Open Log File...**
- Asociado a `.log`, `.txt` (con heurística)
- Ventana dedicada con toolbar de filtros

---

## 10. uestudio.com - Versión Consola

| Atributo | Valor |
|----------|-------|
| **Archivo** | `uestudio.com` |
| **Tamaño** | 316,536 B (309 KB) |
| **Versión** | Sin VersionInfo |

### Diferencia .exe vs .com
| Aspecto | `UEStudio.exe` | `uestudio.com` |
|---------|----------------|----------------|
| **Subsistema** | Windows (GUI) | Console |
| **Ventana** | Propia | Hereda consola padre |
| **Stdout/Stderr** | No visible | Visible en terminal |
| **Uso** | GUI normal | Scripts, CI/CD, debugging |

### Casos de Uso .com
```cmd
# Compilar desde línea de comandos
uestudio.com /build MyProject.uep /config Release

# Ejecutar macro/script
uestudio.com /script "format_all.js" *.prg

# Buscar/reemplazar en lote
uestudio.com /find "old_func" /replace "new_func" /files "*.prg"
```

---

## 11. uninstall.exe - Desinstalador

| Atributo | Valor |
|----------|-------|
| **Archivo** | `uninstall.exe` |
| **Tamaño** | 5,186,168 B (4.9 MB) |
| **Versión** | 9.5.3.0 |
| **Producto** | Setup Factory Runtime |
| **Empresa** | Indigo Rose Corporation |

### Funcionalidad
- Desinstalación completa (archivos, registro, shortcuts, shell extensions)
- Limpieza de archivos de usuario (opcional: settings, proyectos)
- Rollback en caso de error
- UI con progreso, confirmaciones

### Recursos Apoyo (`Uninstall/`)
| Archivo | Tamaño | Propósito |
|---------|--------|-----------|
| `IRIMG1.BMP` | 494 KB | Banner instalador |
| `IRIMG2.BMP` | 494 KB | Imagen wizard |
| `IRIMG3.BMP` | 494 KB | Imagen final |
| `IRIMG4/5/6.BMP` | ~0.5 KB | Iconos pequeños |
| `ues_rnd.ico` | 228 KB | Icono desinstalador |
| `uninstall.dat` | 622 KB | Lista archivos/registro |
| `uninstall.xml` | 202 KB | Configuración flujo |
| `wiseremoval32/64.dll` | 157/180 KB | Engine desinstalación |

---

## 12. jsl.exe - JavaScript Lint

| Atributo | Valor |
|----------|-------|
| **Archivo** | `tools/jsl/jsl.exe` |
| **Tamaño** | 571,688 B (558 KB) |
| **Config** | `tools/jsl/jsl.default.conf` (6 KB) |

### Funcionalidad
- Análisis estático JavaScript (Crockford's JSLint)
- Detección: variables no declaradas, == vs ===, eval, with, etc.
- Configurable via `.jsl.conf` o `jsl.default.conf`
- Salida parsable (línea, columna, código, mensaje)

### Integración
- **Tools → JavaScript Lint**
- Configuración: **Advanced → Configuration → JavaScript Lint**
- Auto-lint on save (opcional)

---

## 13. GNU Tools (Embedded)

### astyle.exe - Artistic Style
| Atributo | Valor |
|----------|-------|
| **Archivo** | `GNU/astyle.exe` |
| **Tamaño** | 642,032 B (627 KB) |
| **Fuente** | http://astyle.sourceforge.net |
| **Licencia** | LGPL v3 / MIT |

**Función**: Formateo automático código C/C++/C#/Java
- Estilos: ANSI, GNU, Linux, K&R, Stroustrup, Allman, Whitesmith, etc.
- Opciones: indentación, llaves, espacios, padding, alineación

### ctags.exe - Exuberant Ctags
| Atributo | Valor |
|----------|-------|
| **Archivo** | `GNU/ctags.exe` |
| **Tamaño** | 1,022,584 B (998 KB) |
| **Fuente** | http://ctags.sourceforge.net |
| **Licencia** | GPL v2 |

**Función**: Genera índices de símbolos (tags) para navegación
- Soporta: C, C++, Java, C#, PHP, JavaScript, Python, etc.
- Output: `tags` file (vi-compatible) o JSON
- Integración: **Search → Find Symbol** (Ctrl+F11)

### cmark-gfm.exe - CommonMark GitHub Flavored Markdown
| Atributo | Valor |
|----------|-------|
| **Archivo** | `GNU/cmark-gfm.exe` |
| **Tamaño** | 32,152 B (31 KB) |
| **DLLs** | `cmark-gfm.dll` (217 KB), `cmark-gfm-extensions.dll` (477 KB) |
| **Fuente** | https://github.com/github/cmark-gfm |

**Función**: Parser/renderizador Markdown → HTML
- Extensiones GFM: tables, strikethrough, autolinks, task lists
- Uso: Preview Markdown en editor, export HTML

### libxml2.dll + xmllint.exe
| Atributo | Valor |
|----------|-------|
| **DLL** | `GNU/libxml2.dll` (1.5 MB) |
| **CLI** | `xmllint.exe` (1.3 MB) |
| **Fuente** | http://xmlsoft.org |
| **Licencia** | MIT |

**Función**: Parsing, validación, XPath, XSLT, canonicalización XML

### sort.exe (GNU Coreutils via Cygwin)
| Atributo | Valor |
|----------|-------|
| **Archivo** | `GNU/sort/sort.exe` |
| **Tamaño** | 119,440 B (117 KB) |
| **Deps** | `cygwin1.dll` (3.5 MB), `cyggcc_s-seh-1.dll`, `cygiconv-2.dll`, `cygintl-8.dll` |

**Función**: Ordenación de líneas de texto (sort, uniq, etc.)
- Uso interno: sorting de listas, tags, output

---

## 14. ucl.exe - UltraCompare Lite

| Atributo | Valor |
|----------|-------|
| **Archivo** | `uclite/ucl.exe` |
| **Tamaño** | 32,461,208 B (31.0 MB) |
| **Versión** | 22.20.0.28 |
| **Descripción** | UltraCompare Professional |
| **Producto** | UltraCompare Lite |
| **Empresa** | IDM Computer Solutions, Inc. |

### Funcionalidad
- Comparación archivos (texto, binario, carpetas)
- Merge de 3 vias (base, local, remote)
- Integración Git (difftool, mergetool)
- Ignorar espacios, mayúsculas, líneas vacías
- Sync directorios
- Reportes HTML/texto

### Integración Git (Configurada)
```bat
git/uc-difftool.bat:  uc.exe -lt -t "%1" "%2" -title1 "REMOTE" -title2 "LOCAL"
git/uc-mergetool.bat: uc.exe -lt -3 "%1" "%2" "%3" -title1 "REMOTE" -title2 "BASE" -title3 "LOCAL"
```

---

## Tabla Resumen: Herramientas por Categoría

| Categoría | Herramientas |
|-----------|--------------|
| **Actualización/Mantenimiento** | `IDMUpdate.exe`, `uninstall.exe`, `uetools.exe` |
| **Sistema/Permisos** | `UACHelper.exe`, `UEDOS32.exe` |
| **Build/Compile** | `mymake.exe`, `idmcl.exe`, `uestudio.com` |
| **Edición/Procesamiento** | `lmeditor.exe`, `xmllint.exe`, `jsl.exe`, `astyle.exe` |
| **Navegación/Símbolos** | `ctags.exe`, `uehh.exe` |
| **Comparación/Merge** | `uclite/ucl.exe`, `git/uc-*.bat` |
| **Scripting/Automatización** | `idmcl.exe`, `uestudio.com`, `scripts/*.js` |
| **Formateo/Validación** | `astyle.exe`, `xmllint.exe`, `jsl.exe`, `cmark-gfm.exe` |
| **Licensing/Protección** | `PLUSNative.dll`, `KEYLIB32.dll`, `ProtectionPlusDLL.dll` (DLLs) |

---

## Observaciones para UIStudio

### Herramientas a Replicar (MVP)
1. **Build Engine** - Propio (como `mymake.exe`) o delegar a `hbmk2` (Harbour)
2. **CLI Interface** - `uestudio.com` equivalente para CI/CD
3. **Log Viewer** - `lmeditor.exe` útil para debugging Harbour
4. **File Compare** - Integrar diff library (no app externa)
5. **JavaScript Lint** - Para scripts de automatización (opcional)

### Herramientas a REEMPLAZAR/MEJORAR
| UEStudio | UIStudio Moderno |
|----------|------------------|
| `mymake.exe` (propietario) | `hbmk2` (Harbour nativo) + MSBuild/CMake opcional |
| `ctags.exe` (legacy) | **LSP** (Language Server Protocol) para Harbour |
| `astyle.exe` (C/C++ only) | Formatter específico Harbour (propio) |
| `xmllint.exe` | Librería XML nativa (libxml2/Rust/Go) |
| `uclite/ucl.exe` (app externa) | **Diff/Merge integrado** en IDE (paneles) |
| `jsl.exe` (JS only) | ESLint/TypeScript para scripts, Harbour Lint para código |

### Arquitectura Recomendada UIStudio
```
UIStudio.exe (Core IDE)
├── Build System → hbmk2 (Harbour) + MSVC/cl.exe (link)
├── LSP Server → harbour-lsp (propio o fork)
├── Diff Engine → Diff/Match/Patch (Google) o similar
├── Formatter → Propio (Harbour syntax tree based)
├── Log Viewer → Panel integrado (no exe separado)
├── CLI → uistudio.com (console subsystem)
└── Updater → WinSparkle / custom (GitHub Releases)
```

---

*Documentado desde `C:\Program Files\IDM Computer Solutions\UEStudio\` el 10/12/2026*
*Análisis de VersionInfo, strings, integración menús y arquitectura*