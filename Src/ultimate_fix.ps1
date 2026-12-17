# Ultimate byte-level fix for EditorControl.prg
$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# 1. Replace all literal `r`n with CRLF
$search = @(96, 114, 96, 110)  # `r`n
$replace = @(13, 10)  # CRLF

$newBytes = @()
$i = 0
while ($i -lt $bytes.Length) {
    if ($i -le $bytes.Length - 4 -and $bytes[$i] -eq 96 -and $bytes[$i+1] -eq 114 -and $bytes[$i+2] -eq 96 -and $bytes[$i+3] -eq 110) {
        $newBytes += @(13, 10)
        $i += 4
    } else {
        $newBytes += $bytes[$i]
        $i++
    }
}

# Convert to string
$content = [System.Text.Encoding]::ASCII.GetString($newBytes)

# 2. Fix CLASS declaration - remove duplicate METHOD InputDialog (keep only one)
# Pattern: METHOD GetTabTitle()\r\n    METHOD InputDialog(...)\r\n    METHOD InputDialog(...)
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# 3. Remove standalone FUNCTION InputDialog definition completely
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

# 4. Fix CLASS declaration - ensure only one METHOD InputDialog
$content = $content -replace 'METHOD GetTabTitle\(\)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# 5. Fix METHOD InputDialog in CLASS - ensure LOCAL declarations are at the very beginning
$content = $content -replace 'METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl\r\n   LOCAL', "METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl`r`nLOCAL"

# 5. Fix METHOD InputDialog implementation - ensure LOCAL declarations are at the very beginning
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

$content = $content -replace [regex]::Escape($oldImpl), $newImpl

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII