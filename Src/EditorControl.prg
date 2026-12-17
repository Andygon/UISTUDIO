// UIStudio IDE - EditorControl
// Wrapper alrededor de TScintilla (FiveWin) para edici??n de c??digo con tabs

#include <hbclass.ch>
#include "hbide.ch"
#include "fivewin.ch"
#include "scintilla_wrap.ch"

CLASS EditorControl FROM TControl
   
   // Scintilla control
   DATA oScintilla        // TScintilla instance
   DATA hLib              // Handle a SciLexer64.dll
   DATA hLexLib           // Handle a Lexilla64.dll
   
   // Archivo actual
   DATA cFileName         // Ruta completa al archivo
   DATA cFileTitle        // Solo nombre del archivo
   DATA lModified         // .T. si hay cambios sin guardar
   DATA lReadOnly         // .T. si solo lectura
   DATA cEncoding         // "UTF-8", "ANSI", etc.
   DATA nEOLMode          // SC_EOL_CRLF, SC_EOL_LF, SC_EOL_CR
   
   // Estado del editor
   DATA nLastLine         // ??ltima l??nea conocida (para line numbers)
   DATA aBreakpoints      // Array de l??neas con breakpoint { nLine, ... }
   DATA aBookmarks        // Array de bookmarks { nLine, ... }
   DATA lAutoCompleteActive
   
   // Callbacks
   DATA bOnModified
   DATA bOnSave
   DATA bOnClose
   
   //----------------------------------------------------------------------------//
   // Constructor
   //----------------------------------------------------------------------------//
   
   METHOD New( oParent ) 
   
   // Configuraci??n y ciclo de vida
   METHOD Configure( oAppStateParam )
   METHOD SetupScintilla()
   
   // Archivo
   METHOD OpenFile( cFileName )
   METHOD Save()
   METHOD SaveAs()
   METHOD GetText()
   METHOD IsModified()
   METHOD DetectEncoding( cFileName )
   METHOD DetectEOL( cContent )
   
   // Edici??n b??sica
   METHOD Undo()
   METHOD Redo()
   METHOD Cut()
   METHOD Copy()
   METHOD Paste()
   METHOD Clear()
   METHOD SelectAll()
   
   // Find/Replace
   METHOD ShowFindDialog()
   METHOD ShowReplaceDialog()
   METHOD FindText( cText, lForward )
   METHOD FindNext()
   METHOD FindPrev()
   METHOD ShowGoToLineDialog()
   METHOD GoToLine( nLine )
   
   // Auto-complete y Call Tips
   METHOD TriggerAutoComplete()
   METHOD GetAutoCompleteList()
   
   // Breakpoints y Bookmarks
   METHOD ToggleBreakpoint()
   METHOD ToggleBookmark()
   METHOD NextBookmark()
   
   // Comentarios
   METHOD ToggleComment()
   
   // Info del cursor
   METHOD GetCurrentLine()
   METHOD GetCurrentColumn()
   METHOD GetEncoding()
   METHOD GetEOLMode()
   
   // Keywords
   METHOD GetHarbourKeywords()
   METHOD GetFiveWinCommands()
   METHOD GetFiveWinClasses()
   METHOD GetPreprocessorKeywords()
   METHOD GetOperatorKeywords()
   
   // Eventos Scintilla (FiveWin TScintilla events)
   METHOD OnUpdateUI()
   METHOD OnKeyDown( nKey, nFlags )
   METHOD OnMarginClick( nMargin, nPos )
   METHOD OnESC()
   METHOD OnDropFiles( nRow, nCol, uDropInfo )
   
   // Resize
   METHOD OnResize()
   
   // Status bar
   METHOD UpdateStatusBar()
   
   // Focus
   METHOD SetFocus()
   
   // Tab title
    METHOD GetTabTitle()

// Di??logo personalizado para entrada de texto
ENDCLASS


//----------------------------------------------------------------------------//
 // Constructor
 //----------------------------------------------------------------------------//

 METHOD New( oParent ) CLASS EditorControl
    ::cFileName  := ""
    ::cFileTitle := "Untitled.prg"
    ::lModified  := .F.
    ::lReadOnly  := .F.
    ::cEncoding  := "UTF-8"
    ::nEOLMode   := SC_EOL_CRLF
    ::aBreakpoints := {}
    ::aBookmarks := {}
    ::lAutoCompleteActive := .F.
    
    // Control contenedor
    ::nStyle := nOR( WS_CHILD, WS_VISIBLE, WS_TABSTOP, WS_CLIPCHILDREN )
    ::oWnd := oParent
    
 RETURN Self

 //----------------------------------------------------------------------------//
 // Configurar Scintilla (llamar despu??s de Create)
 //----------------------------------------------------------------------------//

 METHOD Configure( oAppStateParam ) CLASS EditorControl
    LOCAL cScintillaDLL := GetAppState():GetScintillaDLL()
    LOCAL cLexerDLL
    
    // Determinar DLLs
    IF !Empty( cScintillaDLL ) .and. File( cScintillaDLL )
       ::hLib := LoadLibrary( cScintillaDLL )
       IF Empty( ::hLib )
          ::hLib := LoadLibrary( "SciLexer64.dll" )  // PATH fallback
       ENDIF
       
       // Lexilla suele estar en el mismo directorio
       cLexerDLL := Left( cScintillaDLL, RAt( "\", cScintillaDLL ) ) + "Lexilla64.dll"
       IF File( cLexerDLL )
          ::hLexLib := LoadLibrary( cLexerDLL )
       ENDIF
    ELSE
       // Fallback: buscar en PATH o directorio de la app
       ::hLib := LoadLibrary( "SciLexer64.dll" )
       ::hLexLib := LoadLibrary( "Lexilla64.dll" )
    ENDIF
    
    IF Empty( ::hLib )
       // Fallback a RichEdit si no hay Scintilla
       MsgInfo( "SciLexer64.dll no encontrada. Usando RichEdit fallback.", "UIStudio" )
       RETURN .F.
    ENDIF
    
    // Crear control TScintilla (wrapper FiveWin)
    ::oScintilla := TScintilla():New( 0, 0, 100, 100, ::oParent )
    
    IF Empty( ::oScintilla ) .or. Empty( ::oScintilla:hWnd )
       RETURN .F.
    ENDIF
    
    ::oScintilla:Activate()
    ::SetupScintilla()
    
   ENDIF
    
    // Eventos - usando propiedades de eventos FiveWin TScintilla correctas
    // bModified - para detectar modificaciones
    ::oScintilla:bModified := { || ::OnUpdateUI() }
    
    // bKeyDown - para teclas presionadas
    ::oScintilla:bKeyDown := { |nKey, nFlags| ::OnKeyDown( nKey, nFlags ) }
    
    // bViews - para cambios de vista
    ::oScintilla:bViews := { |nOp| ::OnUpdateUI() }
    
    // bTxtMarg - para clicks en margen (reemplaza bMarginClick)
    ::oScintilla:bTxtMarg := { |nMargin, nPos| ::OnMarginClick( nMargin, nPos ) }
    
    // bDropFiles - para arrastrar y soltar archivos
    ::oScintilla:bDropFiles := { |nRow, nCol, uDropInfo| ::OnDropFiles( nRow, nCol, uDropInfo ) }
    
    // bESC - para tecla Escape
    ::oScintilla:bESC := { || ::OnESC() }
    
   ENDIF
    
    RETURN .T.

//----------------------------------------------------------------------------//
// Configuraci??n completa de Scintilla
//----------------------------------------------------------------------------//

 METHOD SetupScintilla() CLASS EditorControl
    LOCAL oSci := ::oScintilla
    
   ENDIF
    
    IF Empty( oSci )
       RETURN .F.
   ENDIF
    
   ENDIF
    
    // Cargar lexer Harbour/xBase (FiveWin define SCLEX_FWH = 517)
    oSci:Send( SCI_SETLEXER, SCLEX_FWH )
    
   ENDIF
    
    oSci:Send( SCI_SETCODEPAGE, SC_CP_UTF8 )
    
   ENDIF
    
    // Keywords sets (0=primary, 1=secondary, 2=doc comment, etc.)
    oSci:Send( SCI_SETKEYWORDS, 0, ::GetHarbourKeywords() )
    oSci:Send( SCI_SETKEYWORDS, 1, ::GetFiveWinCommands() )
    oSci:Send( SCI_SETKEYWORDS, 2, ::GetFiveWinClasses() )
    oSci:Send( SCI_SETKEYWORDS, 3, ::GetPreprocessorKeywords() )
    oSci:Send( SCI_SETKEYWORDS, 4, ::GetOperatorKeywords() )
    
    // Estilo por defecto
    oSci:StyleSet( STYLE_DEFAULT, HBIDE_CLR_EDITOR_FG, HBIDE_CLR_EDITOR_BG, HBIDE_EDITOR_FONT_SIZE, HBIDE_EDITOR_FONT_NAME )
    oSci:StyleSet( STYLE_LINENUMBER, HBIDE_CLR_LINE_NUM_FG, HBIDE_CLR_LINE_NUM_BG, HBIDE_EDITOR_FONT_SIZE, HBIDE_EDITOR_FONT_NAME )
    oSci:StyleSet( STYLE_BRACELIGHT, RGB(255,255,0), RGB(0,0,128), , , .T. )
    oSci:StyleSet( STYLE_BRACEBAD, RGB(255,0,0), RGB(255,255,0), , , .T. )
    oSci:StyleSet( STYLE_INDENTGUIDE, RGB(80,80,80), HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( STYLE_CALLTIP, RGB(255,255,200), RGB(60,60,60), 9, "Consolas" )
    
    // Estilos Harbour/FWH (SCLEX_FWH styles - ver scilexer.h)
    oSci:StyleSet( 0, HBIDE_CLR_IDENTIFIER, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 1, HBIDE_CLR_COMMENT, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 2, HBIDE_CLR_COMMENT, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 3, HBIDE_CLR_COMMENT, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 4, HBIDE_CLR_NUMBER, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 5, HBIDE_CLR_STRING, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 6, HBIDE_CLR_STRING, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 7, HBIDE_CLR_KEYWORD, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 8, HBIDE_CLR_COMMAND, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 9, HBIDE_CLR_CLASS, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 10, HBIDE_CLR_FUNCTION, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 11, HBIDE_CLR_OPERATOR, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 12, HBIDE_CLR_IDENTIFIER, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 13, HBIDE_CLR_PREPROCESSOR, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 14, HBIDE_CLR_STRING, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 15, HBIDE_CLR_STRING, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 16, HBIDE_CLR_PREPROCESSOR, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 17, HBIDE_CLR_COMMENT, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 18, HBIDE_CLR_COMMAND, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 19, HBIDE_CLR_KEYWORD, HBIDE_CLR_EDITOR_BG, , , .T. )
    oSci:StyleSet( 20, HBIDE_CLR_CLASS, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 21, HBIDE_CLR_PREPROCESSOR, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 22, HBIDE_CLR_NUMBER, HBIDE_CLR_EDITOR_BG )
    oSci:StyleSet( 23, HBIDE_CLR_STRING, HBIDE_CLR_EDITOR_BG )
    
    // Margins
    // Margin 0: unused
    // Margin 1: Line numbers
    oSci:Send( SCI_SETMARGINTYPEN, 1, SC_MARGIN_NUMBER )
    oSci:Send( SCI_SETMARGINWIDTHN, 1, 40 )
    oSci:Send( SCI_SETMARGINSENSITIVEN, 1, .F. )
    
    // Margin 2: Folding symbols
    oSci:Send( SCI_SETMARGINTYPEN, 2, SC_MARGIN_SYMBOL )
    oSci:Send( SCI_SETMARGINWIDTHN, 2, 16 )
    oSci:Send( SCI_SETMARGINMASKN, 2, SC_MASK_FOLDERS )
    oSci:Send( SCI_SETMARGINSENSITIVEN, 2, .T. )
    oSci:Send( SCI_SETMARGINCURSORN, 2, SC_CURSORARROW )
    
    // Margin 3: Breakpoints/Bookmarks
    oSci:Send( SCI_SETMARGINTYPEN, 3, SC_MARGIN_SYMBOL )
    oSci:Send( SCI_SETMARGINWIDTHN, 3, 16 )
    oSci:Send( SCI_SETMARGINMASKN, 3, 0x00000003 )  // Marker 0 and 1
    oSci:Send( SCI_SETMARGINSENSITIVEN, 3, .T. )
    
    // Marker definitions
    // Marker 0: Breakpoint (red circle)
    oSci:Send( SCI_MARKERDEFINE, 0, SC_MARK_CIRCLE )
    oSci:Send( SCI_MARKERSETFORE, 0, RGB(255,255,255) )
    oSci:Send( SCI_MARKERSETBACK, 0, RGB(255,0,0) )
    
    // Marker 1: Bookmark (blue flag)
    oSci:Send( SCI_MARKERDEFINE, 1, SC_MARK_BOOKMARK )
    oSci:Send( SCI_MARKERSETFORE, 1, RGB(255,255,255) )
    oSci:Send( SCI_MARKERSETBACK, 1, RGB(0,0,255) )
    
    // Marker 2: Current line (arrow)
    oSci:Send( SCI_MARKERDEFINE, 2, SC_MARK_ARROW )
    oSci:Send( SCI_MARKERSETFORE, 2, RGB(0,0,0) )
    oSci:Send( SCI_MARKERSETBACK, 2, RGB(255,255,0) )
    
    // Folding
    oSci:Send( SCI_SETAUTOMATICFOLD, nOr( SC_AUTOMATICFOLD_SHOW, SC_AUTOMATICFOLD_CLICK ) )
    oSci:Send( SCI_SETFOLDFLAGS, nOr( SC_FOLDFLAG_LINEBEFORE_EXPANDED, SC_FOLDFLAG_LINEBEFORE_CONTRACTED ) )
    
    // Margen para folding
    oSci:Send( SCI_SETMARGINWIDTHN, 2, 16 )
    
    // Line numbers
    oSci:Send( SCI_SETMARGINWIDTHN, 1, 40 )
    
    // Caret
    oSci:Send( SCI_SETCARETWIDTH, 2 )
    oSci:Send( SCI_SETCARETLINEVISIBLE, 1 )
    oSci:Send( SCI_SETCARETLINEBACK, HBIDE_CLR_CARET_LINE_BG )
    oSci:Send( SCI_SETCARETLINEBACKALPHA, 50 )
    
    // Selection
    oSci:Send( SCI_SETSELFORE, 1, HBIDE_CLR_SELECTION_FG )
    oSci:Send( SCI_SETSELBACK, 1, HBIDE_CLR_SELECTION_BG )
    oSci:Send( SCI_SETSELALPHA, 80 )
    
    // Indentation
    oSci:Send( SCI_SETINDENT, 4 )
    oSci:Send( SCI_SETUSETABS, .F. )
    oSci:Send( SCI_SETTABWIDTH, 4 )
    oSci:Send( SCI_SETINDENTATIONGUIDES, SC_IV_LOOKBOTH )
    
    // Whitespace
    oSci:Send( SCI_SETVIEWWS, SCWS_INVISIBLE )
    oSci:Send( SCI_SETWHITESPACESIZE, 2 )
    oSci:Send( SCI_SETWHITESPACEFORE, 1, RGB(80,80,80) )
    oSci:Send( SCI_SETWHITESPACEBACK, 1, HBIDE_CLR_EDITOR_BG )
    
    // EOL
    oSci:Send( SCI_SETEOLMODE, ::nEOLMode )
    oSci:Send( SCI_SETVIEWEOL, .F. )
    
    // Auto-completion
    oSci:Send( SCI_AUTOCSETIGNORECASE, 1 )
    oSci:Send( SCI_AUTOCSETFILLUPS, "(" )
    oSci:Send( SCI_AUTOCSETDROPRESTOFWORD, 1 )
    oSci:Send( SCI_AUTOCSETCHOOSESINGLE, 1 )
    oSci:Send( SCI_AUTOCSETMAXWIDTH, 300 )
    oSci:Send( SCI_AUTOCSETMAXHEIGHT, 10 )
    
    // Call tips
    oSci:Send( SCI_CALLTIPSETPOSITION, .T. )
    oSci:Send( SCI_CALLTIPUSESTYLE, 1 )
    
    // Caret
    oSci:Send( SCI_SETCARETSTICKY, SC_CARETSTICKY_OFF )
    
    // Mouse
    oSci:Send( SCI_SETMOUSEDWELLTIME, 400 )
    
    // Edge line (column guide)
    oSci:Send( SCI_SETEDGECOLUMN, 120 )
    oSci:Send( SCI_SETEDGEMODE, EDGE_LINE )
    oSci:Send( SCI_SETEDGECOLOUR, RGB(60,60,60) )
    
    // Set focus
    oSci:Send( SCI_GRABFOCUS, 0, 0 )
    
 RETURN .T.

 //----------------------------------------------------------------------------//
 // Keywords para Harbour/xBase
 //----------------------------------------------------------------------------//

 METHOD GetHarbourKeywords() CLASS EditorControl
 RETURN ;
    "function procedure method class endclass return " + ;
    "if else elseif endif do while for next enddo " + ;
    "switch case default endswitch begin sequence end " + ;
    "try catch finally endtry throw " + ;
    "local static public private global memvar field " + ;
    "array define include undef ifdef ifndef endif " + ;
    "translate command xcommand xtranslate " + ;
    "and or not .and. .or. .not. .t. .f. " + ;
    "in exactly like between is " + ;
    "new create destroy init " + ;
    "self super :: : " + ;
    "continue loop exit break " + ;
    "default export external shared " + ;
    "with object endwith " + ;
    "for each in endfor " + ;
    "enum endenum " + ;
    "interface endinterface " + ;
    "property event virtual hidden protected visible " + ;
    "operator "

 METHOD GetFiveWinCommands() CLASS EditorControl
 RETURN ;
    "define window dialog form menu menubar toolbar statusbar " + ;
    "button checkbox radiobutton edit combo listbox " + ;
    "tab page group split progress slider " + ;
    "browse column report printer " + ;
    "font color bitmap icon image " + ;
    "message say alert stop " + ;
    "activate deactivate show hide " + ;
    "on init size paint close " + ;
    "action when valid range " + ;
    "set color font focus " + ;
    "get say " + ;
    "use close append delete recall pack zap " + ;
    "index order seek goto top bottom skip " + ;
    "lock unlock rlock runlock " + ;
    "commit rollback " + ;
    "relation set relation " + ;
    "filter scope " + ;
    "create index " + ;
    "copy to import from " + ;
    "total sum average count " + ;
    "report " + ;
    "print preview " + ;
    "menu item popup separator " + ;
    "button bar " + ;
    "define bitmap " + ;
    "resource "

 METHOD GetFiveWinClasses() CLASS EditorControl
 RETURN ;
    "TApplication TWindow TDialog TForm TMDIFrame TMDIChild " + ;
    "TButton TCheckBox TRadioButton TEdit TComboBox TListBox " + ;
    "TTreeView TListView TTabControl TTabPage TProgressBar " + ;
    "TTrackBar TScrollBar TSpinner TStatic TGroupBox " + ;
    "TBrowse TBrowseDB TColumn " + ;
    "TReport TPrinter " + ;
    "TMenu TMenuItem TPopupMenu TToolBar TStatusBar " + ;
    "TImageList TIcon TBitmap TFont TColor " + ;
    "TDatePicker TTimePicker TCalendar " + ;
    "TToolTip TSplitter TRebar TMsgBar TUrlLink " + ;
    "TWebBrowser TWebView2 " + ;
    "TDatabase TQuery TRowSet TField " + ;
    "TReport TPrinter " + ;
    "TGraph TChart " + ;
    "TPrintPreview TPageSetup " + ;
    "TFTPClient TPOP3 TSMTP TSocket " + ;
    "THTTPClient TWebClient TWebServer " + ;
    "TMediaPlayer TAnimation TSound " + ;
    "TVideo " + ;
    "TRegistry TINI TZipFile " + ;
    "TBackup TRestore " + ;
    "TMemoEdit TRichEdit " + ;
    "TNavigator TObjInspector "

 METHOD GetPreprocessorKeywords() CLASS EditorControl
 RETURN ;
    "#define #undef #ifdef #ifndef #if #else #elif #endif " + ;
    "#include #pragma #xcommand #xtranslate #translate #command " + ;
    "#error #warning #stdout #define #undef"

 METHOD GetOperatorKeywords() CLASS EditorControl
 RETURN ;
    "= == != <> < > <= >= " + ;
    "+ - * / % ++ -- " + ;
    ".and. .or. .not. " + ;
    "<< >> ^ ~ " + ;
    "+= -= *= /= %= ^= <<= >>= " + ;
    "-> . : :: "

 //----------------------------------------------------------------------------//
 // Abrir/Guardar archivos
 //----------------------------------------------------------------------------//

 METHOD OpenFile( cFileName ) CLASS EditorControl
    LOCAL cContent
    
   ENDIF
    
    IF !File( cFileName )
       RETURN .F.
   ENDIF
   
   ::cFileName := cFileName
   ::cFileTitle := GetFileName( cFileName )
   ::lModified := .F.
   
   // Detectar encoding
   ::DetectEncoding( cFileName )
   
   ENDIF
   
   // Leer contenido
   cContent := MemoRead( cFileName )
   
   ENDIF
   
   // Detectar EOL
   ::DetectEOL( cContent )
   
   ENDIF
   
   // Establecer texto
   ::oScintilla:Send( SCI_SETTEXT, 0, cContent )
   
   ENDIF
   
   ::oScintilla:Send( SCI_SETSAVEPOINT )
   ::lModified := .F.
   
   // Agregar a MRU
   GetAppState():AddMRUFile( cFileName )
   
 RETURN .T.

 METHOD DetectEncoding( cFileName ) CLASS EditorControl
    LOCAL hFile := FOpen( cFileName, FO_READ )
    LOCAL cBOM := Space( 4 )
    LOCAL nRead
    
    IF hFile > 0
       nRead := FRead( hFile, @cBOM, 4 )
       FClose( hFile )
       
       // UTF-8 BOM: EF BB BF
       IF Left( cBOM, 3 ) == Chr(239) + Chr(187) + Chr(191)
          ::cEncoding := "UTF-8"
          ::lBom := .T.
          ::oScintilla:Send( SCI_SETCODEPAGE, SC_CP_UTF8 )
       // UTF-16 LE BOM: FF FE
       ELSEIF Left( cBOM, 2 ) == Chr(255) + Chr(254)
          ::cEncoding := "UTF-16LE"
          ::lBom := .T.
       // UTF-16 BE BOM: FE FF
       ELSEIF Left( cBOM, 2 ) == Chr(254) + Chr(255)
          ::cEncoding := "UTF-16BE"
          ::lBom := .T.
       ELSE
          // Heur??stica: intentar UTF-8, fallback a ANSI
          ::cEncoding := "UTF-8"
          ::lBom := .F.
          ::oScintilla:Send( SCI_SETCODEPAGE, SC_CP_UTF8 )
       ENDIF
   ENDIF
 RETURN NIL

 METHOD DetectEOL( cContent ) CLASS EditorControl
    IF At( Chr(13) + Chr(10), cContent ) > 0
       ::nEOLMode := SC_EOL_CRLF
    ELSEIF At( Chr(10), cContent ) > 0
       ::nEOLMode := SC_EOL_LF
    ELSEIF At( Chr(13), cContent ) > 0
       ::nEOLMode := SC_EOL_CR
    ELSE
       ::nEOLMode := SC_EOL_CRLF
    ENDIF
    ::oScintilla:Send( SCI_SETEOLMODE, ::nEOLMode )
 RETURN NIL

 METHOD Save() CLASS EditorControl
    LOCAL cContent, hFile, lSuccess := .F.
    
    IF Empty( ::cFileName )
       RETURN ::SaveAs()
   ENDIF
   
   cContent := ::GetText()
   
   // Escribir con encoding
   hFile := FCreate( ::cFileName, FC_NORMAL )
   IF hFile > 0
      // Escribir BOM si corresponde
      IF ::cEncoding == "UTF-8" .and. ::lBom
         FWrite( hFile, Chr(239) + Chr(187) + Chr(191) )
      ELSEIF ::cEncoding == "UTF-16LE" .and. ::lBom
         FWrite( hFile, Chr(255) + Chr(254) )
      ELSEIF ::cEncoding == "UTF-16BE" .and. ::lBom
         FWrite( hFile, Chr(254) + Chr(255) )
      ENDIF
      
      FWrite( hFile, cContent )
      FClose( hFile )
      lSuccess := .T.
   ENDIF
   
   IF lSuccess
      ::oScintilla:Send( SCI_SETSAVEPOINT )
      ::lModified := .F.
      ::oScintilla:Send( SCI_SETMODIFY, .F. )
      GetAppState():AddMRUFile( ::cFileName )
   ENDIF
   
 RETURN lSuccess

 METHOD SaveAs() CLASS EditorControl
    LOCAL cFile := cGetFile( "Harbour Files (*.prg,*.ch,*.hbp,*.uip)|*.prg;*.ch;*.hbp;*.uip|All Files (*.*)|*.*", "Save As" )
    
    IF !Empty( cFile )
       ::cFileName := cFile
       ::cFileTitle := GetFileName( cFile )
       RETURN ::Save()
   ENDIF
 RETURN .F.

 METHOD GetText() CLASS EditorControl
    LOCAL nLen := ::oScintilla:Send( SCI_GETTEXTLENGTH, 0, 0 )
    LOCAL cBuffer := Space( nLen + 1 )
    
    ::oScintilla:Send( SCI_GETTEXT, nLen + 1, @cBuffer )
 RETURN Left( cBuffer, nLen )

 METHOD IsModified() CLASS EditorControl
 RETURN ::oScintilla:Send( SCI_GETMODIFY, 0, 0 ) != 0 .or. ::lModified

 //----------------------------------------------------------------------------//
 // Edici??n b??sica
 //----------------------------------------------------------------------------//

 METHOD Undo() CLASS EditorControl
    ::oScintilla:Send( SCI_UNDO )
 RETURN NIL

 METHOD Redo() CLASS EditorControl
    ::oScintilla:Send( SCI_REDO )
 RETURN NIL

 METHOD Cut() CLASS EditorControl
    ::oScintilla:Send( SCI_CUT )
 RETURN NIL

 METHOD Copy() CLASS EditorControl
    ::oScintilla:Send( SCI_COPY )
 RETURN NIL

 METHOD Paste() CLASS EditorControl
    ::oScintilla:Send( SCI_PASTE )
 RETURN NIL

 METHOD Clear() CLASS EditorControl
    ::oScintilla:Send( SCI_CLEAR )
 RETURN NIL

 METHOD SelectAll() CLASS EditorControl
    ::oScintilla:Send( SCI_SELECTALL )
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Find/Replace
 //----------------------------------------------------------------------------//

 METHOD ShowFindDialog() CLASS EditorControl
    LOCAL cFind := ::oScintilla:GetSelText()
    LOCAL cReplace := ""
    
    IF Empty( cFind )
       cFind := ::cLastFind
   ENDIF
   
   // Usar di??logo personalizado en lugar de InputBox
   cFind := Self:InputDialog( "Buscar:", "Find", cFind )
   IF !Empty( cFind )
      ::cLastFind := cFind
      ::FindText( cFind, .T. )
   ENDIF
 RETURN NIL

 METHOD ShowReplaceDialog() CLASS EditorControl
    MsgInfo( "Reemplazar - Por implementar", HBIDE_NAME )
 RETURN NIL

 METHOD FindText( cText, lForward ) CLASS EditorControl
    LOCAL nFlags := 0
    LOCAL nPos
    
    IF !lForward
       nFlags := nFlags + SCFIND_WORDSTART
   ENDIF
   
   nPos := ::oScintilla:Send( SCI_FINDTEXT, nFlags, cText )
   IF nPos != -1
      ::oScintilla:Send( SCI_SETSEL, nPos, nPos + Len( cText ) )
      ::oScintilla:Send( SCI_SCROLLCARET )
   ELSE
      MsgInfo( "Texto no encontrado: " + cText, HBIDE_NAME )
   ENDIF
 RETURN NIL

 METHOD FindNext() CLASS EditorControl
    IF !Empty( ::cLastFind )
       ::FindText( ::cLastFind, .T. )
   ENDIF
 RETURN NIL

 METHOD FindPrev() CLASS EditorControl
    IF !Empty( ::cLastFind )
       ::FindText( ::cLastFind, .F. )
   ENDIF
 RETURN NIL

 METHOD ShowGoToLineDialog() CLASS EditorControl
    LOCAL nLine := Val( Self:InputDialog( "Ir a l??nea:", "Go to Line", Str(::GetCurrentLine()) ) )
    IF nLine > 0
       ::GoToLine( nLine )
   ENDIF
 RETURN NIL

 METHOD GoToLine( nLine ) CLASS EditorControl
    ::oScintilla:Send( SCI_GOTOLINE, nLine - 1 )
    ::oScintilla:Send( SCI_SCROLLCARET )
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Di??logo personalizado para entrada de texto (reemplaza InputBox)
 //----------------------------------------------------------------------------//

 METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl
LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
LOCAL oEdit := TEdit():New( 20, 20, 360, 24, oDialog )
LOCAL oBtnOK := TButton():New( 240, 60, 70, 30, "OK", oDialog, {|| oDialog:End( 1 ) } )
LOCAL oBtnCancel := TButton():New( 320, 60, 70, 30, "Cancel", oDialog, {|| oDialog:End( 0 ) } )
LOCAL oSay := TSay():New( 20, 0, cPrompt, oDialog )
LOCAL oResult := ""

   oEdit:VALUE := cDefault
   oBtnOK:DEFAULT := .T.
   oBtnCancel:CANCEL := .T.

   IF oDialog:Activate() == 1
      RETURN oEdit:VALUE
   ENDIF
   RETURN ""

METHOD TriggerAutoComplete() CLASS EditorControl
    LOCAL nPos := ::oScintilla:Send( SCI_GETCURRENTPOS )
    LOCAL nLine := ::oScintilla:Send( SCI_LINEFROMPOSITION, nPos )
    LOCAL nLineStart := ::oScintilla:Send( SCI_POSITIONFROMLINE, nLine )
    LOCAL cLine := ::oScintilla:GetLine( nLine + 1 )
    LOCAL nCol := nPos - nLineStart
    LOCAL cWord := ""
    LOCAL i
    
    // Extraer palabra actual
    FOR i := nCol TO 1 STEP -1
       IF SubStr( cLine, i, 1 ) $ " \t()[]{},;+-*/=<>!.and..or.^%~"
          EXIT
       ENDIF
       cWord := SubStr( cLine, i, 1 ) + cWord
   NEXT
   
   IF !Empty( cWord )
      ::oScintilla:Send( SCI_AUTOCSHOW, Len( cWord ), ::GetAutoCompleteList() )
      ::lAutoCompleteActive := .T.
   ENDIF
 RETURN NIL

 METHOD GetAutoCompleteList() CLASS EditorControl
    // Combinar keywords, funciones, clases, variables locales
 RETURN ::GetHarbourKeywords() + " " + ::GetFiveWinCommands() + " " + ::GetFiveWinClasses()

 //----------------------------------------------------------------------------//
 // Breakpoints y Bookmarks
 //----------------------------------------------------------------------------//

 METHOD ToggleBreakpoint() CLASS EditorControl
    LOCAL nLine := ::GetCurrentLine()
    LOCAL nPos := AScan( ::aBreakpoints, { |x| x == nLine } )
    
    IF nPos > 0
       ADel( ::aBreakpoints, nPos )
       ::oScintilla:Send( SCI_MARKERDELETE, nLine - 1, 0 )
   ELSE
       AAdd( ::aBreakpoints, nLine )
       ::oScintilla:Send( SCI_MARKERADD, nLine - 1, 0 )
   ENDIF
 RETURN NIL

 METHOD ToggleBookmark() CLASS EditorControl
    LOCAL nLine := ::GetCurrentLine()
    LOCAL nPos := AScan( ::aBookmarks, { |x| x == nLine } )
    
    IF nPos > 0
       ADel( ::aBookmarks, nPos )
       ::oScintilla:Send( SCI_MARKERDELETE, nLine - 1, 1 )
   ELSE
       AAdd( ::aBookmarks, nLine )
       ::oScintilla:Send( SCI_MARKERADD, nLine - 1, 1 )
   ENDIF
 RETURN NIL

 METHOD NextBookmark() CLASS EditorControl
    LOCAL nCurrent := ::GetCurrentLine()
    LOCAL nNext := 0
    LOCAL i
    
    FOR i := 1 TO Len( ::aBookmarks )
       IF ::aBookmarks[i] > nCurrent
          nNext := ::aBookmarks[i]
          EXIT
       ENDIF
   NEXT
   
    IF nNext == 0 .and. Len( ::aBookmarks ) > 0
       nNext := ::aBookmarks[1]
   ENDIF
   
    IF nNext > 0
       ::GoToLine( nNext )
   ENDIF
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Comentarios
 //----------------------------------------------------------------------------//

 METHOD ToggleComment() CLASS EditorControl
    LOCAL nLine := ::GetCurrentLine()
    LOCAL cLine := ::oScintilla:GetLine( nLine )
    LOCAL cTrimmed := LTrim( cLine )
    
    IF Left( cTrimmed, 2 ) == "//"
       // Descomentar
       cLine := Stuff( cLine, At( "//", cLine ), 2, "" )
   ELSE
       // Comentar
       cLine := "// " + cLine
   ENDIF
   
   ::oScintilla:Send( SCI_SETTARGETSTART, ::oScintilla:PositionFromLine( nLine - 1 ) )
   ::oScintilla:Send( SCI_SETTARGETEND, ::oScintilla:PositionFromLine( nLine ) )
   ::oScintilla:Send( SCI_REPLACETARGET, Len( cLine ), cLine )
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Info del cursor
 //----------------------------------------------------------------------------//

 METHOD GetCurrentLine() CLASS EditorControl
 RETURN ::oScintilla:Send( SCI_LINEFROMPOSITION, ::oScintilla:Send( SCI_GETCURRENTPOS ) ) + 1

 METHOD GetCurrentColumn() CLASS EditorControl
    LOCAL nPos := ::oScintilla:Send( SCI_GETCURRENTPOS )
    LOCAL nLineStart := ::oScintilla:Send( SCI_POSITIONFROMLINE, ::oScintilla:Send( SCI_LINEFROMPOSITION, nPos ) )
 RETURN nPos - nLineStart + 1

 METHOD GetEncoding() CLASS EditorControl
 RETURN ::cEncoding

 METHOD GetEOLMode() CLASS EditorControl
    DO CASE
       CASE ::nEOLMode == SC_EOL_CRLF; RETURN "CRLF"
       CASE ::nEOLMode == SC_EOL_LF;   RETURN "LF"
       CASE ::nEOLMode == SC_EOL_CR;   RETURN "CR"
       OTHERWISE
          RETURN "CRLF"
   ENDCASE
 RETURN "CRLF"

 //----------------------------------------------------------------------------//
 // Eventos Scintilla
 //----------------------------------------------------------------------------//

 METHOD OnCharAdded( nChar ) CLASS EditorControl
    // Trigger auto-complete en '.', '(', ':', '>'
    IF nChar == Asc( "." ) .or. nChar == Asc( "(" ) .or. ;
       nChar == Asc( ":" ) .or. nChar == Asc( ">" )
       ::TriggerAutoComplete()
   ENDIF
   
   // Auto-closing brackets
   DO CASE
      CASE nChar == Asc( "(" )
         ::oScintilla:Send( SCI_REPLACESEL, 0, ")" )
         ::oScintilla:Send( SCI_CHARLEFT )
      CASE nChar == Asc( "[" )
         ::oScintilla:Send( SCI_REPLACESEL, 0, "]" )
         ::oScintilla:Send( SCI_CHARLEFT )
      CASE nChar == Asc( "{" )
         ::oScintilla:Send( SCI_REPLACESEL, 0, "}" )
         ::oScintilla:Send( SCI_CHARLEFT )
      CASE nChar == Asc( '"' )
         ::oScintilla:Send( SCI_REPLACESEL, 0, '"' )
         ::oScintilla:Send( SCI_CHARLEFT )
      CASE nChar == Asc( "'" )
         ::oScintilla:Send( SCI_REPLACESEL, 0, "'" )
         ::oScintilla:Send( SCI_CHARLEFT )
   ENDCASE
 RETURN NIL

 METHOD OnUpdateUI() CLASS EditorControl
    ::lModified := ::oScintilla:Send( SCI_GETMODIFY ) != 0
    ::UpdateStatusBar()
 RETURN NIL

 METHOD OnModifyAttempt() CLASS EditorControl
    IF ::lReadOnly
       RETURN 1  // Prevent modification
   ENDIF
   ::lModified := .T.
 RETURN 0  // Allow

 METHOD OnMarginClick( nMargin, nPos ) CLASS EditorControl
    LOCAL nLine := ::oScintilla:Send( SCI_LINEFROMPOSITION, nPos ) + 1
    
    DO CASE
       CASE nMargin == 2  // Folding margin
          ::oScintilla:Send( SCI_TOGGLEFOLD, nLine - 1 )
       CASE nMargin == 3  // Breakpoint/Bookmark margin
          ::ToggleBreakpoint()
   ENDCASE
 RETURN NIL

 METHOD OnDwellStart( nPos, nLine ) CLASS EditorControl
    // Call tip o hover info
    // TODO: Implementar
 RETURN NIL

 METHOD OnKeyDown( nKey, nFlags ) CLASS EditorControl
    // Atajos de teclado
    IF ( nFlags .and. 2 ) == 2  // Ctrl pressed
       DO CASE
          CASE nKey == VK_F  ; ::ShowFindDialog()        ; RETURN 1
          CASE nKey == VK_H  ; ::ShowReplaceDialog()     ; RETURN 1
          CASE nKey == VK_G  ; ::ShowGoToLineDialog()    ; RETURN 1
          CASE nKey == VK_D  ; ::ToggleBreakpoint()      ; RETURN 1
          CASE nKey == VK_S  ; IF ::oParent:oParent:oParent != NIL ; ::oParent:oParent:oParent:OnFileSave() ; ENDIF ; RETURN 1
          CASE nKey == VK_SPACE ; ::TriggerAutoComplete() ; RETURN 1
          CASE nKey == VK_TAB ; /* handled by scintilla */ ; RETURN 0
       ENDCASE
   ENDIF
 RETURN 0

 METHOD OnESC() CLASS EditorControl
    // Manejar tecla Escape - por ejemplo, cerrar autocompletado
    IF ::lAutoCompleteActive
       ::oScintilla:Send( SCI_AUTOCCANCEL )
       ::lAutoCompleteActive := .F.
   ENDIF
 RETURN NIL

 METHOD OnDropFiles( nRow, nCol, uDropInfo ) CLASS EditorControl
    // Manejar arrastrar y soltar archivos
    // TODO: Implementar
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Resize
 //----------------------------------------------------------------------------//

 METHOD OnResize() CLASS EditorControl
    IF !Empty( ::oScintilla ) .and. !Empty( ::oScintilla:hWnd )
       ::oScintilla:SetPos( 0, 0, ::nRight - ::nLeft, ::nBottom - ::nTop )
   ENDIF
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Status bar update
 //----------------------------------------------------------------------------//

 METHOD UpdateStatusBar() CLASS EditorControl
    IF ValType( ::oParent ) == "O" .and. ::oParent:ClassName() == "MainWindow"
       ::oParent:UpdateStatusBar()
   ENDIF
 RETURN NIL

 //----------------------------------------------------------------------------//
 // Focus
 //----------------------------------------------------------------------------//

 METHOD SetFocus() CLASS EditorControl
    ::oScintilla:SetFocus()
 RETURN NIL

//----------------------------------------------------------------------------//
// Tab title
//----------------------------------------------------------------------------//

METHOD GetTabTitle() CLASS EditorControl
    LOCAL cTitle := ::cFileTitle
    IF ::lModified
       cTitle += "*"
   ENDIF
   IF ::lReadOnly
       cTitle += " [RO]"
   ENDIF
RETURN cTitle


