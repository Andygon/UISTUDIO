# Plugins y Sistema de Extensiones - UEStudio

## Resumen

UEStudio incluye un **sistema de plugins basado en JavaScript** con 5 plugins preinstalados. La arquitectura usa archivos `manifest.json` para metadatos y scripts `.js` que acceden a la **UltraEdit Scripting API**.

## Arquitectura de Plugins

### Estructura de Directorio
```
plugins/
├── <plugin-name>/
│   ├── manifest.json          # Metadatos (obligatorio)
│   ├── <script-principal>.js  # Lógica del plugin
│   └── <dependencias>.js      # Librerías adicionales (opcional)
```

### Manifest.json - Esquema
```json
{
  "name": "string",                    // ID interno único
  "display name": "string",            // Nombre visible en UI
  "short description": "string",       // Tooltip / lista
  "version": "string",                 // Semver
  "long description": "string",        // Detalle en diálogo
  "script name": "string",             // Archivo .js principal
  "guid": "uuid",                      // Identificador único global
  "icon": "string"                     // Ruta a icono (opcional)
}
```

### Carga y Ejecución
1. UEStudio escanea `plugins/` al inicio
2. Lee cada `manifest.json`
3. Registra plugin en menú **Scripting** / **Plugins**
4. Al invocar: Carga `<script name>` en motor JavaScript (`uejs.dll`)
5. Script accede a `UltraEdit` object model (documento activo, selección, ventanas, etc.)

---

## Plugins Incluidos

### 1. Code Surround v1.2
**Archivos**: `CodeSurround.js` (8,378 B), `manifest.json`
**GUID**: `f393bd5b-5cae-424a-a8c0-b7f227e040b6`

**Función**: Envuelve código seleccionado con delimitadores contextuales.
- Detecta lenguaje del documento activo
- Aplica pares: `{}` `()` `[]` `""` `''` `/* */` `<!-- -->` `<tag></tag>`
- Si no hay selección → no hace nada

**Casos de uso**: 
- Seleccionar bloque → `Alt+S` → envuelve en `if () { }`
- Seleccionar string → envuelve en `""` o `''`

### 2. Split File v1.1
**Archivos**: `SplitFile.js` (10,728 B), `manifest.json`
**GUID**: `d7e3a2b2-5180-415c-b1c2-7e433d2f8e49`

**Función**: Divide archivos grandes en segmentos manejables.
- Por número de líneas
- Por tamaño (KB/MB)
- Por patrón/regex (ej: cada función, cada clase)
- Conserva codificación original
- Nombra segmentos: `archivo_001.ext`, `archivo_002.ext`...

**Casos de uso**:
- Logs masivos → análisis por chunks
- Archivos SQL grandes → ejecución por lotes
- Código legacy → refactorización incremental

### 3. JSON to XML Converter v1.1
**Archivos**: `XmlConverter.js` (6,612 B), `json-to-xml.js` (25,996 B), `manifest.json`
**GUID**: `e7df8434-ad05-4bfb-ac61-50defd619336`

**Función**: Convierte JSON seleccionado o archivo completo a XML.
- Usa librería `jstoxml` (incluida en `json-to-xml.js`)
- Opciones: Formato pretty/compact, atributos vs elementos, namespaces
- Funciona sobre selección o archivo entero

**Casos de uso**:
- Config JSON → XML para sistemas legacy
- APIs REST → transformación para SOAP
- Intercambio datos heterogéneos

### 4. SQL Formatter v1.3
**Archivos**: `SQLFormatter.js` (6,612 B), `sql-formatter-min.js` (459,656 B), `manifest.json`
**GUID**: `f620c8f5-77a5-4aa7-9560-215e3c734d33`

**Función**: Formatea SQL seleccionado o archivo completo.
- Usa librería **sql-formatter** (460 KB minificada)
- Soporta dialectos: Standard SQL, MySQL, PostgreSQL, SQL Server, BigQuery, etc.
- Opciones: Mayúsculas keywords, indentación, salto de línea en comas, etc.

**Casos de uso**:
- SQL generado por herramientas → legible
- Queries complejas → mantenimiento
- Code review → formato consistente

### 5. Convert Tabs to Spaces (Leading) v1.0
**Archivos**: `ConvertTabsToSpacesLeading.js` (4,900 B), `manifest.json`
**GUID**: `6cfdb9e2-3eb5-4055-b644-46a429fd124b`

**Función**: Convierte **solo tabs iniciales** (leading) a espacios.
- No toca tabs en medio de línea
- Configurable: nº espacios por tab (default 4)
- Opera sobre selección o documento completo

**Casos de uso**:
- Código mixto tabs/espacios → normalizar indentación
- Python → estricto PEP 8 (solo espacios)
- Copia/pega desde web → limpieza

---

## UltraEdit Scripting API (Inferido)

Basado en los plugins observados, el API expone al menos:

### Objeto `UltraEdit`
```javascript
UltraEdit.activeDocument          // Documento actual
UltraEdit.documents[]             // Colección documentos abiertos
UltraEdit.outputWindow            // Ventana de salida
UltraEdit.getString()             // Input dialog
UltraEdit.messageBox()            // Message box
UltraEdit.selectClipboard()       // Portapapeles
```

### Objeto `Document`
```javascript
doc.selection                     // Texto seleccionado
doc.selectAll()                   // Seleccionar todo
doc.findReplace()                 // Buscar/reemplazar
doc.write()                       // Escribir texto
doc.insertLine()                  // Insertar línea
doc.deleteText()                  // Borrar texto
doc.topIndex, doc.bottomIndex     // Scroll position
doc.encoding                      // Codificación (UTF-8, ANSI, etc.)
doc.path, doc.name                // Ruta y nombre
doc.syntaxHighlighting            // Language actual
```

### Objeto `Selection`
```javascript
sel.text                          // Texto seleccionado
sel.startLine, sel.endLine        // Líneas inicio/fin
sel.startColumn, sel.endColumn    // Columnas
sel.isEmpty()                     // ¿Selección vacía?
```

### Utilidades
```javascript
UltraEdit.perlReOn = true         // Regex Perl mode
UltraEdit.unixReOn = false        // Regex Unix mode
UltraEdit.ueReOn = false          // Regex UltraEdit legacy
```

---

## Desarrollo de Plugins Propios

### Pasos Básicos
1. Crear directorio en `plugins/<mi-plugin>/`
2. Crear `manifest.json` con GUID único (`uuidgen` / `New-Guid`)
3. Crear `<mi-plugin>.js` con lógica
4. Reiniciar UEStudio o recargar scripts (si hay hot-reload)
5. Probar desde menú Scripting → Plugins

### Ejemplo Mínimo: `HolaMundo.js`
```javascript
// manifest.json
{
  "name": "HolaMundo",
  "display name": "Hola Mundo",
  "short description": "Inserta saludo",
  "version": "1.0",
  "long description": "Inserta '// Hola Mundo' en la línea actual",
  "script name": "HolaMundo.js",
  "guid": "a1b2c3d4-e5f6-7890-abcd-ef1234567890"
}

// HolaMundo.js
if (UltraEdit.activeDocument) {
  var doc = UltraEdit.activeDocument;
  var line = doc.currentLineNum;
  doc.gotoLine(line, 1);
  doc.write("// Hola Mundo - " + new Date().toLocaleString() + "\n");
}
```

### Mejores Prácticas
- **Verificar documento activo**: `if (!UltraEdit.activeDocument) return;`
- **Manejar selección vacía**: Operar sobre línea actual o documento completo
- **Preservar undo**: Usar `doc.beginTransaction()` / `doc.endTransaction()` si disponible
- **Feedback usuario**: `UltraEdit.messageBox()` o escribir a `UltraEdit.outputWindow`
- **Configuración persistente**: `UltraEdit.setValue()` / `UltraEdit.getValue()` (registry/INI)

---

## Limitaciones del Sistema Actual

| Limitación | Impacto |
|------------|---------|
| **Solo JavaScript** | No Python, Lua, C#, etc. (aunque `lua5.1.dll` existe) |
| **API no documentada** | Ingeniería inversa necesaria |
| **Sin marketplace** | Instalación manual copiando carpetas |
| **Sin versionado de plugins** | Conflictos si múltiples versiones |
| **Sin sandboxing** | Plugins tienen acceso completo al sistema |
| **Sin hot-reload confirmado** | Reinicio UEStudio para cambios |
| **Sin API de UI nativa** | No puede añadir paneles, toolbars, menús personalizados |
| **GUID manual** | Riesgo de colisiones |

---

## Potencial para UIStudio (Harbour/FiveWin)

### Plugins Prioritarios a Desarrollar
1. **Harbour Builder** - Compila proyecto actual (hbmk2), muestra errores en output window, navega a línea
2. **FiveWin Form Designer** - Editor visual básico para `DEFINE WINDOW/DIALOG` → genera código `.prg`
3. **Harbour IntelliSense** - Parser `.ch` + `.prg` → autocompletado contextual (requiere LSP o parser propio)
4. **Database Explorer** - Conecta a DBF/SQLite/PostgreSQL via Harbour RDD → navega tablas, genera `DbCreate`/`DbUseArea`
5. **Report Designer** - Visual para `REPORT` FiveWin → genera código
6. **Git Integration Enhanced** - `uc.exe` diff/merge ya configurado, añadir: blame, history, branch UI
7. **Code Snippets Manager** - UI para gestionar/insertar snippets Harbour/FiveWin (reemplaza `.ins` binarios)
8. **Project Template Generator** - Asistente visual → genera `.wiz` + configuración compilador

### Integración con Motor Existente
- `uejs.dll` = Motor JavaScript (¿ChakraCore? ¿V8? ¿QuickJS?)
- `lua5.1.dll` = Motor Lua 5.1 (¿para qué? ¿scripts legacy?)
- `PLUSNative.dll` / `ProtectionPlusDLL.dll` = Licensing (verificar compatibilidad plugins terceros)

---

## Análisis de `uejs.dll` (Motor JavaScript)

**Observaciones**:
- 995,824 bytes
- Sin VersionInfo
- Nombre sugiere "UE JavaScript"
- Usado por: Welcome screen (`extras/welcome/*.js`), File panel (`extras/fp/*.js`), IPM (`ipm/*.js`), Plugins

**Hipótesis**: Motor embebido para UI scripting + plugins. Posiblemente **QuickJS** o **ChakraCore** embebido (ligero, sin dependencias V8 pesadas).

**Verificación pendiente**: REA `inspect-managed-artifact` o `inspect-pe-resources` en `uejs.dll`.

---

*Documentado desde `C:\Program Files\IDM Computer Solutions\UEStudio\plugins\` y `extras\` el 10/12/2026*