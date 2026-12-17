# Resumen Ejecutivo - Análisis Técnico de UEStudio

## Información General

| Atributo | Valor |
|----------|-------|
| **Producto** | UEStudio 20 (versión 24.0.0.28) |
| **Desarrollador** | UltraEdit, Inc. / IDM Computer Solutions, Inc. |
| **Ejecutable Principal** | `UEStudio.exe` (34.8 MB) |
| **Arquitectura** | x86_64 (PE32+) |
| **Fecha de Instalación** | 26/04/2024 |
| **Ruta de Instalación** | `C:\Program Files\IDM Computer Solutions\UEStudio\` |

## Hallazgos Principales (Hechos Comprobados)

### 1. Estructura Modular
UEStudio sigue una arquitectura modular con:
- **Ejecutable principal**: `UEStudio.exe` (34.8 MB) - IDE core
- **DLL de recursos masiva**: `uesres.dll` (46.5 MB) - Recursos UI, iconos, cadenas
- **DLLs funcionales especializadas**: 15+ DLLs para características específicas
- **Herramientas auxiliares**: 10+ ejecutables para tareas específicas

### 2. Soporte Nativo para Harbour/xHarbour/FiveWin
**Hecho confirmado**: UEStudio incluye configuraciones completas para:
- **xHarbour Compiler** (múltiples versiones: 0308 a 1606, 27, 1201, 1301, 1312, 1509, 1606)
- **Harbour** (versiones 0906 a 1606, 27, 1201, 1301, 1312, 1509, 1606)
- **FiveWin (FWH)** integración nativa con variables de entorno `FWH`, `FWHI`, `FWHL`
- **Plantillas de proyecto** para aplicaciones FiveWin (ventanas, diálogos, 32/64-bit)
- **Wordfiles** para sintaxis xBase/Clipper/Xbase++

### 3. Sistema de Configuración de Compiladores
El directorio `configs/` contiene **80+ configuraciones** de compiladores, incluyendo:
- Microsoft Visual C++ (2005-2010, Toolkit 2003)
- Borland, Digital Mars, Open Watcom, MinGW
- Intel C++, GNU, Clang/LLVM
- **Harbour/xHarbour** con integración FiveWin completa
- Java, .NET, PHP, Python, etc.

### 4. Motor de Edición y Resaltado
- **Wordfiles**: 23 definiciones de lenguaje (incluye xBase, Xbase++, Harbour)
- **LST files**: 7 listas de funciones/API para autocompletado (PHP, Python, Pascal, etc.)
- **Templates**: 17 plantillas de código por lenguaje
- **Scripts**: 4 scripts de automatización JavaScript

### 5. Plugins y Extensibilidad
Sistema de plugins basado en JavaScript con manifest.json:
1. **Code Surround** v1.2 - Envoltura de código
2. **Split File** v1.1 - División de archivos grandes
3. **JSON to XML** v1.1 - Conversión JSON/XML
4. **SQL Formatter** v1.3 - Formateo SQL (usa sql-formatter library)
5. **Tabs to Spaces** v1.0 - Conversión tabs/espacios

### 6. Integración de Herramientas Externas
- **Git**: diff/merge tools usando `uc.exe` (UltraCompare)
- **UltraCompare Lite** incluido (`uclite\ucl.exe` v22.20.0.28)
- **JavaScript Lint** (`jsl.exe`)
- **Artistic Style** (`astyle.exe`) para formateo
- **CTags** (`ctags.exe`) para navegación de código
- **libxml2/xmllint** para XML
- **GNU sort/cygwin** utilities

### 7. Tecnologías de Terceros Identificadas
| Componente | Versión | Proveedor | Uso |
|------------|---------|-----------|-----|
| ICU | 68.2 | Unicode Consortium | Unicode/ICU support |
| PLUSNative | 5.23.4 | Concept Software | Licensing/Protection |
| ProtectionPlusDLL | 1.0.0.61 | UltraEdit | Copy protection |
| WebView2 | 1.0.1462.37 | Microsoft | Embedded browser |
| dbghelp | 6.3.9600 | Microsoft | Debugging support |
| Lua | 5.1 | Lua.org | Scripting engine |
| KEYLIB32 | 4.6.0.4 | Concept Software | License management |

## Indicios y Observaciones

### Arquitectura de Recursos
- `uesres.dll` (46.5 MB) contiene la mayoría de recursos UI (iconos, bitmaps, strings, dialogs)
- El ejecutable principal es relativamente pequeño (34.8 MB) - arquitectura "thin exe, fat resource DLL"
- 75 recursos de iconos identificados en múltiples resoluciones (16x16 a 128x128, 4-32 bit)

### Sistema de Proyectos
- Basado en archivos `.prj` / grupos de proyecto
- Configuraciones por compilador en `configs/<compiler>/Application`
- Variables de sustitución: `$P`, `$I`, `$O`, `$T`, `$R`, etc.
- Soporte para dependencias externas y generación automática

### Internacionalización
- Traducciones: Español (`translations/es/`) - archivos `.mo` (gettext)
- 14 temas de color predefinidos (`.ue-theme`)
- Welcome screen basado en HTML/JS/CSS (temas, layouts, ribbons)

## Hipótesis Pendientes de Validar

1. **Motor de edición**: Probablemente basado en Scintilla o control propietario similar (requiere análisis de `uejs.dll` y `uesres.dll`)
2. **Sistema de depuración**: Integración con `dbghelp.dll` sugiere debug nativo Windows; ¿soporte para Harbour debugger?
3. **Language Server Protocol**: No hay evidencia directa de LSP nativo; posible vía plugins JS
4. **Arquitectura de plugins**: Basada en JavaScript (motor `uejs.dll` + Lua); ¿API documentada?
5. **Actualizaciones**: `IDMUpdate.exe` (EasyUpdate v2.0.0.91) maneja actualizaciones automáticas

## Herramientas Utilizadas en Este Análisis

| Herramienta | Versión | Uso |
|-------------|---------|-----|
| **REA** | 6.5.0 | Análisis estático PE, inspección managed/native |
| **Ghidra** | 12.1.4 | Descompilación, análisis binario (via REA) |
| **PowerShell** | - | Metadatos de versión (VersionInfo) |
| **Windows Explorer / dir** | - | Inventario de archivos y directorios |

## Archivos de Evidencia Generados

- `verificacion/ghidra-doctor.json` - Verificación salud REA/Ghidra
- `verificacion/ghidra-decompile.json` - Prueba descompilación
- `verificacion/mcp.json` - Registro MCP
- `verificacion/rea-6.5.0-javascript-check.json` - Verificación JS analysis

---

*Análisis realizado en modo solo lectura. No se modificaron archivos de la instalación de UEStudio.*