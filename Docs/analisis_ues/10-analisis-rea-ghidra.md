# Análisis con REA/Ghidra - UEStudio.exe

## Resumen de Herramientas

| Herramienta | Versión | Ruta | Estado |
|-------------|---------|------|--------|
| **REA** | 6.5.0 | `C:\PRG\DECOMPILER\REA\Windows-x64\` | ✅ Operativo |
| **Ghidra** | 12.1.4 | `C:\PRG\DECOMPILER\Ghidra\Windows-x64\ghidra_12.1.4_PUBLIC` | ✅ Operativo |
| **Java** | Temurin JDK 21.0.12 | `C:\PRG\JAVA\jdk-21` | ✅ Compatible |
| **Node.js** | 24.17.0 | Sistema | ✅ Compatible |

## Verificación de Salud (REA Doctor)

```json
{
  "healthy": true,
  "scope_checks": [
    {"name": "node", "ok": true, "detail": "24.17.0"},
    {"name": "ghidra", "ok": true, "detail": "C:\\PRG\\DECOMPILER\\Ghidra\\Windows-x64\\ghidra_12.1.4_PUBLIC"},
    {"name": "ghidra-platform", "ok": true, "detail": "win32"},
    {"name": "ghidra-architecture", "ok": true, "detail": "x64"},
    {"name": "ghidra-installation", "ok": true, "detail": "application.properties encontrado"},
    {"name": "ghidra-version", "ok": true, "detail": "12.1.4"},
    {"name": "ghidra-headless", "ok": true, "detail": "analyzeHeadless.bat encontrado"},
    {"name": "ghidra-native_decompiler", "ok": true, "detail": "decompile.exe reports pe x86_64"},
    {"name": "ghidra-java", "ok": true, "detail": "21.0.12; 64-bit; JDK; accepted"},
    {"name": "ghidra-native_authority", "ok": true, "detail": "Verified Windows native Job Object, private DACL"}
  ]
}
```

**Conclusión**: REA + Ghidra completamente operativos para análisis PE x64 en Windows.

---

## Análisis Realizados

### 1. `inspect-managed-artifact` - UEStudio.exe
**Comando**: `rea inspect-managed-artifact "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --format json`

**Resultado**:
```json
{
  "format": "pe",
  "architecture": "x86_64",
  "machine": 34404 (0x8664),
  "optional_header": "pe32-plus",
  "section_count": 9,
  "characteristics": 34,
  "cli": null,
  "classification": {
    "status": "not-managed",
    "container": "pe",
    "runtime_family": "unknown",
    "implementation": "not-managed",
    "evidence": ["cli-directory-absent: The PE has no CLI data directory; managed metadata and CIL are unavailable."]
  }
}
```

**Conclusión**: **UEStudio.exe es aplicación nativa x64 (NO .NET/managed)**. No hay metadatos CLI/CIL.

### 2. `inspect-managed-artifact` - uesres.dll
**Comando**: `rea inspect-managed-artifact "C:\Program Files\IDM Computer Solutions\UEStudio\uesres.dll" --format json`

**Resultado**: Igual que UEStudio.exe - **DLL nativa x64, no managed**.

### 3. `inspect-pe-resources` - UEStudio.exe
**Comando**: `rea inspect-pe-resources "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --format json`

**Resultado**: Documentado en detalle en `09-recursos-pe.md`
- 157 entradas examinadas, 75 recursos únicos
- 3 grupos de iconos (App principal, Toolbar, Shell)
- Tipos: CURSOR, BITMAP, ICON, MENU, DIALOG, STRING, VERSION, MANIFEST, etc.

### 4. `inspect-native-load-image` - UEStudio.exe
**Comando**: `rea inspect-native-load-image "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --format json`

**Resultado**: **TIMEOUT** (120s) - Análisis completo de carga PE muy pesado para exe de 34.8 MB.

**Alternativa**: Usar `inspect-pe-resources` (más rápido) o analizar DLLs individuales.

---

## Capacidades REA/Ghidra Disponibles (Providers)

### Provider: `ghidra` (Análisis Nativo x86/x64 PE)
**Operaciones disponibles**:
| Operación | Descripción |
|-----------|-------------|
| `inspect` | Visión general del binario (TIMEOUT en exe grande) |
| `decompile` | Descompilar función por dirección |
| `analyze_function` | Análisis completo de función (dossier) |
| `list_procedures` | Listar todas las funciones |
| `list_names` | Inventario de símbolos |
| `list_strings` | Strings definidos por Ghidra |
| `list_segments` | Bloques de memoria/permisos |
| `procedure_info` | Metadatos de función |
| `procedure_pseudo_code` | Pseudocódigo decompilado |
| `procedure_assembly` | Assembly listing |
| `procedure_references` | Referencias (callers/callees) |
| `procedure_callees` / `procedure_callers` | Grafo de llamadas |
| `read_bytes` / `read_function_instructions` | Lectura memoria |
| `search_bytes` / `search_strings` / `search_procedures` | Búsqueda |
| `xrefs` | Referencias cruzadas a dirección |
| `address_to_file_offset` | VA → File offset |
| `inspect_native_load_image` | Verificación carga PE (lento) |
| `inspect_native_instruction` | Instrucción individual |
| `inspect_native_data_type` | Tipos de datos recuperados |
| `resolve_native_call_targets` | Resolver llamadas indirectas |
| `annotate_native_function` | Anotar (NO disponible en Windows Ghidra P0) |
| `set_address_name` / `set_addresses_names` | Renombrar (NO disponible) |

**Limitaciones Windows Ghidra P0**:
- Solo PE nativo x86/x64 y raw 6502
- NO managed (.NET), NO hostile/mutable targets
- Bridge IPv4 loopback autenticado (no AF_UNIX)
- Requiere Windows 10+, NTFS local, native addon x64
- NO mutación de base de datos (annotate, set_name no disponibles)

### Provider: `rea-dotnet-static` (Análisis Managed)
**Operaciones**:
- `inspect_managed_artifact` - Identidad PE/CLI (usado ✅)
- `inspect_managed_members` - Metadatos, firmas, CIL anchors
- `inspect_managed_native_boundaries` - P/Invoke boundaries

**Limitación**: Solo para assemblies .NET (no aplica a UEStudio nativo)

### Provider: `rea-artifact-graph` (Inspección Artefactos)
**Operaciones**:
- `extract_artifact` / `inspect_artifact` - Inventario contenedores
- `decode_interface_builder` - Storyboards/nibs (macOS)
- `inspect_keyed_archive` - Foundation archives (macOS)
- `trace_dylib_resolution` - dyld resolution (macOS)

### Provider: `sqlite` (Inspección SQLite)
**Operaciones**:
- `inspect_sqlite_database` - Schema y rows

---

## Estrategia de Análisis para UEStudio (Recomendada)

### Problema: UEStudio.exe muy grande (34.8 MB) → `inspect` y `inspect-native-load-image` hacen timeout

### Solución: Análisis Dirigido por Funciones Clave

#### Paso 1: Listar Procedimientos (Más Rápido)
```bash
rea list_procedures "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --provider ghidra --format json
```
Obtiene inventario de todas las funciones → identificar nombres relevantes.

#### Paso 2: Buscar Patrones de Nombres
```bash
rea search_procedures "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" "Project" --provider ghidra --format json
rea search_procedures "..." "Build" --provider ghidra --format json
rea search_procedures "..." "Debug" --provider ghidra --format json
rea search_procedures "..." "Harbour" --provider ghidra --format json
rea search_procedures "..." "FiveWin" --provider ghidra --format json
rea search_procedures "..." "Editor" --provider ghidra --format json
```

#### Paso 3: Analizar Funciones Específicas
```bash
rea analyze_function "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" "0xADDRESS" --provider ghidra --format json
rea decompile "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" "0xADDRESS" --provider ghidra --format json
```

#### Paso 4: Analizar DLLs Funcionales (Más Pequeñas)
Priorizar DLLs < 10 MB para `inspect` completo:
- `UEFeaturesDLL.dll` (0.7 MB) - Features core
- `uesctmn.dll` / `ues64ctmn.dll` (1.2/1.3 MB) - Shell extensions
- `uejs.dll` (1.0 MB) - JavaScript engine
- `lua5.1.dll` (0.4 MB) - Lua engine
- `PLUSNative.dll` (4.0 MB) - Licensing

### DLLs Candidatas para Análisis Completo

| DLL | Tamaño | Interés | Prioridad |
|-----|--------|---------|-----------|
| `UEFeaturesDLL.dll` | 0.7 MB | Core features, posiblemente editor | 🔴 Alta |
| `uejs.dll` | 1.0 MB | Motor JS, scripting API | 🔴 Alta |
| `lua5.1.dll` | 0.4 MB | Motor Lua, scripting legacy | 🟡 Media |
| `PLUSNative.dll` | 4.0 MB | Licensing, protección | 🟡 Media |
| `ProtectionPlusDLL.dll` | 10.2 MB | Copy protection | 🟢 Baja |
| `uesres.dll` | 46.5 MB | Solo recursos (ya analizado PE) | ⚪ Solo recursos |
| `icudt68.dll` | 27.3 MB | ICU Data (standard) | ⚪ No analizar |

---

## Evidencia de Verificación Previa (REA)

### `verificacion/ghidra-doctor.json`
- Salud completa de instalación Ghidra 12.1.4
- Native decompiler verificado: `decompile.exe reports pe x86_64`
- Java 21.0.12 JDK 64-bit correcto

### `verificacion/ghidra-decompile.json`
- Prueba descompilación PE sintético `rea-ghidra-windows.exe` en `0x140001010`
- Resultado: `return 0x2a;` (42) - **Descompilación funcional confirmada**

### `verificacion/mcp.json`
- MCP server registrado: `rea 6.5.0`, 207 herramientas anunciadas

### `verificacion/rea-6.5.0-javascript-check.json`
- Análisis JS application de ejemplo: 9 nodos correctos

---

## Próximos Análisis Recomendados (Para Sesiones Futuras)

### Inmediato (Próxima sesión)
1. `list_procedures` en `UEStudio.exe` → obtener mapa de funciones
2. `search_procedures` por palabras clave: Project, Build, Compile, Debug, Harbour, FiveWin, Editor, Tab, Window
3. `analyze_function` / `decompile` en 5-10 funciones clave identificadas

### Corto Plazo
4. `inspect` completo en `UEFeaturesDLL.dll` (0.7 MB) - probable núcleo funcional
5. `inspect` completo en `uejs.dll` (1.0 MB) - motor scripting
6. `list_strings` en `UEStudio.exe` - buscar strings reveladores (rutas, mensajes, comandos)

### Mediano Plazo
7. Análisis `PLUSNative.dll` - entender licensing/protection
8. Comparar `uesctmn.dll` vs `ues64ctmn.dll` - shell extensions 32/64
9. `search_bytes` por patrones: "hbmk2", "harbour", "fivewin", "fwh", ".prg", ".ch"

---

## Limitaciones Actuales

| Limitación | Impacto | Mitigación |
|------------|---------|------------|
| `inspect` timeout en exe > 30 MB | No visión general automática | Usar `list_procedures` + `search_procedures` |
| `inspect-native-load-image` timeout | No verificación carga completa | Analizar DLLs pequeñas individualmente |
| No mutación DB Ghidra Windows | No renombrar/annotar permanente | Documentar hallazgos externamente |
| Solo PE nativo x86/x64 | No analiza .NET, Java, etc. | No aplica (UEStudio es nativo) |
| Bridge IPv4 loopback | Ligeramente más lento que Unix socket | Aceptable para análisis local |

---

## Conclusión

**REA + Ghidra 12.1.4 están completamente operativos** para análisis estático de UEStudio. La estrategia recomendada es **análisis dirigido por funciones** (listar → buscar → analizar específicas) en lugar de análisis completo del exe principal, debido a su tamaño. Las DLLs funcionales menores son candidatas ideales para análisis completo.

**Hallazgo clave confirmado**: UEStudio es **aplicación nativa x64 pura** (no .NET), construida con herramienta de compilación que genera PE32+ estándar, con arquitectura modular (exe delgado + DLL recursos gorda + DLLs funcionales especializadas).

---

*Análisis REA/Ghidra realizado el 10/12/2026*
*Comandos ejecutados en modo solo lectura*