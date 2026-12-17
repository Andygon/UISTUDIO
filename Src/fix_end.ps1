$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Find the end of the file and add FUNCTION declaration before the LOCALs
$old = @"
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

 //----------------------------------------------------------------------------//
 // Diálogo personalizado para entrada de texto (reemplaza InputBox)
 //----------------------------------------------------------------------------//


    LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
    LOCAL oEdit := TEdit():New( 20, 20, 360, 24, oDialog )
    LOCAL oBtnOK := TButton():New( 240, 60, 70, 30, "OK", oDialog, {|| oDialog:End( 1 ) } )
    LOCAL oBtnCancel := TButton():New( 320, 60, 70, 30, "Cancel", oDialog, {|| oDialog:End( 0 ) } )
    LOCAL oSay := TSay():New( 20, 0, cPrompt, oDialog )
    
    oEdit:VALUE := cDefault
    oBtnOK:DEFAULT := .T.
    oBtnCancel:CANCEL := .T.
    
    IF oDialog:Activate() == 1
       RETURN oEdit:VALUE
   ENDIF
 RETURN ""
"@

$new = @"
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

 //----------------------------------------------------------------------------//
 // Diálogo personalizado para entrada de texto (reemplaza InputBox)
 //----------------------------------------------------------------------------//

FUNCTION InputDialog( cPrompt, cTitle, cDefault )
   LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
   LOCAL oEdit := TEdit():New( 20, 20, 360, 24, oDialog )
   LOCAL oBtnOK := TButton():New( 240, 60, 70, 30, "OK", oDialog, {|| oDialog:End( 1 ) } )
   LOCAL oBtnCancel := TButton():New( 320, 60, 70, 30, "Cancel", oDialog, {|| oDialog:End( 0 ) } )
   LOCAL oSay := TSay():New( 20, 0, cPrompt, oDialog )
   
   oEdit:VALUE := cDefault
   oBtnOK:DEFAULT := .T.
   oBtnCancel:CANCEL := .T.
   
   IF oDialog:Activate() == 1
      RETURN oEdit:VALUE
   ENDIF
 RETURN ""
"@

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$content = $content -replace [regex]::Escape($old), $new

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline