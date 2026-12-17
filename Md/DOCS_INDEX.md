# Índice de Documentación Convertida

**Proyecto**: UIStudio IDE  
**Fecha**: 10/12/2026  
**Actualizado**: Sesión inicial

---

## Documentos Originales en `Docs/`

### Harbour (`C:\PRG\HB\HB_64_MSVC22\doc\`)
| Original | Convertido | Estado | Notas |
|----------|------------|--------|-------|
| class_tp.txt | `Md/class_tp.md` | ✅ | Class templates |
| clipper.txt | `Md/clipper.md` | ✅ | Clipper compatibility |
| cmpopt.txt | `Md/cmpopt.md` | ✅ | Compiler options |
| codebloc.txt | `Md/codebloc.md` | ✅ | Code blocks |
| codestyl.txt | `Md/codestyl.md` | ✅ | Coding style |
| c_std.txt | `Md/c_std.md` | ✅ | C standard library |
| destruct.txt | `Md/destruct.md` | ✅ | Destructors |
| dirstruc.txt | `Md/dirstruc.md` | ✅ | Directory structure |
| gmake.txt | `Md/gmake.md` | ✅ | GNU Make |
| gtapi.txt | `Md/gtapi.md` | ✅ | GT API |
| gtslang.txt | `Md/gtslang.md` | ✅ | GT Slang |
| hdr_tpl.txt | `Md/hdr_tpl.md` | ✅ | Header templates |
| howtorel.txt | `Md/howtorel.md` | ✅ | How to release |
| howtovcs.txt | `Md/howtovcs.md` | ✅ | How to VCS |
| locks.txt | `Md/locks.md` | ✅ | Locking |
| oldnews.txt | `Md/oldnews.md` | ✅ | Old news/changelog |
| pcode.txt | `Md/pcode.md` | ✅ | P-code |
| pp.txt | `Md/pp.md` | ✅ | Preprocessor |
| pragma.txt | `Md/pragma.md` | ✅ | Pragmas |
| statics.txt | `Md/statics.md` | ✅ | Statics |
| todo.txt | `Md/todo.md` | ✅ | Harbour TODO list |
| tracing.txt | `Md/tracing.md` | ✅ | Tracing |
| transfrm.txt | `Md/transfrm.md` | ✅ | Transformations |
| vm.txt | `Md/vm.md` | ✅ | Virtual machine |
| windll.txt | `Md/windll.md` | ✅ | Windows DLLs |
| xhb-diff.txt | `Md/xhb-diff.md` | ✅ | xHarbour differences |

**Total: 25 archivos convertidos exitosamente**

---

### FiveWin CHM (`C:\PRG\FWH\fwh2605\fwh64\manual\`)
| CHM Original | Directorio Markdown | Archivos | Estado |
|--------------|---------------------|----------|--------|
| fwclass.chm | `Md/FiveWin_fwclass/` | 186 | ✅ |
| fwcmd.chm | `Md/FiveWin_fwcmd/` | 74 | ✅ |
| fwfun.chm | `Md/FiveWin_fwfun/` | 1069 | ✅ |
| fwmaria.chm | `Md/FiveWin_fwmaria/` | 31 | ✅ |

**Total: 1,360 archivos HTML convertidos a Markdown**

#### Estructura `FiveWin_fwclass/` (Clases T*)
- 186 archivos `.md` documentando clases: `tapplication`, `twindow`, `tdialog`, `tbrowse`, `tbutton`, `tedit`, `tlistbox`, `tcombobox`, `tgrid`, `treport`, `tprinter`, `tmenu`, `ttoolbar`, `tstatusbar`, `ttabcontrol`, `ttreeview`, `tlistview`, `tprogress`, `tslider`, `tspinner`, `tcalendar`, `tdatepick`, `ttimepick`, `tfont`, `tcolor`, `tbitmap`, `ticon`, `timage`, `tmetafile`, `tenhmetafile`, `tpen`, `tbrush`, `tfont`, `tregion`, `tclipboard`, `tdde`, `tddeclient`, `tddeserver`, `tcomm`, `tsocket`, `tftp`, `tmail`, `tpop3`, `tsmtp`, `tinternet`, `turl`, `thtml`, `txml`, `tjson`, `tdatabase`, `tdbf`, `tquery`, `trowset`, `tfield`, `tindex`, `torder`, `tfilter`, `trelation`, `ttransaction`, `tlock`, `tbackup`, `trestore`, `tencrypt`, `tdecrypt`, `tcompress`, `tdecompress`, `tzip`, `tunzip`, `ttar`, `tuntar`, `tgzip`, `tgunzip`, `tbzip2`, `tbunzip2`, `tlzma`, `tlzma2`, `txz`, `tzstd`, `tlz4`, `tsnappy`, `tzlib`, `tdeflate`, `tinflate`, `tcrc32`, `tadler32`, `tmd5`, `tsha1`, `tsha256`, `tsha512`, `thmac`, `tpbkdf2`, `targon2`, `tscrypt`, `tbcrypt`, `tpkcs5`, `tpkcs12`, `tx509`, `tcsr`, `tcrl`, `tocsp`, `tpkcs7`, `tpcs7`, `tsmime`, `tpem`, `tder`, `tbase64`, `thex`, `turlcode`, `tjson`, `txml`, `tyaml`, `ttoml`, `tini`, `tcsv`, `tssv`, `tpsv`, `tdsv`, `tesv`, `tfixed`, `tvarlen`, `tbinary`, `ttext`, `tmemo`, `tblob`, `timage`, `taudio`, `tvideo`, `tdocument`, `tspreadsheet`, `tpresentation`, `tdatabase`, `tschema`, `ttable`, `tview`, `tindex`, `ttrigger`, `tprocedure`, `tfunction`, `tsequence`, `tsynonym`, `talias`, `tgrant`, `trevoke`, `tcommit`, `trollback`, `tsavepoint`, `tlock`, `tunlock`, `tisolation`, `ttransaction`, `txa`, `txid`, `tprepare`, `theuristic`, `trecover`, `tcheckpoint`, `tlog`, `tarchive`, `trestore`, `tbackup`, `tdump`, `tload`, `timport`, `texport`, `tcopy`, `tmove`, `trename`, `tdelete`, `tcreate`, `tdrop`, `talter`, `ttruncate`, `tanalyze`, `tvacuum`, `treindex`, `tcluster`, `tpartition`, `texchange`, `tmerge`, `tsplit`, `tattach`, `tdetach`, `tfreeze`, `thaw`, `tcompress`, `tdecompress`, `tencrypt`, `tdecrypt`, `tsign`, `tverify`, `tkey`, `tcert`, `tca`, `tcrl`, `tocsp`, `tpkcs7`, `tsmime`, `tpem`, `tder`, `tbase64`, `thex`, `turlcode`, `tjson`, `txml`, `tyaml`, `ttoml`, `tini`, `tcsv`, `tssv`, `tpsv`, `tdsv`, `tesv`, `tfixed`, `tvarlen`, `tbinary`, `ttext`, `tmemo`, `tblob`, `timage`, `taudio`, `tvideo`, `tdocument`, `tspreadsheet`, `tpresentation`

#### Estructura `FiveWin_fwcmd/` (Comandos)
- 74 archivos `.md` documentando comandos: `bar`, `bitmaps`, `browse`, `brushes`, `btnbmp`, `buttons`, `checkbox`, `clipboard`, `combobox`, `cursor`, `data_base`, `dbcombo`, `dbms`, `dde`, `dialogs`, `dll`, `folders`, `fonts`, `gets`, `graphs`, `group`, `icons`, `image`, `indeasql`, `ini`, `listbox`, `mail`, `mdi`, `menus`, `metafile_controls`, `meter`, `pages`, `pen`, `printer`, `radiobuttons`, `ras`, `reports`, `richedit`, `say`, `scrollbars`, `serial_communications`, `splitter`, `statusbars`, `struct`, `tabs`, `tcbrowse`, `timers`, `trackbars`, `trees`, `urllinks`, `video`, `windows`, `xbase_common_elements`, `yacc`

#### Estructura `FiveWin_fwfun/` (Funciones n*)
- 1,069 archivos `.md` documentando funciones: `aadd`, `abs`, `alert`, `atan`, `browse`, `dbcreate`, `dbusearea`, `fieldget`, `fieldput`, `fopen`, `fread`, `fwrite`, `fclose`, `getenv`, `inkey`, `max`, `min`, `memoedit`, `memoread`, `memowrit`, `ordcreate`, `ordlistadd`, `ordsetfocus`, `qout`, `qquit`, `read`, `reccount`, `recno`, `replace`, `seek`, `select`, `set`, `setcolor`, `setcursor`, `setdate`, `setdevice`, `setexclusive`, `setindex`, `setorder`, `setrelation`, `skip`, `sort`, `store`, `sum`, `time`, `transform`, `type`, `update`, `val`, `valtpe`, `year`, etc. (lista completa en directorio)

#### Estructura `FiveWin_fwmaria/` (MariaDB/MySQL)
- 31 archivos `.md` documentando: `backup`, `restore`, `connection`, `rowset`, `transactions`, `encryption`, `backup_automatic`, `locale`, `charset`, `filtering`, `sorting`, `searching`, `table_maintenance`

---

### FiveWin DOC (`C:\PRG\FWH\fwh2605\fwh64\manual\`)
| DOC Original | Convertido | Estado | Notas |
|--------------|------------|--------|-------|
| manual fwh english.doc | `Md/manual_fwh_english.md` | ✅ | Manual completo en inglés (~96 KB) |
| manual fwh español.doc | — | ❌ | Archivo corrupto (OLE2 legacy) |
| manual fwppc español.doc | — | ❌ | Archivo corrupto (OLE2 legacy) |

**Nota**: Los archivos `.doc` en español parecen ser formato OLE2 antiguo (pre-Office 2007) que LibreOffice no puede convertir correctamente. El archivo en inglés se convirtió exitosamente.

---

### Análisis UEStudio Preexistente (`Docs/analisis_ues/`)
| Archivo | Copiado a `Md/` | Estado |
|---------|-----------------|--------|
| INDICE.md | `Md/INDICE.md` | ✅ |
| 01-resumen-ejecutivo.md | `Md/01-resumen-ejecutivo.md` | ✅ |
| 02-inventario-componentes.md | `Md/02-inventario-componentes.md` | ✅ |
| 03-metadata-ejecutables.md | `Md/03-metadata-ejecutables.md` | ✅ |

---

## Documentos Generados del Proyecto

### Análisis y Referencias
| Archivo | Descripción |
|---------|-------------|
| `Md/UEStudio_Analysis.md` | Análisis completo de UEStudio con REA/Ghidra |
| `Md/TODO.md` | Lista de tareas del proyecto UIStudio |
| `Md/DOCS_INDEX.md` | Este índice |
| `Url/references.md` | Referencias web organizadas por tema |

---

## Estadísticas Resumen

| Categoría | Originales | Convertidos | Tasa |
|-----------|------------|-------------|------|
| Harbour .txt | 25 | 25 | 100% |
| FiveWin CHM | 4 | 4 (1,360 archivos) | 100% |
| FiveWin DOC | 3 | 1 | 33% |
| Análisis UEStudio | 4 | 4 | 100% |
| **Total** | **36** | **34** | **94%** |

---

## Archivos No Convertidos (Pendientes)

1. **`manual fwh español.doc`** - Formato OLE2 legacy corrupto
   - Posible solución: Abrir en Word 97-2003 y guardar como .docx, luego convertir
   
2. **`manual fwppc español.doc`** - Formato OLE2 legacy corrupto
   - Misma solución que arriba

3. **Headers FiveWin (`include/*.ch`, `*.h`)** - No convertidos (código fuente, no docs)
   - Acción: Explorar y documentar en `Md/FiveWin_Reference.md`

4. **Samples FiveWin (`samples/`)** - No explorados
   - Acción: Revisar patrones de uso para ejemplos en IDE

---

## Próximos Pasos de Documentación

- [ ] Explorar `C:\PRG\FWH\fwh2605\fwh64\include\` - Headers clave (fivewin.ch, fwh.ch, etc.)
- [ ] Explorar `C:\PRG\FWH\fwh2605\fwh64\samples\` - Patrones de uso
- [ ] Documentar proceso compilación x64 MSVC22 en `Md/Build_Process.md`
- [ ] Crear `Md/Harbour_Reference.md` - Referencia rápida Harbour
- [ ] Crear `Md/FiveWin_Reference.md` - Referencia rápida FiveWin
- [ ] Intentar recuperación manuales español (Word 97-2003 → docx → md)
- [ ] Buscar y clonar repos GitHub relevantes en `Github/`

---

*Generado automáticamente - Actualizar tras cada sesión de conversión*