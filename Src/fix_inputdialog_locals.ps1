$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Fix InputDialog FUNCTION - move LOCAL declarations to top
$old = @"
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

$new = @"
FUNCTION InputDialog( cPrompt, cTitle, cDefault )
   LOCAL oDialog := TDialog():New( 0, 0, 400, 150, , cTitle, , , .T. )
   LOCAL oEdit := TEdit():New( 20, 20, 360, 24, oDialog )
   LOCAL oBtnOK := TButton():New( 240, 60, 70, 30, "OK", oDialog, {|| oDialog:End( 1 ) } )
   LOCAL oBtnCancel := TButton():New( 320, 60, 70, 30, "Cancel", oDialog, {|| oDialog:End( 0 ) } )
   LOCAL oSay := TSay():New( 20, 0, cPrompt, oDialog )
   LOCAL oResult
   
   oEdit:VALUE := cDefault
   oBtnOK:DEFAULT := .T.
   oBtnCancel:CANCEL := .T.
   
   IF oDialog:Activate() == 1
      oResult := oEdit:VALUE
   ELSE
      oResult := ""
   ENDIF
   RETURN oResult
"@

$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw
$content = $content -replace [regex]::Escape($old), $new

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline