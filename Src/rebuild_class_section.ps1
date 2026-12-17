$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# Replace the entire CLASS declaration section from "CLASS EditorControl" to "ENDCLASS"
# This is a more aggressive fix - replace the entire CLASS declaration section

$oldClassSection = @"
//----------------------------------------------------------------------------//
// Diálogo personalizado para entrada de texto (reemplaza InputBox)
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

//----------------------------------------------------------------------------//
// Tab title
//----------------------------------------------------------------------------//

METHOD GetTabTit()
 )
 
// Diálogo personalizado para entrada de texto
ENDCLASS
"

$newClassSection = @"
//----------------------------------------------------------------------------//
// Diálogo personalizado para entrada de texto (reemplaza InputBox)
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

//----------------------------------------------------------------------------//
// Tab title
//----------------------------------------------------------------------------//

METHOD GetTabTitle()

// Diálogo personalizado para entrada de texto
ENDCLASS
"

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII
$content = $content -replace [regex]::Escape($oldClassSection), $newClassSection

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII