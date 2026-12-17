# Limitaciones del Análisis y Próximos Pasos Recomendados

## Limitaciones del Análisis Actual

### 1. Acceso Solo Lectura (Por Diseño)
- **No modificación**: Ningún archivo de UEStudio fue modificado, renombrado, movido o eliminado
- **No ejecución**: UEStudio no se ejecutó (salvo verificación implícita de instalación)
- **No debugging dinámico**: No se attachó debugger, no se analizaron memory dumps en vivo
- **No reverse engineering profundo**: No se descompilaron funciones completas (solo metadatos PE)

### 2. Timeouts en Análisis Pesados (REA/Ghidra)
| Comando | Archivo | Resultado | Causa |
|---------|---------|-----------|-------|
| `rea inspect --provider ghidra` | UEStudio.exe (34.8 MB) | **TIMEOUT** (300s) | Análisis completo muy pesado |
| `rea inspect-native-load-image` | UEStudio.exe (34.8 MB) | **TIMEOUT** (120s) | Verificación carga PE completa |
| `rea inspect-pe-resources` | uesres.dll (46.5 MB) | **ERROR** | "PE section raw bytes overlap headers" |

**Mitigación**: Usar análisis dirigido (`list_procedures`, `search_procedures`, `analyze_function` en direcciones específicas) y analizar DLLs menores individualmente.

### 3. Análisis Estático Únicamente
- **No comportamiento runtime**: Menús, diálogos, atajos, flujos de trabajo no observados en ejecución
- **No estado persistente**: Configuración usuario, recientes, workspace no analizados
- **No interacción plugins**: API scripting no probada en vivo
- **No build real**: Compilación Harbour/FiveWin no testeada

### 4. Cobertura Parcial de Componentes
| Componente | Analizado | Pendiente |
|------------|-----------|-----------|
| UEStudio.exe (PE metadata) | ✅ Completo | Descompilación funciones clave |
| uesres.dll (recursos) | ⚠️ Parcial (error REA) | Análisis recursos completo |
| DLLs funcionales (7) | ❌ Solo metadatos | Análisis dirigido cada una |
| Wordfiles | ✅ Completo (23 + legacy) | - |
| Configs compiladores | ✅ Completo (xHarbour detallado) | Otras 70+ configs |
| Projects/Wizards | ✅ Completo (Harbour) | xHarbour, otros |
| Plugins | ✅ Completo (5) | API scripting no documentada |
| Templates/LST/Inserts | ✅ Inventario | Contenido parcial |
| Herramientas auxiliares | ✅ VersionInfo + inferencia | Funcionalidad real |
| Dependencias terceros | ✅ Identificadas | Licencias completas |

### 5. Información No Disponible (Propietaria)
- **Código fuente**: No accesible (closed source)
- **API Scripting**: No documentada públicamente (solo ingeniería inversa via plugins)
- **Formato .uep/.prj**: Binario/propietario (no documentado)
- **Formato .ue-theme**: Binario/propietario
- **Formato .ins (inserts)**: Binario (1.7 MB cada uno)
- **uespawn.dat (17.8 MB)**: Binario propietario (plantillas/spawn data)
- **Protección**: ProtectionPlusDLL.dll ofusca análisis

### 6. Versiones Antiguas de Dependencias
| Dependencia | Versión UEStudio | Versión Actual (2026) | Brecha |
|-------------|------------------|----------------------|--------|
| ICU | 68.2 (2019) | 75+ | 6+ años |
| Lua | 5.1 (2006) | 5.4.6 | 18+ años |
| dbghelp | 6.3.9600 (Win 8.1) | 10.0.22621+ | 2+ SDK versions |
| WebView2 | 1.0.1462 (2022) | 1.0.2xxx+ | 2+ años |
| Ctags | Exuberant (legacy) | universal-ctags | Unmaintained |
| Borland C++ | 5.5 (2000) | N/A | Abandonado |

---

## Próximos Pasos Recomendados

### Fase 1: Análisis Dirigido REA/Ghidra (Inmediato - Próxima Sesión)

#### 1.1 Mapa de Funciones UEStudio.exe
```bash
# Listar todas las procedimientos (rápido, no timeout)
rea list_procedures "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --provider ghidra --format json > procedures.json

# Buscar funciones por palabras clave
rea search_procedures "..." "Project" --provider ghidra --format json
rea search_procedures "..." "Build\|Compile\|Make" --provider ghidra --format json
rea search_procedures "..." "Debug\|Breakpoint\|Watch" --provider ghidra --format json
rea search_procedures "..." "Harbour\|xHarbour\|FiveWin" --provider ghidra --format json
rea search_procedures "..." "Editor\|Tab\|Window\|Pane" --provider ghidra --format json
rea search_procedures "..." "Config\|Setting\|Option" --provider ghidra --format json
```

#### 1.2 Análisis Funciones Críticas (Top 20)
Para cada dirección encontrada:
```bash
rea analyze_function "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" "0xADDRESS" --provider ghidra --format json
rea decompile "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" "0xADDRESS" --provider ghidra --format json
```

#### 1.3 Strings Reveladores
```bash
rea list_strings "C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe" --provider ghidra --format json
rea search_strings "..." "hbmk2\|harbour\|fivewin\|\.prg\|\.ch\|\.hbp" --provider ghidra --format json
```

#### 1.4 Análisis DLLs Funcionales (Prioritarias)
```bash
# UEFeaturesDLL.dll (0.7 MB) - Núcleo features
rea inspect "C:\Program Files\IDM Computer Solutions\UEStudio\UEFeaturesDLL.dll" --provider ghidra --format json

# uejs.dll (1.0 MB) - Motor JavaScript
rea inspect "C:\Program Files\IDM Computer Solutions\UEStudio\uejs.dll" --provider ghidra --format json

# PLUSNative.dll (4.0 MB) - Licensing
rea inspect-managed-artifact "C:\Program Files\IDM Computer Solutions\UEStudio\PLUSNative.dll" --format json
```

### Fase 2: Documentación Harbour/FiveWin (En Progreso)

#### 2.1 Completar Conversión a Markdown
- ✅ Harbour docs (25 archivos .txt → .md en `Md/`)
- ✅ FiveWin CHM (4 archivos → 1360 .md en `Md/FiveWin_*/`)
- ✅ Manual FiveWin inglés (DOC → `Md/manual_fwh_english.md`)
- 🔄 **Pendiente**: Explorar headers `include/` y samples `samples/`
- 🔄 **Pendiente**: Crear `Md/Harbour_Reference.md` y `Md/FiveWin_Reference.md`

#### 2.2 Análisis Headers FiveWin (`C:\PRG\FWH\fwh2605\fwh64\include/`)
- `fivewin.ch` - Header principal
- `fwh.ch` - Extensiones
- Clases Xbp* (XbpWindow, XbpDialog, XbpBrowse, etc.)
- Funciones de bajo nivel (API wrappers)
- Constantes/defines para recursos

### Fase 3: Recopilación Referencias Externas

#### 3.1 URLs (`Url/references.md`)
| Tema | Prioridad |
|------|-----------|
| Harbour 64-bit + MSVC compilation | 🔴 Crítica |
| FiveWin 64-bit migration guide | 🔴 Crítica |
| hbmk2 reference manual | 🔴 Crítica |
| Tree-sitter Harbour grammar | 🟡 Alta |
| Language Server Protocol spec | 🟡 Alta |
| Scintilla/editor component architecture | 🟡 Alta |
| Debug Adapter Protocol (DAP) | 🟡 Alta |
| MSVC 2022 x64 command line | 🟢 Media |

#### 3.2 Repositorios GitHub (`Github/`)
| Repo | Descripción | Licencia | Prioridad |
|------|-------------|----------|-----------|
| `harbour/harbour` | Compiler + hbmk2 | GPL v2 / HB license | 🔴 |
| `harbour/harbour-lsp` | LSP server (si existe) | - | 🔴 |
| `fivewin/fivewin` | FiveWin source (si público) | - | 🔴 |
| `tree-sitter/tree-sitter` | Parser generator | MIT | 🟡 |
| `microsoft/vscode-languageserver-node` | LSP implementation | MIT | 🟡 |
| `scintilla/scintilla` | Editor component | MIT | 🟡 |

### Fase 4: Diseño Arquitectura UIStudio

#### 4.1 Componentes Core (Definir en `Md/ARCHITECTURE.md`)
```
UIStudio/
├── Core/                    # App lifecycle, command routing
├── Editor/                  # Scintilla-based, Harbour syntax
├── Project/                 # .hbp/.uep parser, build config
├── Build/                   # hbmk2 integration, MSVC x64
├── Debug/                   # DAP adapter, dbghelp integration
├── LSP/                     # Harbour Language Server
├── UI/                      # Win32/WinUI3, docking, themes
├── VCS/                     # Git integration (libgit2)
├── Scripting/               # JS (QuickJS) + Lua opcional
└── Extensions/              # Plugin API (JS-based)
```

#### 4.2 Decisiones Técnicas Clave
| Decisión | Opciones | Recomendación |
|----------|----------|---------------|
| **Editor Component** | Scintilla, Monaco, Custom | **Scintilla** (native, maduro, UEStudio-like) |
| **UI Framework** | Win32 API, WinUI 3, Qt, wxWidgets | **WinUI 3** (moderno, nativo, MS supported) |
| **Build System** | hbmk2 directo, MSBuild, CMake | **hbmk2 + MSVC cl.exe/link.exe** |
| **LSP** | Fork harbour-lsp, propio | **Propio basado en tree-sitter Harbour** |
| **Scripting** | QuickJS, V8, ChakraCore, Lua | **QuickJS** (ligero, embebible, ES2023) |
| **Diff/Merge** | Lib diff propia, Google diff-match-patch | **diff-match-patch** (probado) |
| **Packaging** | WiX, Inno Setup, NSIS, MSIX | **WiX** (MS standard, CI/CD friendly) |
| **Installer** | Setup Factory (comercial) | **Inno Setup / WiX Bootstrapper** |

### Fase 5: Implementación MVP (Incremental)

#### Sprint 1: Foundation (2-3 semanas)
- [ ] Ventana principal WinUI 3 + docking (DockPanel/WinUI)
- [ ] Scintilla integration + Harbour lexer básico
- [ ] Project system: leer .hbp, árbol archivos
- [ ] Build: invocar hbmk2, capturar output, parse errors

#### Sprint 2: Editor Features (2-3 semanas)
- [ ] Syntax highlighting completo (wordfile → Scintilla lexer)
- [ ] Code folding (Harbour structures)
- [ ] Auto-complete básico (keywords + .ch parsing)
- [ ] Go to definition (ctags/LSP básico)

#### Sprint 3: Build + Debug (2-3 semanas)
- [ ] Configuración MSVC 2022 x64 (env vars, paths)
- [ ] Debug adapter: DAP + dbghelp + PDB parsing
- [ ] Breakpoints, step, watch, call stack
- [ ] Console output integration

#### Sprint 4: Polish + Extensibility (2-3 semanas)
- [ ] Plugin system (QuickJS + manifest.json)
- [ ] Themes (import .ue-theme o propio)
- [ ] Git integration (libgit2sharp)
- [ ] Settings persistence (JSON/registry)

---

## Archivos de Inventario Estructurado (Para Generar)

### CSV/JSON Pendientes de Crear
1. `inventario-completo.csv` - Todos los archivos con metadata
2. `versiones-ejecutables.json` - VersionInfo de todos .exe/.dll
3. `configuraciones-compiladores.csv` - 80+ configs con paths clave
4. `wordfiles-disponibles.csv` - 23 lenguajes + metadata
5. `dependencias-terceros.csv` - 30+ libs con licencias/versiones

### Scripts de Generación (PowerShell/Python)
```powershell
# Ejemplo: inventario-completo.csv
Get-ChildItem "C:\Program Files\IDM Computer Solutions\UEStudio\" -Recurse -File |
Select-Object FullName, Name, Length, LastWriteTime,
  @{N='Version';E={($_.VersionInfo.FileVersion)}},
  @{N='Description';E={($_.VersionInfo.FileDescription)}},
  @{N='Company';E={($_.VersionInfo.CompanyName)}} |
Export-Csv "inventario-completo.csv" -NoTypeInformation
```

---

## Criterios de Éxito para Análisis Completo

| Criterio | Estado Actual | Objetivo |
|----------|---------------|----------|
| Inventario archivos 100% | ✅ | ✅ |
| Metadatos PE principales | ✅ | ✅ |
| Wordfiles Harbour/xBase | ✅ | ✅ |
| Configs xHarbour/FiveWin | ✅ | ✅ |
| Estructura directorios | ✅ | ✅ |
| Plugins sistema | ✅ | ✅ |
| Dependencias terceros | ✅ | ✅ |
| Análisis Ghidra funciones clave | ❌ | 🔴 Próxima sesión |
| Documentación Harbour/FiveWin | 🔄 80% | ✅ Completar |
| Referencias URLs/Repos | ❌ | 🟡 Próximas sesiones |
| Diseño arquitectura UIStudio | ❌ | 🟡 Próximas sesiones |

---

## Notas de Seguridad y Cumplimiento

- ✅ **Solo lectura**: Ningún archivo modificado en `C:\Program Files\IDM Computer Solutions\UEStudio\`
- ✅ **Sin red**: No descargas, conexiones, activaciones
- ✅ **Sin reverse engineering profundo**: Solo metadatos, estructura, recursos visibles
- ✅ **Licencias terceros**: Documentadas donde identificables
- ✅ **Resultados en proyecto**: Todo en `C:\PRG\XDCODE\PRJ\UISTUDIO\docs\analisis_ues\`

---

*Documento actualizado: 10/12/2026*
*Próxima revisión: Tras análisis dirigido REA/Ghidra (Fase 1)*