$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw -Encoding ASCII

# 1. Fix GetTabTitle - remove duplicate METHOD InputDialog
$content = $content -replace "METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    LOCAL cTitle", "METHOD GetTabTitle()\r\n    LOCAL cTitle"

# 2. Fix METHOD InputDialog declaration - ensure it exists and is properly formatted
$content = $content -replace "METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl\r\n   LOCAL", "METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl`r`nLOCAL"

# 3. Fix METHOD InputDialog implementation - ensure LOCAL declarations are at the very beginning (no leading spaces)
$content = $content -replace "METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl\r\n   LOCAL", "METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl`r`nLOCAL"

# 4. Remove standalone FUNCTION InputDialog definition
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

# 5. Fix CLASS declaration - remove duplicate METHOD InputDialog
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII