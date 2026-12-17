$content = Get-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Raw

# 1. Fix CLASS declaration - remove duplicate METHOD InputDialog
$content = $content -replace 'METHOD GetTabTitle\(\)`r`n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)`r`n    METHOD InputDialog\( cPrompt, cTitle, cDefault \)', 'METHOD GetTabTitle()'

# 2. Remove any remaining standalone FUNCTION InputDialog definition
$content = $content -replace 'FUNCTION InputDialog\( cPrompt, cTitle, cDefault \)\r?\nLOCAL oDialog := TDialog\(\):New\( 0, 0, 400, 150, , cTitle, , , \.T\. \)\r?\nLOCAL oEdit := TEdit\(\):New\( 20, 20, 360, 24, oDialog \)\r?\nLOCAL oBtnOK := TButton\(\):New\( 240, 60, 70, 30, "OK", oDialog, \{\|\| oDialog:End\( 1 \) \} \)\r?\nLOCAL oBtnCancel := TButton\(\):New\( 320, 60, 70, 30, "Cancel", oDialog, \{\|\| oDialog:End\( 0 \) \} \)\r?\nLOCAL oSay := TSay\(\):New\( 20, 0, cPrompt, oDialog \)\r?\nLOCAL oResult := ""\r?\n\r?\noEdit:VALUE := cDefault\r?\noBtnOK:DEFAULT := \.T\.\r?\noBtnCancel:CANCEL := \.T\.\r?\n\r?\nIF oDialog:Activate\(\) == 1\r?\n   RETURN oEdit:VALUE\r?\nENDIF\r?\nRETURN ""', ''

# 3. Fix the METHOD InputDialog in CLASS - ensure LOCAL declarations are at the very beginning
$content = $content -replace 'METHOD InputDialog\( cPrompt, cTitle, cDefault \) CLASS EditorControl\r?\n   LOCAL', 'METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl`r`nLOCAL'

Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline