# Resources - UIStudio IDE

## Estructura de Carpetas

```
Resources/
├── App/                          # Recursos propios del IDE (para integración en ejecutable)
│   ├── icons/                    # Iconos de la aplicación (multi-resolución)
│   ├── bitmaps/                  # Bitmaps para toolbars, splash, welcome
│   ├── manifests/                # Manifests de aplicación (DPI awareness, UAC)
│   └── strings/                  # Tablas de strings localizables
├── ReferenceOnly/                # Recursos extraídos SOLO como referencia (NO para redistribución)
│   └── UEStudio/                 # Recursos extraídos de UEStudio (solo lectura)
│       ├── UEStudio/             # Recursos de UEStudio.exe (75 recursos)
│       │   ├── CURSOR/           # 29 cursores
│       │   ├── GROUP_CURSOR/     # 9 grupos de cursores
│       │   ├── GROUP_ICON/       # 4 grupos de iconos (app, toolbar, shell)
│       │   ├── ICON/             # 29 iconos individuales
│       │   ├── MANIFEST/         # 1 manifest
│       │   ├── STRING/           # 2 tablas de strings
│       │   └── VERSION/          # 1 version info
│       └── uesres/               # Recursos de uesres.dll (1798 recursos)
│           ├── BITMAP/           # 104 bitmaps (toolbars, backgrounds, etc.)
│           ├── CURSOR/           # 99 cursores
│           ├── DIALOG/           # 440 plantillas de diálogo
│           ├── GROUP_CURSOR/     # 67 grupos de cursores
│           ├── GROUP_ICON/       # 79 grupos de iconos
│           ├── ICON/             # 171 iconos individuales
│           ├── MENU/             # 18 menús
│           ├── STRING/           # 314 tablas de strings
│           ├── ACCELERATOR/      # 1 tabla de aceleradores
│           ├── RCDATA/           # 45 datos raw
│           ├── TYPE_23/          # 4 recursos tipo personalizado
│           ├── TYPE_240/         # 19 recursos tipo personalizado
│           ├── TYPE_241/         # 9 recursos tipo personalizado
│           ├── TYPE_None/        # 426 recursos sin tipo identificado
│           ├── MANIFEST/         # 1 manifest
│           └── VERSION/          # 1 version info
├── ThirdParty/                   # Recursos de terceros con licencia verificada
│   └── (vacío por ahora)
└── extraction_index.json         # Índice completo de extracción (en ReferenceOnly/UEStudio/)
```

## Reglas de Uso

### ⚠️ ReferenceOnly (UEStudio)
- **Solo lectura, referencia privada**
- NO se pueden integrar en el ejecutable del IDE
- NO se pueden redistribuir
- Útiles para: análisis de diseño, especificación de recursos necesarios, patrones de UI

### ✅ App (Recursos Propios)
- Recursos creados específicamente para UIStudio
- Licencias verificadas (MIT, dominio público, creados internamente)
- Listos para integración en ejecutable y DLLs del IDE

### ✅ ThirdParty (Terceros Verificados)
- Recursos de librerías open source con licencia compatible (MIT, BSD, Apache 2.0)
- Documentar origen, licencia y versión en cada subcarpeta

## Convenciones de Nomenclatura

```
{categoria}_{proposito}_{estado}_{tamaño}.{ext}
Ejemplos:
  icon_new_file_16x16.png
  icon_new_file_32x32.png
  bitmap_toolbar_strip_24bit.bmp
  manifest_uistudio.xml
  strings_es.mo
```

## Recursos Necesarios para UIStudio (MVP)

### Iconos de Aplicación (App Icon)
- Multi-resolución: 16×16, 32×32, 48×48, 256×256
- Formato: ICO multi-imagen (32-bit + 4-bit fallback)
- Estados: normal

### Iconos de Toolbar (16×16, 24×24, 32×32)
- Normal, Hot, Disabled, Pressed
- Formato: PNG 32-bit (alpha) o BMP 24-bit
- Acciones: New, Open, Save, SaveAll, Cut, Copy, Paste, Undo, Redo, Build, Rebuild, Clean, Run, Debug, Stop, Find, Replace, ToggleBreakpoint

### Iconos de Tipos de Archivo
- .prg (Harbour source)
- .ch (Header)
- .hbp/.uip (Proyecto)
- .fwh (FiveWin header)
- .rc (Recursos)
- .ini (Configuración)

### Iconos de Project Tree
- Carpeta (cerrada/abierta)
- Archivo genérico
- Proyecto (raíz)
- Dependencia / Biblioteca
- Target / Ejecutable

### Iconos de Debug
- Breakpoint (normal, condicional, habilitado/deshabilitado)
- Línea actual (arrow)
- Call stack
- Watch / Locals
- Step Over / Into / Out

### Iconos de VCS (Git)
- Modified
- Added
- Deleted
- Conflicted
- Ignored
- Untracked

### Bitmaps para UI
- Toolbar strips (horizontal strips 16×N o 24×N)
- Welcome screen background
- Splash screen
- Background patterns (MDI client area)

### Strings / Localización
- Inglés (base)
- Español
- Formato: .mo (gettext) o .ini simples

## Índice de Extracción

Ver `ReferenceOnly/UEStudio/extraction_index.json` para el catálogo completo con:
- SHA-256 de cada recurso
- Offset y tamaño en archivo original
- Tipo, ID, nombre, idioma
- Ruta de archivo extraído

## Licencias y Copyright

| Origen | Licencia | Uso Permitido |
|--------|----------|---------------|
| UEStudio (IDM Computer Solutions) | Propietaria | Solo referencia privada |
| Recursos propios UIStudio | MIT / Propia | Integración completa |
| Librerías terceros (si aplica) | Según licencia | Verificar cada caso |

## Historial

- **10/12/2026**: Extracción inicial de UEStudio.exe (75 recursos) y uesres.dll (1798 recursos) usando pefile
- Herramientas: Python + pefile
- Índice: `ReferenceOnly/UEStudio/extraction_index.json`