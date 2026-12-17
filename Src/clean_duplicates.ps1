$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# Remove duplicate FUNCTION InputDialog (keep only the METHOD in CLASS)
# Find and remove the standalone FUNCTION InputDialog definition
$content = $content -replace 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)\r?\nLOCAL oDialog := TDialog\(\):New\( 0, 0, 400, 150, , cTitle, , , \.T\. \)\r?\nLOCAL oEdit := TEdit\(\):New\( 20, 20, 360, 24, oDialog \)\r?\nLOCAL oBtnOK := TButton\(\):New\( 240, 60, 70, 30, "OK", oDialog, \{\|\| oDialog:End\( 1 \) \} \)\r?\nLOCAL oBtnCancel := TButton\(\):New\( 320, 60, 70, 30, "Cancel", oDialog, \{\|\| oDialog:End\( 0 \) \} \)\r?\nLOCAL oSay := TSay\(\):New\( 20, 0, cPrompt, oDialog \)\r?\nLOCAL oResult := ""\r?\n\r?\noEdit:VALUE := cDefault\r?\noBtnOK:DEFAULT := \.T\.\r?\noBtnCancel:CANCEL := \.T\.\r?\n\r?\nIF oDialog:Activate\(\) == 1\r?\n   RETURN oEdit:VALUE\r?\nENDIF\r?\nRETURN ""', ''

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline