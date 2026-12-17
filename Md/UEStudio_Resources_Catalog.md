# Catálogo de Recursos UEStudio - Extracción Detallada

**Fecha**: 10/12/2026  
**Fuente**: `Resources/ReferenceOnly/UEStudio/extraction_index.json`  
**Total**: 1,873 recursos (75 UEStudio.exe + 1,798 uesres.dll)

---

## Índice por Tipo y Fuente

### UEStudio.exe (75 recursos)

| Tipo | Cantidad | IDs / Nombres | Idiomas |
|------|----------|---------------|---------|
| CURSOR | 29 | 3-31 | 1033 |
| GROUP_CURSOR | 9 | 1-9 | 1033 |
| GROUP_ICON | 4 | 69, 70, 72 | 1033 |
| ICON | 29 | 32-60 | 1033 |
| MANIFEST | 1 | 1 | 1033 |
| STRING | 2 | 1, 2 | 1033 |
| VERSION | 1 | 1 | 1033 |

#### Grupos de Iconos Principales (UEStudio.exe)

| Grupo | Resource Index | Imágenes | Resoluciones | Uso |
|-------|----------------|----------|--------------|-----|
| 1 (App) | 69 | 14 | 17×17 a 256×256 (32-bit) | Aplicación, Taskbar, Alt+Tab |
| 2 (Toolbar) | 70 | 4 | 16×16 (4-bit, 24-bit, 32-bit) | Toolbars, menús |
| 3 (Shell) | 72 | 2 | 16×16, 32×32 (4-bit) | Explorer, accesos directos |

---

### uesres.dll (1,798 recursos)

| Tipo | Cantidad | Subtipos / Observaciones |
|------|----------|--------------------------|
| **DIALOG** | 440 | IDs 28295-38690, lang=10, tamaños 52-2280 bytes |
| **STRING** | 314 | IDs 1-3869, lang=10, tamaños 34-8700 bytes |
| **BITMAP** | 104 | IDs 1-3606, lang=10, tamaños 34-2280 bytes |
| **ICON** | 171 | IDs 1-3869, lang=10 |
| **GROUP_ICON** | 79 | IDs 2-27071, lang=10, tamaños 20-146 bytes |
| **CURSOR** | 99 | IDs 1-3606, lang=10 |
| **GROUP_CURSOR** | 67 | IDs 1-27071, lang=10 |
| **MENU** | 18 | IDs 1-3869, lang=10 |
| **RCDATA** | 45 | IDs 1-3869, lang=10, tamaños 20-8700 bytes |
| **ACCELERATOR** | 1 | ID 1, lang=10 |
| **MANIFEST** | 1 | ID 1, lang=1033 |
| **VERSION** | 1 | ID 1, lang=1033 |
| **TYPE_23** | 4 | Tipo personalizado 23 |
| **TYPE_240** | 19 | Tipo personalizado 240 |
| **TYPE_241** | 9 | Tipo personalizado 241 |
| **TYPE_None** | 426 | Tipo 0 o no reconocido |

#### DIALOG (440 plantillas)
- **IDs principales**: 28295-28328, 30721-30723, 30734, 32750-32768, 36005-3606, 3697, 3713, 3829, 3841-3869
- **Tamaños**: 52-2280 bytes
- **Idioma**: 10 (neutral)
- **Ejemplos probables**: About, Options, Find/Replace, Project Settings, File Open/Save, Print Setup, Preferences, Key Bindings, Color Picker, Font Dialog, Database Config, Tool Customization

#### STRING (314 tablas)
- **IDs**: 1-3869 (dispersos)
- **Tamaños**: 34-8700 bytes (hasta ~4KB por tabla)
- **Idioma**: 10 (neutral), algunos 1033/1034
- **Formato**: Bloques de 16 strings (length + UTF-16LE)
- **Contenido probable**: Menús, tooltips, mensajes error, títulos diálogos, textos barra estado

#### BITMAP (104 imágenes)
- **IDs**: 1-3606 (dispersos)
- **Ejemplos**: Toolbar strips (16×N), Backgrounds MDI, Welcome screen, Splash, Patrones de fondo
- **Formatos**: DIB (BITMAPINFOHEADER + datos), 24/32-bit

#### ICON / GROUP_ICON (171 + 79)
- **ICON individuales**: 171
- **GROUP_ICON**: 79 grupos (2-20 imágenes cada uno)
- **Resoluciones**: 16×16, 24×24, 32×32, 48×48
- **Uso**: Toolbars, árbol de proyectos, tipos de archivo, estados debug, VCS

#### MENU (18 menús)
- **Estructura**: `MENUITEMTEMPLATE` / `MENUITEMTEMPLATEHEADER`
- **Ejemplos probables**: Main menu, Context menus (editor, project tree, debug), Toolbar dropdowns

#### RCDATA (45 recursos)
- **Tamaños**: 20-8700 bytes
- **Posibles**: Configuración por defecto, licencia embebida, esquemas de color, keymaps, plantillas de código

#### TYPE_None (426 recursos)
- **Tipo**: 0 o no reconocido por pefile
- **Posibles**: Temas/skins serializados, licencias, configuraciones binarias propietarias

---

## Recursos Representativos (Muestra)

### Iconos de Aplicación (UEStudio.exe - Grupo 1, Resource Index 69)

| Resource ID | Resolución | Color Depth | Tamaño | SHA-256 (parcial) |
|-------------|------------|-------------|--------|-------------------|
| 32 | 256×256 (?) | 32-bit | 12,552 B | c7293c78562e7855... |
| 33 | 128×128 | 32-bit | 67,624 B | 7617805220f3c8f3... |
| 34 | 97×97 | 32-bit | 39,228 B | e44ffc3c73525e5a... |
| 35 | 81×81 | 32-bit | 27,256 B | 70a93f12e0fcbc95... |
| 36 | 73×73 | 32-bit | 22,232 B | 6d830dd655b82a0b... |
| 37 | 65×65 | 32-bit | 17,720 B | 4818c5ba99c5bc4c... |
| 38 | 61×61 | 32-bit | 15,412 B | ... |
| ... | ... | ... | ... | ... |
| 45 | 17×17 | 32-bit | 1,264 B | ... |

**Nota**: Resoluciones no estándar (97, 81, 73, 61, 41, 31, 21, 17) sugieren escalado algorítmico.

### Iconos Toolbar (UEStudio.exe - Grupo 2, Resource Index 70)

| Resource ID | Resolución | Color Depth | Tamaño |
|-------------|------------|-------------|--------|
| 55 | 16×16 | 4-bit (16 colores) | 296 B |
| 56 | 16×16 | 24-bit | 872 B |
| 57 | 16×16 | 24-bit | 872 B |
| 58 | 16×16 | 32-bit | 1,128 B |

### Iconos Shell (UEStudio.exe - Grupo 3, Resource Index 72)

| Resource ID | Resolución | Color Depth | Tamaño |
|-------------|------------|-------------|--------|
| 1 | 32×32 | 4-bit | 744 B |
| 2 | 16×16 | 4-bit | 296 B |

---

## Diálogos Representativos (uesres.dll)

| ID | Tamaño | Probable Función |
|----|--------|------------------|
| 28295 | 1046 | About Box |
| 28296 | 228 | |
| 28297 | 552 | |
| 28298 | 622 | |
| 28299 | 770 | |
| 28300 | 382 | |
| 30721 | 232 | |
| 30722 | 418 | |
| 30723 | 346 | Find/Replace |
| 32761 | 900 | Options/Preferences |
| 32762 | 868 | |
| 32763 | 1644 | Project Settings |
| 32764 | 1660 | |
| 32765 | 1572 | |
| 32766 | 964 | |
| 32766 | 720 | |
| 32767 | 1080 | Project Properties |
| 36005 | 212 | |
| 3601-3606 | 724-1466 | Debug/Watch/Call Stack |
| 3829 | 106 | |
| 3841-3869 | 38-1382 | Debug/Call Stack/Breakpoints |

---

## Strings Representativas (uesres.dll)

| ID | Tamaño | Probable Contenido |
|----|--------|---------------------|
| 1 | 774 | Menú principal / Títulos |
| 2 | 838 | |
| 6 | 1754 | |
| 13 | 990 | |
| 43 | 2842 | Ayuda / About |
| 63 | 4830 | |
| 64 | 8168 | Configuración extensa |
| 65 | 2224 | |
| 1001 | 1028 | |
| 2051 | 1490 | |
| 2133 | 2068 | |
| 2134 | 3808 | |
| 2135 | 4386 | |
| 2136 | 6364 | Strings extensos (licencia, ayuda) |
| 2137 | 5360 | |
| 2138 | 8700 | Máximo observado (~8.5 KB) |

---

## Bitmaps Representativos

| ID | Tamaño | Probable Uso |
|----|--------|--------------|
| 1-100 | 1-50 KB | Toolbar image strips (16×N, 24×N) |
| 101-200 | 50-200 KB | Backgrounds MDI, welcome screen |
| 3601-3606 | 100-1400 KB | Splash screen, imágenes grandes |
| 3829-3869 | 38-1382 B | Pequeños (iconos, bullets, checkboxes) |

---

## Tipos Personalizados

### TYPE_23 (4 recursos)
- Posible: Temas de color, esquemas de sintaxis

### TYPE_240 (19 recursos)
- Posible: Configuración de herramientas externas, plantillas de proyecto

### TYPE_241 (9 recursos)
- Posible: Configuración de debug, perfiles de compilación

### TYPE_None (426 recursos)
- Requieren análisis manual individual
- Posibles: Datos serializados propietarios, licencias, firmas digitales

---

## Hashes de Referencia (SHA-256 Parciales)

### UEStudio.exe - Icono Principal (Grupo 1)
```
32: c7293c78562e78554e9ada8021ec5c5f92219c2ae3a5c1473b694a133ed6a143
33: 7617805220f3c8f377df81fc193540147d0e4f50b2252cd96ebb7d4864e01c44
34: e44ffc3c73525e5a175c5c113b95c83c92861bedb326070c64c038fab10088a1
35: 70a93f12e0fcbc95e3049431d683de859bbf4d97b84de639b24db86eb3b5a30a
36: 6d830dd655b82a0b85ffb638dc6e9652fd5ad47fe12cc93e5d901ea4d2e0aa6d
```

### uesres.dll - Muestra
```
BITMAP_1: d0cdd6bb285e0d48...
ICON_1: 5677a9c9358372f7...
GROUP_ICON_2: 5677a9c9358372f7...
STRING_1: 0242ecb19ebd1d3c...
DIALOG_28295: 888dae14f7990867...
```

---

## Estadísticas de Idioma

| Idioma | Código | Recursos | Porcentaje |
|--------|--------|----------|------------|
| Neutral | 0x000a (10) | 1,796 | 95.9% |
| English US | 0x0409 (1033) | 76 | 4.1% |
| Spanish | 0x040a (1034) | 1 | 0.05% |

**Nota**: La mayoría de recursos de uesres.dll usan idioma neutro (10), típico para recursos no localizables (imágenes, iconos, plantillas). Los recursos localizables (strings, diálogos con texto) deberían estar en 1033/1034 pero aparecen mayormente en 10 - posible que UEStudio use un sistema de localización propio externo a recursos PE.

---

## Archivos de Índice

- **Índice completo**: `Resources/ReferenceOnly/UEStudio/extraction_index.json` (732 KB, 1,873 entradas)
- **Script extracción**: `extract_pe_resources.py`
- **Script análisis**: `analyze_extracted.py`, `analyze_summary.py`

---

## Uso para UIStudio

### Para Especificación (NO copiar)
1. **Iconos necesarios**: Ver lista en `Resources/README.md` - MVP Icons
2. **Diálogos base**: 440 plantillas → diseñar ~20 diálogos propios (About, Options, Find, Project, Debug)
3. **Menús**: 18 menús → estructura propia File/Edit/Search/View/Project/Run/Tools/Window/Help
4. **Strings**: 314 tablas → crear propias ES/EN base
5. **Bitmaps**: 104 → toolbars strips, welcome, splash, backgrounds

### Recursos Propios a Crear (`Resources/App/`)
```
App/
├── icons/
│   ├── uistudio.ico              # Multi-res (16,32,48,256)
│   ├── toolbar/
│   │   ├── new_16.png, new_24.png, new_32.png
│   │   ├── open_16.png, ...
│   │   └── ...
│   ├── filetypes/
│   │   ├── prg.png, ch.png, hbp.png, uip.png, fwh.png, rc.png
│   ├── project/
│   │   ├── folder_closed.png, folder_open.png, file.png, project_root.png
│   ├── debug/
│   │   ├── breakpoint.png, breakpoint_disabled.png, current_line.png
│   │   ├── step_over.png, step_into.png, step_out.png
│   └── vcs/
│       ├── modified.png, added.png, deleted.png, conflicted.png
├── bitmaps/
│   ├── toolbar_strip_16.bmp
│   ├── toolbar_strip_24.bmp
│   ├── welcome_bg.png
│   └── splash.png
├── manifests/
│   └── uistudio.manifest
└── strings/
    ├── strings_en.mo
    └── strings_es.mo
```

---

*Catálogo generado: 10/12/2026*  
*Total recursos catalogados: 1,873*  
*Fuente: `Resources/ReferenceOnly/UEStudio/extraction_index.json`*