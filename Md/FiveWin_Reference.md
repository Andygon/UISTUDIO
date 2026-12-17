# Referencia Rápida FiveWin 64-bit (fwh2605)

**Fecha**: 10/12/2026  
**Fuente**: `C:\PRG\FWH\fwh2605\fwh64\include\` + Documentación CHM convertida

---

## Headers Principales

| Header | Descripción | Incluye |
|--------|-------------|---------|
| `fivewin.ch` | Header principal FiveWin | Todas las definiciones básicas |
| `fwh.ch` | Header extendido FiveWin Harbour | Clases T*, comandos, funciones |
| `fwstd.ch` | Estándares FiveWin | Constantes, macros comunes |
| `scintilla.ch` / `scintilla.h` | Editor Scintilla | Lexers, styling, folding |
| `ribbon.ch` | Ribbon UI (Office 2007+) | TRibbon, TRibbonBar, etc. |
| `menu.ch` | Menús y barras | TMenu, TMenuItem, TPopupMenu |
| `dialog.ch` | Diálogos | TDialog, TFileDialog, TColorDialog, etc. |
| `report.ch` | Reportes | TReport, TReportSection, etc. |
| `tbrowse.ch` | Browse/Grid | TBrowse, TColumn, TBrowseDB |
| `objects.ch` | Sistema de objetos | Clases base, herencia |
| `winapi.ch` | Wrappers Win32 API | Funciones nativas Windows |
| `winten.h` | Headers Windows extendidos | Estructuras, constantes Win32 |
| `fwce.ch` | Common Extensions | Funciones auxiliares |
| `hbcompat.ch` | Compatibilidad Harbour | Migración Clipper/xHarbour |

---

## Clases Principales (Prefijo T*)

### Ventanas y Contenedores
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TApplication` | `tapplication.ch` | Aplicación principal, message loop |
| `TWindow` | `twindow.ch` | Ventana base (MDI, SDI, Child) |
| `TDialog` | `tdialog.ch` | Diálogo modal/modeless |
| `TMDIChild` | `tmdichild.ch` | Ventana hija MDI |
| `TMDIFrame` | `tmdiframe.ch` | Frame MDI principal |
| `TForm` | `tform.ch` | Formulario (alias TWindow) |

### Controles Básicos
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TButton` | `tbutton.ch` | Botón estándar |
| `TCheckBox` | `tcheckbox.ch` | Checkbox |
| `TRadioButton` | `tradio.ch` | Radio button |
| `TEdit` / `TSLE` | `tsle.ch` | Single Line Edit |
| `TMLE` | `tmle.ch` | Multi Line Edit |
| `TComboBox` | `tcombobox.ch` | Combo box |
| `TListBox` | `tlistbox.ch` | List box |
| `TListView` | `tlistview.ch` | List view (iconos, detalles) |
| `TTreeView` | `ttreeview.ch` | Tree view |
| `TTabControl` | `ttabcontrol.ch` | Pestañas |
| `TProgressBar` | `tprogress.ch` | Barra progreso |
| `TTrackBar` | `ttrackbar.ch` | Slider/Trackbar |
| `TScrollBar` | `tscrollbar.ch` | Scrollbar |
| `TSpinner` | `tspinner.ch` | Up/down spinner |
| `TStatic` | `tstatic.ch` | Texto estático |
| `TGroupBox` | `tgroup.ch` | Grupo/Frame |

### Controles Avanzados
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TBrowse` | `tbrowse.ch` | Grid/browse de datos |
| `TColumn` | `tccolumn.ch` | Columna de browse |
| `TBrowseDB` | `tbrowsedb.ch` | Browse conectado a DB |
| `TReport` | `treport.ch` | Generador reportes |
| `TPrinter` | `tprinter.ch` | Impresión |
| `TMenu` | `tmenu.ch` | Menú principal |
| `TMenuItem` | `tmenuitem.ch` | Item de menú |
| `TPopupMenu` | `tmenu.ch` | Menú contextual |
| `TToolBar` | `ttoolbar.ch` | Barra de herramientas |
| `TStatusBar` | `tstatusbar.ch` | Barra de estado |
| `TTabPage` | `ttabpage.ch` | Página de tab control |
| `TImageList` | `timagelist.ch` | Lista de imágenes |
| `TIcon` | `ticon.ch` | Iconos |
| `TBitmap` | `tbitmap.ch` | Bitmaps |
| `TFont` | `tfont.ch` | Fuentes |
| `TColor` | `colores.ch` / `colors.ch` | Colores |
| `TDatePicker` | `dtpicker.ch` | Selector fecha |
| `TTimePicker` | `timepick.ch` | Selector hora |
| `TCalendar` | `calendar.ch` | Calendario |
| `TToolTip` | `ttooltip.ch` | Tooltips |
| `TSplitter` | `tsplitter.ch` | Divisor redimensionable |
| `TRebar` | `trebar.ch` | Rebar (bandas toolbar) |
| `TMsgBar` | `tmsgbar.ch` | Barra de mensajes |
| `TUrlLink` | `urllink.ch` | Link URL clickeable |
| `TWebBrowser` | `web.ch` | WebView/IE embebido |
| `TWebView2` | `webview.ch` | WebView2 (Chromium) |

### Base de Datos
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TDataSource` | `datasource.ch` | Origen de datos |
| `TDBCombo` | `dbcombo.ch` | Combo vinculado a DB |
| `TDBEdit` | `dbedit.ch` | Edit vinculado a DB |
| `TDBGrid` | `dbgrid.ch` | Grid vinculado a DB |
| `TDBLookup` | `dblookup.ch` | Lookup DB |
| `TQuery` | `sql.ch` | Consultas SQL |
| `TSQLCommand` | `fwsqlcmd.ch` | Comandos SQL |
| `TADOConnection` | `ado.ch` | Conexión ADO |
| `TADOCommand` | `ado.ch` | Comando ADO |
| `TADORecordset` | `ado.ch` | Recordset ADO |

### Gráficos e Impresión
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TGraph` | `tgraph.ch` | Gráficos 2D/3D |
| `TChart` | `chart.ch` | Gráficos de negocio |
| `TPrintPreview` | `tpreview.ch` | Vista previa impresión |
| `TPageSetup` | `pagesetup.ch` | Configurar página |

### Internet/Red
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TFTPClient` | `tftpclient.ch` | Cliente FTP |
| `TPOP3` | `tpop3.ch` | Cliente POP3 |
| `TSMTP` | `tsmtp.ch` | Cliente SMTP |
| `TSocket` | `tsocket.ch` | Socket TCP/IP |
| `THTTPClient` | `http.ch` | Cliente HTTP |
| `TWebClient` | `twebclient.ch` | Cliente web genérico |
| `TWebServer` | `twebserver.ch` | Servidor web embebido |

### Multimedia
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TMediaPlayer` | `mci.ch` | Reproductor multimedia |
| `TAnimation` | `tanimate.ch` | Animaciones AVI |
| `TSound` | `sound.ch` | Sonidos |
| `TVideo` | `tvideo.ch` | Video |

### Otros
| Clase | Header | Descripción |
|-------|--------|-------------|
| `TRegistry` | `treg32.ch` | Registro Windows |
| `TINI` | `ini.ch` | Archivos INI |
| `TZipFile` | `zipfile.ch` | Archivos ZIP |
| `TBackup` / `TRestore` | `backup.ch` | Backup/Restore DB |
| `TMemoEdit` | `memoedit.ch` | Editor memo avanzado |
| `TRichEdit` | `richedit.ch` | Rich Edit control |
| `TNavigator` | `navigator.ch` | Navegador DB |
| `TObjInspector` | `objinsp.ch` | Inspector objetos |

---

## Comandos de Definición (DEFINE)

```harbour
// Ventana principal
DEFINE WINDOW oWnd FROM 0,0 TO 25,80 ;
   TITLE "Mi App" ;
   MENU oMenu ;
   ICON oIcon ;
   COLOR "B/W" ;
   ON INIT {|| Inicializar() } ;
   ON SIZE {|| Redimensionar() } ;
   ON PAINT {|hDC| Pintar(hDC) }

// Diálogo
DEFINE DIALOG oDlg FROM 5,5 TO 20,70 ;
   TITLE "Opciones" ;
   MODAL ;
   ICON oIcon

// Controles
DEFINE BUTTON oBtn OF oWnd AT 10,10 ;
   CAPTION "Aceptar" ;
   ACTION {|| Aceptar() } ;
   DEFAULT ;
   TOOLTIP "Confirma"

DEFINE EDIT oEdit OF oWnd AT 5,5 SIZE 1,30 ;
   VALUE "Texto" ;
   WHEN .T. ;
   ON CHANGE {|| Cambio() }

DEFINE COMBOBOX oCombo OF oWnd AT 3,5 SIZE 1,30 ;
   ITEMS { "Uno", "Dos", "Tres" } ;
   VALUE 2 ;
   ON CHANGE {|| Seleccion() }

DEFINE LISTBOX oList OF oWnd AT 5,5 SIZE 10,40 ;
   ITEMS aItems ;
   MULTISELECT ;
   ON DBLCLICK {|| DblClick() }

DEFINE CHECKBOX oChk OF oWnd AT 8,5 ;
   CAPTION "Activo" ;
   VALUE .T. ;
   ACTION {|| Toggle() }

DEFINE RADIOBUTTON oRad OF oWnd AT 9,5 ;
   CAPTION "Opción 1" ;
   GROUP ;
   VALUE .T.

DEFINE RADIOBUTTON oRad2 OF oWnd AT 10,5 ;
   CAPTION "Opción 2" ;
   VALUE .F.

DEFINE STATIC oLbl OF oWnd AT 4,5 ;
   CAPTION "Etiqueta:" ;
   COLOR "R+/B"

DEFINE PROGRESS oProg OF oWnd AT 12,5 SIZE 1,50 ;
   RANGE 0, 100 ;
   VALUE 50

DEFINE TRACKBAR oTrack OF oWnd AT 14,5 SIZE 1,50 ;
   RANGE 0, 100 ;
   VALUE 50 ;
   TICFREQ 10

DEFINE SPINNER oSpin OF oWnd AT 16,5 SIZE 1,10 ;
   RANGE 1, 100 ;
   VALUE 50

DEFINE TAB oTab OF oWnd AT 2,2 SIZE 20,70 ;
   PAGES { "General", "Avanzado", "Ayuda" } ;
   ON CHANGE {|| CambioTab() }

DEFINE TOOLBAR oBar OF oWnd ;
   BUTTONS aBotones ;
   SIZE 26,26 ;
   FLAT

DEFINE STATUSBAR oStatus OF oWnd ;
   PANELS { "Listo", "Fila 1", "Col 1" } ;
   SIZE 20

DEFINE MENU oMenu
   MENUITEM "&Archivo"
      MENU
         MENUITEM "&Nuevo"     ACTION Nuevo()     ICON "new.ico"
         MENUITEM "&Abrir..."  ACTION Abrir()     ICON "open.ico"
         SEPARATOR
         MENUITEM "&Salir"     ACTION oWnd:End()  ICON "exit.ico"
      ENDMENU
   MENUITEM "&Editar"
      MENU
         MENUITEM "&Copiar"    ACTION Copiar()    ICON "copy.ico"
         MENUITEM "&Pegar"     ACTION Pegar()     ICON "paste.ico"
      ENDMENU
ENDMENU
```

---

## Funciones n* Clave (fwfun.chm)

### Ventanas
| Función | Descripción |
|---------|-------------|
| `WinExec(cCommand, nShow)` | Ejecutar programa externo |
| `WinHelp(hWnd, cFile, nCmd, nData)` | Ayuda Windows |
| `WndBox(nRow1, nCol1, nRow2, nCol2, cTitle, cColor)` | Dibujar caja ventana |
| `WndCenter(oWnd)` | Centrar ventana |
| `WndMain()` | Obtener ventana principal |
| `SetWindowText(hWnd, cText)` | Cambiar título ventana |
| `SetWindowPos(hWnd, hWndInsert, x, y, cx, cy, uFlags)` | Posicionar ventana |

### Diálogos y Mensajes
| Función | Descripción |
|---------|-------------|
| `MsgInfo(cMsg, cTitle)` | Mensaje informativo |
| `MsgAlert(cMsg, cTitle)` | Mensaje alerta |
| `MsgStop(cMsg, cTitle)` | Mensaje error |
| `MsgYesNo(cMsg, cTitle)` | Pregunta Sí/No |
| `MsgRetryCancel(cMsg, cTitle)` | Reintentar/Cancelar |
| `MsgOkCancel(cMsg, cTitle)` | Aceptar/Cancelar |
| `MsgAbortRetryIgnore(cMsg, cTitle)` | Anular/Reintentar/Ignorar |
| `cGetFile(cMask, cTitle, cDir, lReadOnly)` | Diálogo abrir archivo |
| `cPutFile(cMask, cTitle, cDir)` | Diálogo guardar archivo |
| `ChooseColor(nColor)` | Selector color |
| `ChooseFont(oFont)` | Selector fuente |
| `ChooseDir(cTitle, cPath)` | Selector directorio |

### Base de Datos
| Función | Descripción |
|---------|-------------|
| `DbUseArea(lNew, cDriver, cName, cAlias, lShared, lReadOnly)` | Abrir tabla |
| `DbCreate(cFile, aStruct, cDriver, cAlias, lShared, lReadOnly)` | Crear tabla |
| `DbAppend()` | Agregar registro |
| `DbDelete()` | Eliminar registro |
| `DbRecall()` | Recuperar registro |
| `DbSkip(nCount)` | Mover puntero |
| `DbGoTop()` / `DbGoBottom()` | Primer/último registro |
| `DbSeek(xKey, lSoftSeek)` | Buscar por índice |
| `DbSetOrder(nOrder)` | Cambiar orden índice |
| `DbSetRelation(cKey, cChild, bExpr, lSelective)` | Relación maestro-detalle |
| `DbCommit()` / `DbRollback()` | Transacciones |
| `DbLock()` / `DbUnlock()` | Bloqueos |
| `RLock()` / `RUnlock()` | Bloqueo registro |

### Archivos y Directorios
| Función | Descripción |
|---------|-------------|
| `FOpen(cFile, nMode)` | Abrir archivo |
| `FCreate(cFile, nAttr)` | Crear archivo |
| `FRead(nHandle, nBytes)` | Leer archivo |
| `FWrite(nHandle, cBuffer)` | Escribir archivo |
| `FClose(nHandle)` | Cerrar archivo |
| `FSeek(nHandle, nOffset, nOrigin)` | Posicionar puntero |
| `FSize(nHandle)` | Tamaño archivo |
| `Directory(cMask, nAttr)` | Listar directorio |
| `MakeDir(cPath)` | Crear directorio |
| `RemoveDir(cPath)` | Eliminar directorio |
| `CurDir()` / `CurDrive()` | Directorio/unidad actual |
| `DiskSpace(nDrive)` | Espacio libre |

### Strings y Arrays
| Función | Descripción |
|---------|-------------|
| `AllTrim(cString)` | Quitar espacios ambos lados |
| `Upper(cString)` / `Lower(cString)` | Mayúsculas/minúsculas |
| `SubStr(cString, nStart, nCount)` | Subcadena |
| `At(cSearch, cTarget)` | Posición subcadena |
| `RAt(cSearch, cTarget)` | Última posición |
| `StrTran(cString, cSearch, cReplace)` | Reemplazar |
| `StrZero(nNumber, nLength, nDecimals)` | Número a string con ceros |
| `Val(cString)` | String a número |
| `Transform(nValue, cPicture)` | Formatear número/fecha |
| `AAdd(aArray, xValue)` | Agregar a array |
| `ADel(aArray, nPos)` | Eliminar de array |
| `AIns(aArray, nPos, xValue)` | Insertar en array |
| `AScan(aArray, xValue | bBlock)` | Buscar en array |
| `ASort(aArray, nStart, nCount, bBlock)` | Ordenar array |
| `AEval(aArray, bBlock)` | Evaluar bloque por elemento |

### Fechas y Tiempo
| Función | Descripción |
|---------|-------------|
| `Date()` / `Time()` | Fecha/hora actual |
| `Seconds()` | Segundos desde medianoche |
| `CtoD(cDate)` | String a fecha |
| `DtoC(dDate)` | Fecha a string |
| `Day(dDate)` / `Month(dDate)` / `Year(dDate)` | Componentes fecha |
| `Dow(dDate)` | Día de semana (1-7) |
| `CMonth(dDate)` | Nombre mes |
| `TimeStamp()` | Timestamp actual |

### Sistema
| Función | Descripción |
|---------|-------------|
| `GetEnv(cVar)` | Variable entorno |
| `SetEnv(cVar, cValue)` | Set variable entorno |
| `RunShell(cCommand)` | Ejecutar shell |
| `ShellExecute(hWnd, cOp, cFile, cParams, cDir, nShow)` | ShellExecute |
| `GetCp()` / `SetCp(nCodePage)` | Code page |
| `Version()` | Versión Harbour/FiveWin |
| `Os()` | Sistema operativo |
| `IsWin64()` / `IsWin32()` | Detección arquitectura |

---

## Eventos (xbe_*)

```harbour
// Eventos ventana
xbe_Close           // Cerrar ventana
xbe_Size            // Cambio tamaño
xbe_Move            // Movimiento
xbe_Paint           // Repintar
xbe_Activate        // Activar
xbe_Deactivate      // Desactivar
xbe_GotFocus        // Recibir foco
xbe_LostFocus       // Perder foco
xbe_MouseMove       // Movimiento ratón
xbe_LButtonDown     // Botón izq abajo
xbe_LButtonUp       // Botón izq arriba
xbe_LButtonDblClk   // Doble clic izq
xbe_RButtonDown     // Botón der abajo
xbe_RButtonUp       // Botón der arriba
xbe_KeyDown         // Tecla abajo
xbe_KeyUp           // Tecla arriba
xbe_Char            // Caracter

// Eventos browse
xbeBRW_ItemSelected // Item seleccionado
xbeBRW_ItemMarked   // Item marcado
xbeBRW_Pan          // Scroll
xbeBRW_ColWidth     // Cambio ancho columna

// Eventos controles
xbeBN_Clicked       // Botón clickeado
xbeEN_Change        // Edit cambio
xbeEN_Update        // Edit actualizar
xbeCBN_SelChange    // Combo selección cambio
xbeCBN_DblClk       // Combo doble clic
xbeLBN_SelChange    // Listbox selección
xbeLBN_DblClk       // Listbox doble clic
xbeTVN_SelChanged   // Treeview selección
xbeTVN_ItemsExpanded// Treeview expandido

// Uso típico
oWnd:bClose := {|| MsgYesNo("Salir?") }
oBtn:bClick := {|| Accion() }
oEdit:bChange := {|| Validar() }
```

---

## Constantes Comunes

```harbour
// Colores (fwstd.ch)
CLR_DEFAULT      // Default
CLR_BLACK        // Negro
CLR_WHITE        // Blanco
CLR_RED          // Rojo
CLR_GREEN        // Verde
CLR_BLUE         // Azul
CLR_YELLOW       // Amarillo
CLR_CYAN         // Cyan
CLR_MAGENTA      // Magenta

// Estilos ventana
WS_OVERLAPPED    // Ventana normal
WS_POPUP         // Popup
WS_CHILD         // Ventana hija
WS_MINIMIZE      // Minimizada
WS_VISIBLE       // Visible
WS_DISABLED      // Deshabilitada
WS_CLIPSIBLINGS  // Clip siblings
WS_CLIPCHILDREN  // Clip children
WS_MAXIMIZE      // Maximizada
WS_CAPTION       // Con título
WS_BORDER        // Con borde
WS_DLGFRAME      // Frame diálogo
WS_VSCROLL       // Scroll vertical
WS_HSCROLL       // Scroll horizontal
WS_SYSMENU       // Menú sistema
WS_THICKFRAME    // Redimensionable
WS_GROUP         // Grupo
WS_TABSTOP       // Tab stop

// Mensajes Windows
WM_CREATE        // Crear
WM_DESTROY       // Destruir
WM_PAINT         // Pintar
WM_SIZE          // Tamaño
WM_MOVE          // Mover
WM_CLOSE         // Cerrar
WM_COMMAND       // Comando
WM_NOTIFY        // Notificación
WM_TIMER         // Timer
WM_MOUSEMOVE     // Ratón move
WM_LBUTTONDOWN   // Botón izq
WM_KEYDOWN       // Tecla

// Keys
VK_ESCAPE        // ESC
VK_RETURN        // Enter
VK_TAB           // Tab
VK_F1..VK_F12    // F1-F12
VK_UP            // Arriba
VK_DOWN          // Abajo
VK_LEFT          // Izquierda
VK_RIGHT         // Derecha
VK_HOME          // Home
VK_END           // End
VK_PRIOR         // Page Up
VK_NEXT          // Page Down
VK_INSERT        // Insert
VK_DELETE        // Delete
```

---

## Estructura Proyecto Típico

```
MiProyecto/
├── MiProyecto.hbp          # Proyecto hbmk2
├── main.prg                # Entry point (function Main)
├── *.prg                   # Módulos
├── *.ch                    # Headers locales
├── resources/
│   ├── MiProyecto.rc       # Recursos (iconos, manifest)
│   ├── *.bmp               # Bitmaps
│   ├── *.ico               # Iconos
│   └── *.cur               # Cursores
├── data/
│   ├── *.dbf               # Tablas DBF
│   ├── *.cdx/.ntx          # Índices
│   └── *.fpt               // Memos
└── build64.bat             # Script build (opcional)
```

---

## Migración 32→64 bit (FiveWin)

### Cambios Clave
1. **Librerías**: `FiveH32.lib` → `FiveH64.lib`, `FiveHC32.lib` → `FiveHC64.lib`
2. **Harbour libs**: `lib\win\msvc` → `lib\win\msvc64`
3. **Compilador**: `vcvarsall.bat x86` → `vcvarsall.bat amd64`
4. **Define**: `/d__FLAT__` → `/d__64__` + `-D_WIN64 -D__FLAT__`
5. **DLLs**: `fivew32.dll` → `fivew64.dll` (en PATH)
6. **Pointers**: `LONG` → `LONG_PTR`, `DWORD` → `DWORD_PTR` en código C
7. **API Win32**: `SetWindowLong` → `SetWindowLongPtr`, `GetWindowLong` → `GetWindowLongPtr`

### Compatibilidad Código
- Usar `#ifdef __X64__` / `#ifdef __FLAT__` para código condicional
- `HB_PUINT` / `HB_PULONG` para punteros portables
- Evitar casts `LONG` ↔ `POINTER` directos

---

## Referencias Completas (Markdown)

| Documento | Ubicación | Contenido |
|-----------|-----------|-----------|
| Manual Inglés | `Md/manual_fwh_english.md` | Manual completo |
| Clases T* | `Md/FiveWin_fwclass/` | 186 archivos .md |
| Comandos | `Md/FiveWin_fwcmd/` | 74 archivos .md |
| Funciones n* | `Md/FiveWin_fwfun/` | 1069 archivos .md |
| MariaDB/MySQL | `Md/FiveWin_fwmaria/` | 31 archivos .md |

---

*Generado: 10/12/2026 - Basado en fwh2605 fwh64*