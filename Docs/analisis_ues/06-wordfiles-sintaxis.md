# Wordfiles - Resaltado de Sintaxis y Parsing

## Resumen

UEStudio utiliza **wordfiles** (`.uew`) para definir el resaltado de sintaxis, plegado de código (folding), autocompletado de funciones, y navegación por etiquetas (tag groups). Se encontraron **23 wordfiles principales** + **14 versiones legacy**.

## Estructura de un Wordfile

### Encabezado (`/L`)
```
/L<N>"Nombre" [Opciones]
```
- `N` = ID numérico del lenguaje
- Opciones: `Nocase`, `EnableMLS`, `DisableMLS`, `Line Comment`, `Block Comment`, `String Chars`, `File Extensions`

### Categorías de Estilo (`/C1`..`/Cn`)
```
/C1"Nombre Categoría" STYLE_<TIPO>
palabra1
palabra2
...
```
Tipos de estilo: `STYLE_KEYWORD`, `STYLE_FUNCTION`, `STYLE_TAG`, `STYLE_VARIABLE`, `STYLE_OPERATOR`, `STYLE_NUMBER`, `STYLE_STRING`, `STYLE_COMMENT`, `STYLE_PREPROCESSOR`

### Function Strings (Para lista de funciones)
```
/Function String 1 = "RegExp"
/Function String 2 = "RegExp"
...
```
Usado para popular la lista de funciones (Ctrl+F11) y navegación.

### Tag Groups (Para navegación jerárquica)
```
/TGBegin "Nombre Grupo"
/TGFindStr = "RegExp"
/TGEnd
```
Permite navegación tipo "Class Browser" por Includes, Functions, Classes, etc.

### Code Folding
```
/Open Fold Strings = "{" "(" "["
/Close Fold Strings = "}" ")" "]"
/Open Fold Strings = "begin" "if" "while"
/Close Fold Strings = "end" "endif" "endwhile"
```

### Auto-Indent
```
/Indent Strings = "{"
/Indent Strings SOL = "IF" "ELSE" "FOR" "WHILE"
/Unindent Strings SOL = "}" "ENDIF" "NEXT" "ENDDO"
```

### Delimiters
```
/Delimiters = " ~!@%^&*()-+=|\/{}[]:;\"'<> ,	.?"
```

### Strings Variables
```
/Variable String = "RegExp"
```

### Comentarios
```
/Ignore Strings SOL = "*" "//" "/*" "*/"
/Line Comment = "//"
/Block Comment On = "/*"
/Block Comment Off = "*/"
```

---

## Wordfiles Disponibles

| Archivo | Tamaño | ID | Lenguaje | Extensiones |
|---------|--------|-----|----------|-------------|
| `batch.uew` | 2,661 B | L? | Batch/DOS | bat, cmd |
| `csharp.uew` | 2,244 B | L? | C# | cs |
| `css.uew` | 27,858 B | L? | CSS | css |
| `c_cplusplus.uew` | 4,539 B | L? | C/C++ | c, cpp, h, hpp |
| `html.uew` | 24,735 B | L? | HTML | html, htm |
| `java.uew` | 8,934 B | L? | Java | java |
| `javascript.uew` | 9,769 B | L? | JavaScript | js |
| `json.uew` | 355 B | L? | JSON | json |
| `markdown.uew` | 316 B | L? | Markdown | md |
| `mysql.uew` | 4,067 B | L? | MySQL | sql |
| `perl.uew` | 4,933 B | L? | Perl | pl, pm |
| `php.uew` | 140,489 B | L8 | PHP | php3, php4, php5 |
| `powershell.uew` | 21,133 B | L? | PowerShell | ps1 |
| `python.uew` | 6,639 B | L? | Python | py |
| `ruby.uew` | 9,158 B | L? | Ruby | rb |
| `shell.uew` | 4,522 B | L? | Shell | sh |
| `vbscript.uew` | 9,498 B | L? | VBScript | vbs |
| `visualbasic.uew` | 8,363 B | L? | Visual Basic | vb, bas |
| `wf.uew` | 1,954 B | L? | Workflow | wf |
| `xml.uew` | 15,575 B | L? | XML | xml |
| `xbase.uew` | 7,043 B | L10 | Clipper/Xbase++ | prg, ch, xpj, arc |
| `xbase++.uew` | 9,296 B | L15 | Xbase++ | ch, xpj, arc, prg |

---

## Análisis Detallado: `xbase.uew` (Clipper/Xbase++)

### Configuración Básica
```
/L10"Clipper/Xbase++"
Line Comment = *
Line Comment Valid Columns = [1]     # Solo columna 1
Line Comment Alt = //
Block Comment On = /*
Block Comment Off = */
String Chars = "'"
File Extensions = prg ch xpj arc PRG CH XPJ ARC
```

### Function Strings (Navegación de Funciones)
```
/Function String 1 = "%[CLASS]+CLASS"
/Function String 2 = "%[METHOD]+METHOD"
/Function String 3 = "%[PROCEDURE]+PROCEDURE"
/Function String 4 = "%[FUNCTION]+FUNCTION"
```
- `%` = Inicio de línea
- `[CLASS]` = Literal "CLASS" (case-insensitive por Nocase implícito)
- `+` = Uno o más espacios
- Captura el nombre siguiente

### Code Folding
```
/Indent Strings = "{"
/Indent Strings SOL = "IF" "ELSE" "CASE" "FOR" "WHILE" "DO"
/Unindent Strings SOL = "}" "ENDIF" "ENDCASE" "NEXT" "ENDDO"
```

### Delimitadores
```
/Delimiters =  ~!@%^&*-+=|\/{}[]():.;,"'<>.?
```

### Categorías de Resaltado (10 categorías)

#### `/C1 FUNCTIONS` - Funciones Harbour/xBase (1000+)
Incluye: `AAdd`, `Abs`, `AChoice`, `AClone`, `ACopy`, `ADel`, `ADir`, `AEval`, `AFields`, `AFill`, `AIns`, `Alert`, `Alias`, `AllTrim`, `AltD`, `AppDesktop`, `AppEvent`, `AppKeyState`, `AppName`, `AppType`, `ARemove`, `Array`, `Asc`, `AScan`, `ASize`, `ASort`, `At`, `ATail`, `Bin2f`, `Bin2I`, `Bin2L`, `Bin2U`, `Bin2Var`, `Bin2W`, `BOF`, `Break`, `Browse`, `CDow`, `Char2Var`, `Chr`, `ClassCreate`, `Class`, `ClassObject`, `Clone`, `CMonth`, `Col`, `ColorSelect`, `ConfirmBox`, `CONTINUE`, `ConvToAnsiCP`, `ConvToOemCP`, `CreateDir`, `CtoD`, `CurDirCurDrive`, `DacPagedDataStore`, `DacSession`, `DataRef`, `Date`, `Day`, `DbAppend`, `DbCargo`, `DbClearFilter`, `DbClearIndex`, `DbClearRelation`, `DbClearScope`, `DbClientList`, `DbCloseAll`, `DbCloseArea`, `DbCommit`, `DbCommitAll`, `DbContinue`, `DbCopyExtStruct`, `DbCopyStruct`, `DbCreate`, `DbCreateExtStruct`, `DbCreateFrom`, `DbCreateIndex`, `DbDelete`, `DbDeregisterClient`, `DbDescend`, `DbeBuild`, `DbEdit`, `DbeInfo`, `DbeList`, `DbeLoad`, `DbeSetDefault`, `DbeUnload`, `DbEval`, `DbExport`, `Dbf`, `DbFilter`, `DbGoBottom`, `DbGoPosition`, `DbGoto`, `DbGoTop`, `DbImport`, `DbInfo`, `DbJob`, `DbJoin`, `DbList`, `DbLocate`, `DbLocked`, `DbPack`, `DbPosition`, `DbRecall`, `DbRefresh`, `DbRegisterClient`, `DbReindex`, `DbRelation`, `DbRelease`, `DbRequest`, `DbResetNotifications`, `DbResumeNotifications`, `DbRList`, `DbRLock`, `DbRLockList`, `DbROrdName`, `DbRResumeSelect`, `DbRRollback`, `DbRSelect`, `DbRSuspendSelect`, `DbRUnlock`, `DbScope`, `DbSeek`, `DbSelectArea`, `DbSession`, `DbSetDescend`, `DbSetDriver`, `DbSetFilter`, `DbSetFound`, `DbSetIndex`, `DbSetOrder`, `DbSetRelation`, `DbSetScope`, `DbSkip`, `DbSkipper`, `DbSort`, `DbStruct`, `DbSuspendNotifications`, `DbTotal`, `DbUnlock`, `DbUnlockAll`, `DbUpdate`, `DbUseArea`, `DbZap`, `Deleted`, `Descen`, `DevOut`, `DevOutPict`, `DevPosDirectory`, `DiskSpace`, `DispBegin`, `DispBox`, `DispCount`, `DispEnd`, `DispOut`, `DispOutAt`, `DllCall`, `DllExecuteCall`, `DLLFUNCTION`, `DllInfo`, `DllLoad`, `DllPrepareCall`, `DllUnLoad`, `DosError`, `DosErrorMessage`, `DoW`, `DtoC`, `DtoS`, `enable`, `empty`, `EnableClipRect`, `EOF`, `Error`, `ErrorBlock`, `ErrorLevel`, `ErrorNew`, `Eval`, `EventLogWriteStr`, `Exp`, `F2Bin`, `FAttr`, `FClose`, `FCount`, `FCreate`, `FErase`, `FError`, `FExists`, `FIELD`, `FieldBlock`, `FieldGet`, `FieldInfo`, `FieldName`, `FieldPos`, `FieldPut`, `FieldWBlock`, `File`, `FINAL`, `FIND`, `FkLabel`, `FkMax`, `FLock`, `FOpen`, `Found`, `FRead`, `FReadStr`, `FRename`, `FSeek`, `FSize`, `FWrite`, `Get`, `GetActive`, `GetApplyKey`, `GetDoSetkey`, `GetEnableEvents`, `Getenv`, `GetEventReader`, `GetHandleEvent`, `GetKillActive`, `GetList`, `GetListPos`, `GetNew`, `GetPostValidate`, `GetPreValidate`, `GetReader`, `GetToMousePos`, `GraArc`, `GraBitBlt`, `GraBox`, `GraError`, `GraGetRGBIntensity`, `GraIsRGBColor`, `GraLine`, `GraMakeRGBColor`, `GraMarker`, `GraPathBegin`, `GraPathClip`, `GraPathEnd`, `GraPathFill`, `GraPathOutline`, `GraPos`, `GraQueryTextBox`, `GraRotate`, `GraScale`, `GraSegClose`, `GraSegDestroy`, `GraSegDraw`, `GraSegDrawMode`, `GraSegFind`, `GraSegOpen`, `GraSegPickResolution`, `GraSegPriority`, `GraSetAttrArea`, `GraSetAttrLine`, `GraSetAttrMarker`, `GraSetAttrString`, `GraSetColor`, `GraSetFont`, `GraSpline`, `GraStringAt`, `GraTranslate`, `HardCR`, `Header`, `I2bin`, `IIf`, `IndexExt`, `IndexKey`, `IndexOrd`, `Inkey`, `Int`, `IsAlpha`, `IsColor`, `IsDebug`, `IsDigit`, `IsFieldVar`, `IsFunction`, `IsLower`, `IsMemberVar`, `IsMemvar`, `IsMethod`, `IsPrinter`, `IsUpper`, `LastAppEvent`, `LastKey`, `LastRec`, `LChar2Var`, `Left`, `Len`, `LoadResource`, `LocaleConfigure`, `Log`, `Lower`, `LTrim`, `LUpdate`, `L2Bin`, `Max`, `MaxCol`, `MaxRow`, `MemoEdit`, `MemoLine`, `MemoRead`, `Memory`, `MemoTran`, `MemoWrit`, `MemvarBlock`, `Min`, `MlCount`, `MlCtoPos`, `MlPos`, `Mod`, `Month`, `MPostoLc`, `MsgBox`, `NetErr`, `Main`, `Netname`, `NextAppEvent`, `NextKey`, `NoSnow`, `NumButtons`, `NetErr`, `OrdBagExt`, `OrdBagName`, `OrdCondSet`, `OrdCount`, `OrdCreate`, `OrdDestroy`, `OrdFor`, `OrdIsDescend`, `OrdIsUnique`, `OrdKey`, `OrdKeyNo`, `OrdList`, `OrdListAdd`, `OrdListClear`, `OrdListRebuild`, `OrdName`, `OrdNumber`, `OrdSetfocus`, `Os`, `OutErr`, `OutStd`, `PadC`, `PadL`, `PadR`, `PCol`, `PCount`, `PostAppEvent`, `ProcLine`, `ProcName`, `PRow`, `PValue`, `QOut`, `QQOut`, `RAt`, `Random`, `ReadExit`, `ReadInsert`, `ReadKey`, `ReadKill`, `ReadModal`, `ReadUpdated`, `ReadVar`, `RecCount`, `RecNo`, `RecSize`, `RemoveDir`, `Replicate`, `RestScreen`, `Right`, `RLock`, `Round`, `Row`, `RTrim`, `RunRexx`, `RunShell`, `SaveScreen`, `Scroll`, `Seconds`, `Select`, `ServiceApp`, `ServiceController`, `Set`, `SetAppEvent`, `SetAppFocus`, `SetAppWindow`, `SetBlink`, `SetCancel`, `SetClipRect`, `SetCollation`, `SetCollationTable`, `SetColor`, `SetCursor`, `Setenv`, `SetKey`, `SetLexRule`, `SetLocale`, `SetMode`, `SetMouse`, `SetPos`, `SetPrc`, `SetTimerEvent`, `Signal`, `Sleep`, `Soundex`, `Space`, `Sqrt`, `StoD`, `Str`, `StrTran`, `StrZero`, `StrToHex`, `Stuff`, `SubStr`, `SymbolInfo`, `TBApplyKey`, `TBColumn`, `TBColumnNew`, `TBHandleEvent`, `TBrowse`, `TBrowseDb`, `TBrowseNew`, `TBtoMousePos`, `Thread`, `ThreadID`, `ThreadInfo`, `ThreadObject`, `ThreadWait`, `ThreadWaitAll`, `Time`, `Tone`, `Transform`, `Trim`, `Type`, `U2bin`, `Updated`, `Upper`, `Used`, `Val`, `Valtype`, `Var2Bin`, `Var2Char`, `Var2LChar`, `VCrt`, `Version`, `W2bin`, `Word`, `WorkSpaceEval`, `WorkSpaceList`, `Year`

#### `/C2 METHODS` - Métodos OOP (Xbase++)
`addChild`, `create`, `configure`, `childFromName`, `childList`, `captureMouse`, `currentPos`, `currentSize`, `calcClientRect`, `calcFrameRect`, `close`, `destroy`, `delChild`, `disable`, `draw`, `getHWND`, `getModalState`, `getFrameState`, `getTitle`, `goBottom`, `goTop`, `handleEvent`, `hasInputFocus`, `hide`, `invalidateRect`, `isEnabled`, `isVisible`, `init`, `isDerivedFrom`, `lockPS`, `menuBar`, `new`, `paint`, `resize`, `setModalState`, `setPointer`, `setPos`, `setSize`, `setCaption`, `setColorBG`, `setColorFG`, `setFontCompoundName`, `setPresParam`, `show`, `setFrameState`, `setTitle`, `setName`, `setOwner`, `setParent`, `toBack`, `toFront`, `unlockPS`, `winDevice`

#### `/C3 OPERATORS`
`=`, `<`, `>`, `!`, `:`, `-`, `+`, `//`, `/`, `*`, `;`, `and`, `or`, `not`, `$`, `@`, `%`, `?`, `F`, `T`

#### `/C4 STATEMENTS` - Sentencias de Control
`Accept`, `Access`, `Assign`, `Announce`, `Appbrowse`, `Appdisplay`, `Appedit`, `Appendblank`, `Appendfrom`, `Appfield`, `Average`, `All`, `Alternate`, `Bell`, `BEGIN`, `Call`, `Cancel`, `Clear`, `Commit`, `Copy`, `Count`, `Create`, `Case`, `Century`, `Charset`, `Collation`, `Color`, `Confirm`, `Console`, `Cursor`, `CALLBACK`, `Declare`, `Deferred`, `Delete`, `Decimals`, `Default`, `Delimiters`, `Device`, `Dir`, `Display`, `Do`, `drawingArea`, `Eject`, `Exit`, `Exported`, `Extended`, `External`, `Erase`, `Epoch`, `Escape`, `Exact`, `Exclusive`, `EndClass`, `Else`, `ElseIf`, `EndIf`, `EndCase`, `EndDo`, `END`, `For`, `Function`, `Form`, `Filter`, `Fixed`, `Format`, `Gets`, `Go`, `Hidden`, `If`, `Index`, `Intensity`, `Inline`, `Input`, `Init`, `Join`, `Keyboard`, `Key`, `Label`, `List`, `LOCAL`, `Locate`, `Lexical`, `Loop`, `Memvar`, `Menu`, `Method`, `Margin`, `Message`, `Note`, `Next`, `NIL`, `Optimize`, `Order`, `Otherwise`, `Pack`, `Parameters`, `PRIVATE`, `Path`, `Printer`, `Procedure`, `Protected`, `PUBLIC`, `Quit`, `Read`, `Recall`, `Reindex`, `Release`, `Rename`, `Replace`, `Report`, `Request`, `Restorescreen`, `Return`, `Run`, `Rushmore`, `Relation`, `RECOVER`, `Screen`, `Structure`, `Save`, `Screen`, `Seek`, `Select`, `Scope`, `Scoreboard`, `Smartfilter`, `Softseek`, `Sum`, `Sync`, `Static`, `Store`

#### `/C5 DATABASE` - Comandos Base de Datos
`APPEND`, `AVERAGE`, `BROWSE`, `CHANGE`, `CLEAR`, `CLOSE`, `COMMIT`, `CONTINUE`, `COPY`, `COUNT`, `CREATE`, `DELETE`, `DISPLAY`, `EDIT`, `END`, `EXIT`, `FIND`, `GO`, `GOTO`, `INDEX`, `JOIN`, `LIST`, `LOCATE`, `MODIFY`, `NOTE`, `ORDER`, `PACK`, `QUIT`, `RECALL`, `REINDEX`, `REPLACE`, `REPORT`, `REST`, `RESTORE`, `RETURN`, `RUN`, `SEEK`, `SELECT`, `SET`, `SKIP`, `SORT`, `STORE`, `SUM`, `TOTAL`, `UPDATE`, `USE`, `ZAP`

#### `/C6 NETWORK`
`NETERR`, `NETNAME`, `LOCK`, `UNLOCK`, `RLOCK`, `RUN`, `COMMIT`, `ROLLBACK`

#### `/C7 WINDOW` - Comandos Ventana/UI
`@`, `BOX`, `CLEAR`, `CLS`, `COLOR`, `CONFIRM`, `DISP`, `DISPBOX`, `DISPEND`, `DISPOUT`, `DISPOUTAT`, `GET`, `READ`, `SAY`, `SET`, `TRANSFORM`, `WAIT`

#### `/C8 REPORT`
`EJECT`, `HEADING`, `FOOTING`, `PAGE`, `REPORT`, `SUM`, `TOTAL`

#### `/C9 ERROR`
`ERROR`, `ERRORBLOCK`, `ON`, `RECOVER`, `TRY`, `CATCH`, `FINALLY`, `THROW`

#### `/C10 OTHER`
`#INCLUDE`, `#DEFINE`, `#IFDEF`, `#IFNDEF`, `#ELSE`, `#ENDIF`, `#UNDEF`, `#PRAGMA`, `#XCOMMAND`, `#XTRANSLATE`, `#DEFINEREG`, `#COMMAND`, `#TRANSLATE`

### Tag Groups (Navegación Jerárquica)
```
/TGBegin "Requires"
/TGFindStr = "^[\t ]*require(?:_once)?[\t "']+([0-9a-z$&*\-./:=?\\^_]+)["']*;"
/TGEnd

/TGBegin "Includes"
/TGFindStr = "^[\t ]*include(?:_once)?[\t "']+([0-9a-z$&*\-./:=?\\^_]+)["']*;"
/TGEnd

/TGBegin "Functions"
/TGFindStr = "^[\t ]*(?:(?:abstract|final|private|protected|public|static)[\t ]+)*function[\t ]+([a-z_\x{007f}-\x{fffd}][0-9a-z_\x{007f}-\x{fffd}]*)"
/TGEnd

/TGBegin "Parameters"
/TGFindStr = "[\t ]*(\$[a-z_\x{007f}-\x{fffd}][0-9a-z_\x{007f}-\x{fffd}]*[\t ]*=[\t ]*(?:array[\t ]*\((?:[^()]*|(?:[\t ]*array[\t ]*\(.*?\))+[\t ]*)\)|".*?"(?<!\\")|'.*?'(?<!\\'))|[^,]+)"
/TGFindBStart = "\("
/TGFindBEnd = "\)\s*(?:\{|#|//|/\*)"
/TGEnd

/TGBegin "Variables"
/TGFindStr = "^[\t ]*\$([a-z_\x{007f}-\x{fffd}][0-9a-z_\x{007f}-\x{fffd}]*)[\t ]*="
/TGFindBStart = "\{"
/TGFindBEnd = "\}"
/TGEnd
```
**Nota**: Estos Tag Groups parecen ser de PHP (copiados), no de xBase. El wordfile xbase.uew no tiene Tag Groups nativos definidos en el archivo leído.

---

## Análisis Detallado: `xbase++.uew` (Xbase++)

### Configuración Básica
```
/L15"Xbase++"
Line Comment = //
Block Comment On = /*
Block Comment Off = */
String Chars = "'[]"
DisableMLS Nocase
File Extensions = CH XPJ ARC PRG
```

### Function Strings
```
/Function String 1 = "%[CLASS]+CLASS"
/Function String 2 = "%[METHOD]+METHOD"
/Function String 3 = "%[PROCEDURE]+PROCEDURE"
/Function String 4 = "%[FUNCTION]+FUNCTION"
```

### Code Folding (Más completo que xbase.uew)
```
/Indent Strings = "begin" "case" "do case" "do while" "else" "elseif" "exported:" "for" "if" "inline" "otherwise" "protected:" "recover" "while"
/Unindent Strings = "case" "else" "end" "endcase" "endclass" "enddo" "endif" "inline" "next" "otherwise" "recover"
/Open Brace Strings =  "{" "(" "["
/Close Brace Strings = "}" ")" "]"
/Open Fold Strings = "{" "class" "method" "procedure" "function"
/Close Fold Strings = "}" "endclass" "return"
```

### Categorías

#### `/C1"Functions" STYLE_FUNCTION` - Funciones Xbase++ (1000+)
Incluye todas las de xbase.uew **MÁS** funciones específicas Xbase++:
`AutomationObject`, `AutomationRequestLicenseKey`, `AutomationTranslateColor`, `Base642Bin`, `Bin2Base64`, `BAnd`, `BOr`, `BXOr`, `CertificateListStores`, `CertificateSelect`, `Char2Hash`, `Char2UTF8`, `ClassDestroy`, `Coalesce`, `CoalesceEmpty`, `ComEvalCollection`, `ComLastError`, `ComLastMessage`, `CreateObject`, `DtoJ`, `DtoS`, `DragDataObject`, `Empty`, `GetApplication`, `GetLogicalProcessorCount`, `GetObject`, `GetParentForm`, `GetPointerPos`, `GetUniqueFileName`, `GraBackground`, `GraCaptionStr`, `GraEdge`, `GraFocusRect`, `GraGradient`, `GraSegLoad`, `GraSegSave`, `HardCR`, `HttpClient`, `HttpEndPoint`, `HttpMessage`, `HttpMessagePart`, `HttpRequestMessage`, `HttpResponseMessage`, `I2bin`, `IsCertificateAvailable`, `IsNull`, `IsPenEnabled`, `IsThemeActive`, `IsTouchEnabled`, `IsUnicode`, `Json2Var`, `JsonDecode`, `JsonEncode`, `JtoD`, `L2bin`, `LayoutManager`, `Like`, `MicroSeconds`, `MilliSeconds`, `NullIf`, `OrdInfo`, `OrdIsCandidate`, `OrdIsCustom`, `OrdIsPrimary`, `OrdIsSubIndex`, `OrdKeyAdd`, `OrdKeyRemove`, `OrdSetCustom`, `OrdWildSeek`, `PadC`, `PostAppEvent`, `QP2Bin`, `RandomInt`, `RandomKey`, `RAt`, `SetLogicalProcessor`, `SetTimerEvent`, `ShellLinkCreate`, `ShellLinkResolve`, `SqlStatement`, `Str2Unicode`, `Table`, `Transform`, `TranslateSysColor`, `Trim`, `U2bin`, `UIThreadID`, `Unicode2Str`, `USqlStatement`, `UTF82Char`, `UUE2Bin`, `UuidCreate`, `UuidFromChar`, `UuidToChar`, `Var2Json`, `Var2Xml`, `W2bin`, `WebHandler`, `WebSocketClient`, `WebSocketHandler`, `Word`, `Xbp3State`, `XbpActiveXControl`, `XbpApplication`, `XbpBitmap`, `XbpBrowse`, `XbpCellGroup`, `XbpCheckBox`, `XbpClipBoard`, `XbpColumn`, `XbpCombobox`, `XbpCrt`, `XbpDatePicker`, `XbpDialog`, `XbpFileDev`, `XbpFileDialog`, `XbpFont`, `XbpFontDialog`, `XbpFromPoint`, `XbpHelp`, `XbpHelpLabel`, `XbpHTMLElement`, `XbpHTMLStyle`, `XbpHTMLViewer`, `XbpHTMLWindow`, `XbpIcon`, `XbpIWindow`, `XbpListBox`, `XbpMenu`, `XbpMenuBar`, `XbpMetaFile`, `XbpMLE`, `XbpMonthView`, `XbpMultiCellGroup`, `XbpPartHandler`, `XbpPresSpace`, `XbpPrintDialog`, `XbpPrinter`, `XbpPushButton`, `XbpQuickBrowse`, `XbpRadioButton`, `XbpRtf`, `XbpScrollBar`, `XbpSetting`, `XbpSLE`, `XbpSpinButton`, `XbpSpiltBar`, `XbpStatic`, `XbpStatusBar`, `XbpStatusBarPanel`, `XbpSysWindow`, `XbpTabPage`, `XbpToolbar`, `XbpToolbarButton`, `XbpToolbarButtonMenuItem`, `XbpTreeView`, `XbpTreeViewItem`, `XbpWindow`, `Xml2Var`, `XmlNode`, `XmlSimpleParser`, `XppApplication`

#### `/C2"Methods" STYLE_METHOD` - Métodos Xbp*
Métodos de todas las clases Xbp*: `addChild`, `classDescribe`, `className`, `classObject`, `create`, `configure`, `childFromName`, `childList`, `captureMouse`, `currentPos`, `currentSize`, `calcClientRect`, `calcFrameRect`, `close`, `destroy`, `delChild`, `disable`, `draw`, `enable`, `eval`, `getHWND`, `getModalState`, `getFrameState`, `getNoIvar`, `getTitle`, `goBottom`, `goTop`, `handleEvent`, `hasInputFocus`, `hide`, `init`, `initClass`, `invalidateRect`, `isEnabled`, `isVisible`, `isDerivedFrom`, `lockPS`, `lockUpdate`, `menuBar`, `new`, `noMethod`, `notify`, `notifyLoaded`, `paint`, `resize`, `setModalState`, `setPointer`, `setPos`, `setSize`, `setCaption`, `setColorBG`, `setColorFG`, `setFontCompoundName`, `setPresParam`, `show`, `setFrameState`, `setTitle`, `setName`, `setOwner`, `setParent`, `toBack`, `toFront`, `unlockPS`, `unlockUpdate`, `winDevice`

---

## Análisis: `php.uew` (El más completo - 140 KB)

### Características Avanzadas
1. **Tag Groups complejos**: Requires, Includes, Functions, Parameters, Variables
2. **Regex Perl**: `/Regexp Type = Perl`
3. **Function Strings con Unicode**: `\x{007f}-\x{fffd}` para identificadores Unicode
4. **Parameter parsing avanzado**: Maneja arrays, strings con escapes, valores por defecto
5. **Built-in functions masivas**: 2000+ funciones PHP nativas categorizadas

### Tag Groups PHP (Ejemplo real funcional)
```
/TGBegin "Requires"
/TGFindStr = "^[\t ]*require(?:_once)?[\t "']+([0-9a-z$&*\-./:=?\\^_]+)["']*;"
/TGEnd

/TGBegin "Includes"
/TGFindStr = "^[\t ]*include(?:_once)?[\t "']+([0-9a-z$&*\-./:=?\\^_]+)["']*;"
/TGEnd

/TGBegin "Functions"
/TGFindStr = "^[\t ]*(?:(?:abstract|final|private|protected|public|static)[\t ]+)*function[\t ]+([a-z_\x{007f}-\x{fffd}][0-9a-z_\x{007f}-\x{fffd}]*)"
/TGEnd
```

---

## Wordfiles Legacy (`wordfiles/legacy/`)

14 versiones anteriores (fecha 17/04/2020 vs 19/04/2024 principal):
- `csharp.uew` (2,145 B vs 2,244 B)
- `css.uew` (19,510 B vs 27,858 B) - **crecimiento significativo**
- `c_cplusplus.uew` (4,986 B vs 4,539 B)
- `html.uew` (6,736 B vs 24,735 B) - **crecimiento masivo**
- `java.uew` (8,834 B vs 8,934 B)
- `javascript.uew` (8,050 B vs 9,769 B)
- `mysql.uew` (3,916 B vs 4,067 B)
- `perl.uew` (4,969 B vs 4,933 B)
- `php.uew` (88,546 B vs 140,489 B) - **crecimiento 58%**
- `python.uew` (6,055 B vs 6,639 B)
- `ruby.uew` (8,938 B vs 9,158 B)
- `vbscript.uew` (9,153 B vs 9,498 B)
- `visualbasic.uew` (7,950 B vs 8,363 B)
- `xml.uew` (15,575 B vs 15,575 B) - **igual**

---

## Limitaciones y Observaciones

### Fortalezas
1. **Sistema maduro**: Wordfiles bien estructurados con regex potente
2. **Tag Groups**: Navegación jerárquica tipo Class Browser
3. **Function Strings**: Lista de funciones (Ctrl+F11) automática
4. **Code Folding**: Soporte multi-nivel configurable
5. **Auto-indent**: Reglas por lenguaje (SOL = Start Of Line)
6. **Extensible**: Fácil agregar nuevos lenguajes

### Debilidades
1. **No hay LST para Harbour/xBase**: Autocompletado limitado a Function Strings
2. **Tag Groups xBase ausentes**: Los definidos en xbase.uew parecen copiados de PHP
3. **Regex sintaxis propietaria**: No compatible con PCRE estándar (% = ^, + = \s+)
4. **Legacy separado**: Versiones antiguas no integradas, posible confusión
5. **Sin Language Server Protocol**: Solo análisis léxico, no semántico

### Para UIStudio (Harbour/FiveWin 64-bit)
**Requisitos mínimos**:
- Wordfile Harbour/xBase++ actualizado (incluir funciones Harbour 3.x/4.x)
- Tag Groups nativos para: `#include`, `#define`, `FUNCTION`, `PROCEDURE`, `CLASS`, `METHOD`, `STATIC`, `LOCAL`, `MEMVAR`, `FIELD`
- Function Strings para clases FiveWin (XbpWindow, XbpDialog, XbpBrowse, etc.)
- LST file con API completa FiveWin + Harbour RT
- Code folding para: `CLASS/ENDCLASS`, `METHOD/ENDMETHOD`, `FUNCTION/RETURN`, `PROCEDURE/RETURN`, `IF/ENDIF`, `DO WHILE/ENDDO`, `FOR/NEXT`, `CASE/ENDCASE`, `BEGIN/END`, `{/}`

---

*Documentado desde `C:\Program Files\IDM Computer Solutions\UEStudio\wordfiles\` el 10/12/2026*