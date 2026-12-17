$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# 1. Fix CLASS declaration - ensure only one METHOD InputDialog
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# 2. Remove standalone FUNCTION InputDialog definition completely
$oldFunc = @"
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
$content = $content -replace [regex]::Escape($oldFunc), ''

# 3. Fix CLASS declaration - ensure only one METHOD InputDialog
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# 4. Fix METHOD InputDialog in CLASS - ensure LOCAL declarations are at the very beginning
$content = $content -replace 'METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl\r\n   LOCAL', "METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl`r`nLOCAL"

# 4. Fix METHOD InputDialog implementation - SIMPLIFY to avoid LOCAL issues
# Replace the entire method with a simplified version that uses PRIVATE instead of LOCAL
$oldImpl = @"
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

$newImpl = @"
METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl
   PRIVATE oDialog, oEdit, oBtnOK, oBtnCancel, oSay, oResult

   oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
   oEdit := TEdit():New( 20, 20, 360, 24, oDialog )
   oBtnOK := TButton():New( 240, 60, 70, 30, "OK", oDialog, {|| oDialog:End( 1 ) } )
   oBtnCancel := TButton():New( 320, 60, 70, 30, "Cancel", oDialog, {|| oDialog:End( 0 ) } )
   oSay := TSay():New( 20, 0, cPrompt, oDialog )
   oResult := ""

   oEdit:VALUE := cDefault
   oBtnOK:DEFAULT := .T.
   oBtnCancel:CANCEL := .T.

   IF oDialog:Activate() == 1
      RETURN oEdit:VALUE
   ENDIF
   RETURN ""
"@

$content = $content -replace [regex]::Escape($oldImpl), $newImpl

# Also fix CLASS declaration
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# Remove standalone FUNCTION InputDialog
$oldFunc = @"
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
$content = $content -replace [regex]::Escape($oldFunc), ''

# Fix CLASS declaration
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# Fix METHOD declaration
$content = $content -replace 'METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl\r\n   LOCAL', "METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl`r`nLOCAL"

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII