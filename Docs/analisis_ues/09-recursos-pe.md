# Recursos PE e Iconos - UEStudio.exe

## Resumen

Análisis estático de recursos PE realizado con **REA (inspect-pe-resources)** sobre `UEStudio.exe`. El ejecutable sigue arquitectura **"thin exe, fat resource DLL"**: el exe principal (34.8 MB) contiene código y recursos mínimos; la mayoría de recursos UI están en `uesres.dll` (46.5 MB).

## Estadísticas Generales (REA)

| Métrica | Valor |
|---------|-------|
| Entradas de recurso examinadas | 157 |
| Recursos únicos | 75 |
| Cobertura | Complete |
| Grupos de iconos | 3 |

## Tipos de Recursos Encontrados

| Type ID | Nombre Estándar | Cantidad | Descripción |
|---------|-----------------|----------|-------------|
| 1 | RT_CURSOR | 29 | Cursores |
| 2 | RT_BITMAP | 2 | Bitmaps |
| 3 | RT_ICON | 43 | Iconos individuales |
| 4 | RT_MENU | 1 | Menús |
| 5 | RT_DIALOG | 1 | Diálogos |
| 6 | RT_STRING | 2 | Tablas de strings |
| 7 | RT_FONTDIR | 1 | Directorio fuentes |
| 8 | RT_FONT | 1 | Fuentes |
| 9 | RT_ACCELERATOR | 1 | Aceleradores |
| 10 | RT_RCDATA | 1 | Datos raw |
| 11 | RT_MESSAGETABLE | 1 | Tabla mensajes |
| 12 | RT_GROUP_CURSOR | 6 | Grupos cursores |
| 14 | RT_GROUP_ICON | 3 | **Grupos iconos (principales)** |
| 16 | RT_VERSION | 1 | Version Info |
| 24 | RT_MANIFEST | 1 | Manifest (UAC, DPI, etc.) |

---

## Grupos de Iconos (RT_GROUP_ICON)

### Grupo 1 - Ícono Principal de la Aplicación (Resource Index 69)
**14 imágenes** - Icono multi-resolución para aplicación, taskbar, Alt+Tab, etc.

| Resolución | Color Depth | Tamaño | Resource ID Candidato |
|------------|-------------|--------|----------------------|
| 256×256 (?) | 32-bit | 12,552 B | 32 |
| 128×128 | 32-bit | 67,624 B | 33 |
| 97×97 | 32-bit | 39,228 B | 34 |
| 81×81 | 32-bit | 27,256 B | 35 |
| 73×73 | 32-bit | 22,232 B | 36 |
| 65×65 | 32-bit | 17,720 B | 37 |
| 61×61 | 32-bit | 15,412 B | 38 |
| 49×49 | 32-bit | 10,036 B | 39 |
| 41×41 | 32-bit | 7,092 B | 40 |
| 33×33 | 32-bit | 4,660 B | 41 |
| 31×31 | 32-bit | 4,008 B | 42 |
| 25×25 | 32-bit | 2,640 B | 43 |
| 21×21 | 32-bit | 1,888 B | 44 |
| 17×17 | 32-bit | 1,264 B | 45 |

**Observaciones**:
- Resoluciones no estándar (97, 81, 73, 61, 41, 31, 21, 17) sugieren **escalado algorítmico** desde máster 256×256 o 128×128
- Todas 32-bit (alpha channel) - compatible con Aero/DWM
- Falta 16×16, 32×32, 48×48 estándar en este grupo (están en Grupo 3)

### Grupo 2 - Iconos Pequeños / Toolbar (Resource Index 70)
**4 imágenes** - Iconos 16×16 para toolbars, menús, treeviews

| Resolución | Color Depth | Tamaño | Resource ID |
|------------|-------------|--------|-------------|
| 16×16 | 4-bit (16 colores) | 296 B | 55 |
| 16×16 | 24-bit | 872 B | 56 |
| 16×16 | 24-bit | 872 B | 57 |
| 16×16 | 32-bit | 1,128 B | 58 |

**Observaciones**:
- Incluye versión 4-bit para compatibilidad legacy (Windows 95/NT4)
- Dos versiones 24-bit idénticas en tamaño (posible: normal + disabled/hot)
- Versión 32-bit para toolbars modernos con alpha

### Grupo 3 - Iconos Sistema / Shell (Resource Index 72)
**2 imágenes** - Iconos para Explorer, accesos directos, asociaciones de archivo

| Resolución | Color Depth | Tamaño | Resource ID |
|------------|-------------|--------|-------------|
| 32×32 | 4-bit (16 colores) | 744 B | 1 |
| 16×16 | 4-bit (16 colores) | 296 B | 2 |

**Observaciones**:
- Solo 4-bit - para compatibilidad shell antigua
- Resource IDs 1 y 2 = iconos por defecto del ejecutable
- Shell usa estos para `.exe` en Explorer, accesos directos

---

## Iconos en `uesres.dll` (Resource DLL Principal)

**Hipótesis**: La mayoría de iconos de la aplicación (toolbars, paneles, árbol de proyectos, tipos de archivo, etc.) están en `uesres.dll` (46.5 MB), no en el exe principal.

**Evidencia**:
- `uesres.dll` = 46.5 MB vs `UEStudio.exe` = 34.8 MB
- Exe principal solo tiene 3 grupos de iconos (app, toolbar, shell)
- DLL recursos típicamente contiene: 100+ iconos, bitmaps para toolbars, imágenes para welcome screen, temas, etc.

**Análisis pendiente**: `inspect-pe-resources` en `uesres.dll` (timeout en intento previo).

---

## Otros Recursos Relevantes

### RT_VERSION (Resource Index 73)
- **Resource ID**: 1
- **Tamaño**: 736 bytes (raw) + padding
- **Contiene**: VersionInfo detallada (FileVersion, ProductVersion, CompanyName, LegalCopyright, etc.)
- **Idioma**: 1033 (English US)

### RT_MANIFEST (Resource Index 74)
- **Resource ID**: 1
- **Tamaño**: 2,244 bytes
- **Contiene**: Manifest de aplicación (UAC, DPI awareness, Common Controls 6.0, etc.)
- **Típico contenido**:
  ```xml
  <assembly xmlns="urn:schemas-microsoft-com:asm.v1" manifestVersion="1.0">
    <trustInfo xmlns="urn:schemas-microsoft-com:asm.v3">
      <security>
        <requestedPrivileges>
          <requestedExecutionLevel level="asInvoker" uiAccess="false" />
        </requestedPrivileges>
      </security>
    </trustInfo>
    <dependency>
      <dependentAssembly>
        <assemblyIdentity type="win32" name="Microsoft.Windows.Common-Controls" version="6.0.0.0" processorArchitecture="amd64" publicKeyToken="6595b64144ccf1df" language="*" />
      </dependentAssembly>
    </dependency>
    <application xmlns="urn:schemas-microsoft-com:asm.v3">
      <windowsSettings>
        <dpiAware xmlns="http://schemas.microsoft.com/SMI/2005/WindowsSettings">True/PM/PerMonitor</dpiAware>
      </windowsSettings>
    </application>
  </assembly>
  ```

### RT_STRING (2 tablas)
- Tablas de strings localizables (menús, tooltips, mensajes de error)
- Idioma 1033 (English)
- Probablemente mínimas en exe; mayorías en `uesres.dll` + traducciones `.mo`

### RT_DIALOG (1 diálogo)
- Plantilla de diálogo (posiblemente: About Box, Splash, o diálogo crítico temprano)

### RT_MENU (1 menú)
- Menú principal de la aplicación (definición de estructura, IDs de comandos)

### RT_ACCELERATOR (1 tabla)
- Atajos de teclado globales (Ctrl+S, Ctrl+O, F5, etc.)

### RT_RCDATA (1 recurso)
- Datos binarios arbitrarios (posiblemente: configuración por defecto, licencia embebida, etc.)

---

## Limitaciones del Análisis (Reportadas por REA)

1. **"Static PE32/PE32+ type/name/language resource inventory; payloads other than RT_GROUP_ICON remain opaque."**
   - Solo iconos se analizan en profundidad (imágenes, dimensiones, color depth)
   - Menús, diálogos, strings, RCDATA = solo metadatos (offset, tamaño, hash)

2. **"Icon candidates are resource-table relationships. Language fallback, image decoding and actual shell/window loading are not observed."**
   - No se verifica cómo Windows carga realmente los iconos (fallback de idioma, escalado DPI, etc.)
   - No se decodifican las imágenes (solo headers BITMAPINFOHEADER/ICONDIRENTRY)

3. **"Exact shared byte ranges are retained; non-identical overlapping resource structures or payloads are rejected."**
   - Deduplicación de recursos idénticos compartidos
   - Estructuras superpuestas no idénticas = error/rechazo

---

## Hashes de Recursos Principales (SHA-256)

### Grupo Icono 1 (Principal)
| Resource ID | SHA-256 (parcial) |
|-------------|-------------------|
| 32 (256×256?) | `c7293c78562e78554e9ada8021ec5c5f92219c2ae3a5c1473b694a133ed6a143` |
| 33 (128×128) | `7617805220f3c8f377df81fc193540147d0e4f50b2252cd96ebb7d4864e01c44` |
| 34 (97×97) | `e44ffc3c73525e5a175c5c113b95c83c92861bedb326070c64c038fab10088a1` |
| 35 (81×81) | `70a93f12e0fcbc95e3049431d683de859bbf4d97b84de639b24db86eb3b5a30a` |
| 36 (73×73) | `6d830dd655b82a0b85ffb638dc6e9652fd5ad47fe12cc93e5d901ea4d2e0aa6d` |

### Grupo Icono 2 (Toolbar)
| Resource ID | SHA-256 |
|-------------|---------|
| 55 (16×16 4-bit) | `1745107b2940959e816c4353022652d8ed0209bcce984434ee80d9a7d14b18d0` |
| 56 (16×16 24-bit) | `a3274aa15b6610a1fd0c95c52c5d0b42235a3837aab6351ba1e19fe87f079010` |

### Grupo Icono 3 (Shell)
| Resource ID | SHA-256 |
|-------------|---------|
| 1 (32×32 4-bit) | `3037831ce1b8cdd7e0ad4e440d9773b995dbe6b3a5c100b138d10ccc97698ffe` |
| 2 (16×16 4-bit) | `0261f1c39735d6f065313536398e18ef86501f5dac7000f22f8b84516c6ab9d1` |

---

## Comparación con `uesres.dll` (Pendiente)

| Aspecto | UEStudio.exe | uesres.dll (esperado) |
|---------|--------------|----------------------|
| Tamaño | 34.8 MB | 46.5 MB |
| Grupos icono | 3 | 20+ (toolbars, paneles, tipos archivo, welcome, etc.) |
| Bitmaps | 2 | 100+ (toolbar strips, backgrounds, splash) |
| Strings | Mínimas | Completas (todos los idiomas) |
| Diálogos | 1 | 50+ (About, Options, Find, Replace, Project, etc.) |
| Menús | 1 | Completos (contextuales, popup, toolbar) |

---

## Relevancia para UIStudio

### Iconos Necesarios (MVP)
1. **App Icon** - Multi-resolución (16, 32, 48, 256) 32-bit + 4-bit fallback
2. **Toolbar Icons** - 16×16, 24×24, 32×32 (normal, hot, disabled, pressed)
3. **File Type Icons** - `.prg`, `.ch`, `.hbp`, `.fwh`, `.rc`, `.prj`
4. **Project Tree Icons** - Carpeta, archivo, dependencia, biblioteca, target
5. **Debug Icons** - Breakpoint, current line, call stack, watch, locals
6. **VCS Icons** - Modified, added, deleted, conflicted, ignored

### Formato Recomendado
- **ICO multi-imagen** para app icon (estándar Windows)
- **PNG 32-bit** para toolbar/tree icons (mejor alpha, escalable)
- **SVG** como fuente → render a PNG en build (resolución independiente)

### Recursos a Incluir en Ejecutable Principal
- RT_VERSION (obligatorio)
- RT_MANIFEST (DPI awareness, Common Controls 6.0, UAC)
- RT_ICON / RT_GROUP_ICON (app icon + shell icons)
- RT_STRING (mínimo: mensajes críticos temprano)

### Recursos en DLL Separada (Opcional - estilo UEStudio)
- Toolbar image strips
- Welcome screen graphics
- Temas/skins
- Traducciones completas
- Diálogos complejos

---

*Análisis REA `inspect-pe-resources` realizado el 10/12/2026*
*Archivo: `C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe`*
*SHA-256: `a51bbf34e0d61e2df6ccb10a472c08503c386b35e632d8809f0c5ac678334bd8`*