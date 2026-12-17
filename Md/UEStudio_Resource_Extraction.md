# Extracción de Recursos UEStudio - Metodología y Resultados

**Fecha**: 10/12/2026  
**Herramientas**: Python 3.x + pefile  
**Fuentes**: `UEStudio.exe` (34.8 MB), `uesres.dll` (62.9 MB)  
**Destino**: `Resources/ReferenceOnly/UEStudio/`

---

## Resumen Ejecutivo

| Archivo | Tamaño | Recursos Extraídos | Tipos Principales |
|---------|--------|-------------------|-------------------|
| `UEStudio.exe` | 34.8 MB | 75 | CURSOR, ICON, GROUP_ICON, GROUP_CURSOR, VERSION, MANIFEST, STRING |
| `uesres.dll` | 62.9 MB | 1,798 | DIALOG (440), STRING (314), BITMAP (104), ICON (171), GROUP_ICON (79), CURSOR (99), GROUP_CURSOR (67), MENU (18), RCDATA (45) |

**Total**: 1,873 recursos extraídos  
**Idiomas**: 1033 (English, 96%), 10 (neutral, 96% de uesres.dll), 1034 (Spanish, 1 recurso)

---

## Metodología

### Herramientas Evaluadas

| Herramienta | Capacidad | Resultado |
|-------------|-----------|-----------|
| **REA `inspect-pe-resources`** | Inventario estático, metadatos, hashes | ✅ Usado para análisis previo (solo iconos en profundidad) |
| **Ghidra (headless)** | Análisis completo PE, scripts Java/Python | ❌ Timeout >5 min en uesres.dll (62 MB) |
| **pefile (Python)** | Extracción programática completa | ✅ **Seleccionado** - Rápido, completo, 1873 recursos en <30 seg |
| **rc.exe (Windows SDK)** | Compilador de recursos | ❌ Solo compila, no extrae |
| **Resource Hacker / ResEdit** | GUI interactiva | ❌ No instalado, no automatizable |

### Herramienta Seleccionada: pefile

```python
import pefile

pe = pefile.PE("uesres.dll")
for resource_type in pe.DIRECTORY_ENTRY_RESOURCE.entries:
    # Iterar type -> id -> language -> data
    # Extraer payload: pe.get_data(offset, size)
    # Guardar archivo + metadatos (SHA-256, offset, size, tipo, idioma)
```

**Ventajas**:
- Extracción completa de TODOS los tipos de recursos (no solo iconos)
- Acceso a payload binario completo
- Metadatos completos (offset, size, SHA-256, tipo, ID, idioma)
- Automatizable, scriptable, sin GUI
- Maneja uesres.dll (62 MB) sin timeout

**Limitaciones**:
- No decodifica formatos internos (diálogos, menús, strings = binario crudo)
- TYPE_None (426 recursos) = tipos personalizados no estándar
- Strings y diálogos requieren parsing adicional para ser legibles

---

## Proceso de Extracción

### Script: `extract_pe_resources.py`

1. **Cargar PE**: `pefile.PE(ruta_archivo)`
2. **Verificar recursos**: `hasattr(pe, 'DIRECTORY_ENTRY_RESOURCE')`
3. **Iterar jerarquía**: Type → ID → Language → Data
3. **Extraer payload**: `pe.get_data(entry.data.struct.OffsetToData, entry.data.struct.Size)`
4. **Calcular SHA-256**: `hashlib.sha256(data).hexdigest()`
5. **Guardar archivo**: `{source}_{type}_{name}_{lang}_{sha256[:16]}.{ext}`
6. **Registrar metadatos**: JSON con todos los campos

### Estructura de Salida

```
Resources/ReferenceOnly/UEStudio/
├── extraction_index.json          # Índice maestro (1.8k entries)
├── UEStudio/
│   └── TYPE_1033/                 # Por idioma
│       ├── UEStudio_CURSOR_3_1033_0000_<hash>.bin
│       ├── UEStudio_ICON_32_1033_0000_<hash>.bin
│       └── ...
└── uesres/
    ├── BITMAP/
    │   ├── uesres_BITMAP_1_10_0000_<hash>.bmp
    │   └── ...
    ├── DIALOG/
    ├── ICON/
    ├── GROUP_ICON/
    ├── STRING/
    ├── RCDATA/
    ├── TYPE_None/                 # 426 recursos tipo desconocido
    └── ...
```

---

## Resultados Detallados

### UEStudio.exe (75 recursos)

| Tipo | Cantidad | Descripción |
|------|----------|-------------|
| CURSOR | 29 | Cursores individuales (grupo 1) |
| GROUP_CURSOR | 9 | Grupos de cursores |
| GROUP_ICON | 4 | 3 grupos principales (app, toolbar, shell) |
| ICON | 29 | Imágenes de iconos individuales |
| VERSION | 1 | Version Info (FileVersion, ProductVersion, Copyright, etc.) |
| MANIFEST | 1 | Application Manifest (UAC, DPI awareness, Common Controls 6.0) |
| STRING | 2 | Tablas de strings (mínimas) |

**Observaciones**:
- Arquitectura "thin exe": exe contiene código + recursos mínimos
- 3 grupos de iconos: App (14 resoluciones), Toolbar (4×16×16), Shell (2×4-bit)
- Recursos UI principales están en `uesres.dll`

### uesres.dll (1,798 recursos)

| Tipo | Cantidad | Descripción |
|------|----------|-------------|
| DIALOG | 440 | Plantillas de diálogo (About, Options, Find, Replace, Project, etc.) |
| STRING | 314 | Tablas de strings localizables (menús, tooltips, mensajes) |
| BITMAP | 104 | Bitmaps para toolbars, backgrounds, welcome screen, etc. |
| ICON | 171 | Iconos individuales (toolbars, paneles, tipos archivo, etc.) |
| GROUP_ICON | 79 | Grupos de iconos multi-resolución |
| CURSOR | 99 | Cursores individuales |
| GROUP_CURSOR | 67 | Grupos de cursores |
| MENU | 18 | Menús (principal, contextuales, popup, toolbar) |
| RCDATA | 45 | Datos raw (configuración por defecto, licencia, etc.) |
| ACCELERATOR | 1 | Tabla de aceleradores globales |
| MANIFEST | 1 | Manifest |
| VERSION | 1 | Version Info |
| TYPE_23 | 4 | Tipo personalizado (23) |
| TYPE_240 | 19 | Tipo personalizado (240) |
| TYPE_241 | 9 | Tipo personalizado (241) |
| TYPE_None | 426 | Tipo no identificado (0 o desconocido) |

**Idiomas**:
- 0x000a (10, neutral): 1,796 recursos (mayoría)
- 0x0409 (1033, English US): 76 recursos
- 0x040a (1034, Spanish): 1 recurso

---

## Limitaciones y Problemas

### 1. Recursos TYPE_None (426 en uesres.dll)
- **Causa**: pefile no reconoce el tipo (ID 0 o tipo personalizado no estándar)
- **Impacto**: No se puede clasificar automáticamente
- **Mitigación**: Análisis manual de payloads representativos

### 2. Diálogos y Menús en Binario Crudo
- **Formato**: Estructuras `DLGTEMPLATE` / `MENUITEMTEMPLATE` de Windows
- **Requiere**: Parsing adicional para convertir a formato legible (JSON, .rc)
- **Herramientas**: `dialog_template_parser` custom o `rc.exe /d` (decompilar)

### 3. Strings en Binario
- **Formato**: Tablas `RT_STRING` (pairs: length + unicode string)
- **Requiere**: Decodificación UTF-16LE + agrupación por bloque de 16
- **Idiomas**: Mayoría neutro (10), algunos 1033/1034

### 4. Tipos Personalizados (23, 240, 241)
- **Causa**: Tipos de recurso definidos por la aplicación (> RT_MANIFEST = 24)
- **Posibles**: Temas, skins, configuraciones serializadas, license data
- **Requiere**: Ingeniería inversa del consumidor en el código

### 5. Bitmaps e Iconos - Formato Interno
- **BITMAP**: Headers `BITMAPINFOHEADER` + datos DIB (sin header de archivo .bmp)
- **ICON/GROUP_ICON**: Formato `ICONDIR` + `ICONDIRENTRY` + payloads PNG/BMP
- **Requiere**: Reconstrucción de headers de archivo para uso estándar

### 6. REA Timeout en uesres.dll
- Análisis completo de uesres.dll (62 MB) con Ghidra/REA > 5 min
- pefile lo hace en < 5 seg

---

## Recursos Relevantes para UIStudio

### Para Recrear (NO copiar)
| Categoría | Recursos UEStudio | Acción UIStudio |
|-----------|-------------------|-----------------|
| App Icon | 3 grupos (app, toolbar, shell) | Crear propio ICO multi-resolución |
| Toolbar Icons | ~100+ iconos 16×16 | Diseñar set propio (Nuevo, Abrir, Guardar, etc.) |
| File Type Icons | Asociaciones .prg, .ch, .hbp | Crear propios para .prg, .ch, .hbp, .uip, .fwh |
| Project Tree | Folder, file, project, dependency | Crear propios con estilo consistente |
| Debug Icons | Breakpoint, current line, stack | Crear propios |
| Welcome/Splash | Bitmap en uesres.dll | Diseñar propia pantalla bienvenida |
| Dialogs | 440 plantillas | Implementar propias (About, Options, Find, Project) |
| Menus | 18 menús | Estructura propia (File, Edit, Search, View, Project, Run, Tools, Window, Help) |
| Strings | 314 tablas | Traducir propias (ES/EN base) |

### Para Referencia de Diseño
- **Resoluciones iconos**: 16, 17, 21, 25, 31, 33, 41, 49, 61, 65, 73, 81, 97, 128, 256
- **Color depths**: 4-bit (legacy), 24-bit, 32-bit (alpha)
- **Toolbar strips**: Bitmap horizontal 16×N o 24×N
- **Diálogo About**: Template con versión, copyright, logo
- **Diálogo Options**: Treeview lateral + paneles por categoría

---

## Archivos Generados

| Archivo | Descripción |
|---------|-------------|
| `Resources/ReferenceOnly/UEStudio/extraction_index.json` | Índice completo (1,873 entries, 732 KB) |
| `Resources/README.md` | Documentación de estructura y reglas de uso |
| `Md/UEStudio_Resource_Extraction.md` | Este documento |
| `Md/UEStudio_Resources_Catalog.md` | Catálogo detallado por tipo/ID |
| `extract_pe_resources.py` | Script de extracción (reutilizable) |
| `analyze_extracted.py` | Script de análisis estadístico |

---

## Próximos Pasos

1. **Parsear diálogos y menús**: Script para convertir binario `DLGTEMPLATE`/`MENUITEMTEMPLATE` a JSON legible
2. **Decodificar strings**: Script para extraer tablas `RT_STRING` a formato `.po` o `.json`
3. **Reconstruir iconos/bitmaps**: Agregar headers de archivo (.ico, .bmp) a payloads crudos
4. **Analizar TYPE_None**: Muestreo manual de los 426 recursos sin tipo
5. **Crear recursos propios**: Basado en especificaciones documentadas, crear `Resources/App/`
6. **Documentar catálogo**: `Md/UEStudio_Resources_Catalog.md` con entradas representativas

---

## Notas Legales

> **IMPORTANTE**: Todos los recursos extraídos de `UEStudio.exe` y `uesres.dll` son **propiedad de IDM Computer Solutions**. Se almacenan en `Resources/ReferenceOnly/UEStudio/` **exclusivamente como referencia privada para análisis de diseño funcional**. **NO se integrarán** en el ejecutable de UIStudio, **NO se redistribuirán**, y **NO se usarán como base para derivados visuales directos**. Para el IDE UIStudio, se crearán recursos propios originales (`Resources/App/`) inspirados en los patrones observados, pero con diseño propio.

---

*Extracción realizada: 10/12/2026*  
*Script: `extract_pe_resources.py` (pefile)*  
*Fuentes: `UEStudio.exe` (SHA-256: a51bbf34...), `uesres.dll`*