$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# 1. Add METHOD InputDialog to CLASS declaration (after GetTabTitle)
$content = $content -replace 'METHOD GetTabTitle\(\)', 'METHOD GetTabTitle()`r`n    METHOD InputDialog( cPrompt, cTitle, cDefault )'

# 2. Replace FUNCTION InputDialog implementation with METHOD
$oldFunction = @"
 //----------------------------------------------------------------------------//
// Diálogo personalizado para entrada de texto (reemplaza InputBox)
//----------------------------------------------------------------------------//

FUNCTION InputDialog( cPrompt, cTitle, cDefault )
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
"@

$newMethod = @"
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
"@

$content = $content -replace [regex]::Escape($oldFunction), $newMethod

# 3. Update call sites: InputDialog( -> ::InputDialog(
$content = $content -replace 'InputDialog\(', 'Self:InputDialog('

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline