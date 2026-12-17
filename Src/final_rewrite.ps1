$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find the InputDialog function start
$search = [System.Text.Encoding]::ASCII.GetBytes("FUNCTION InputDialog( cPrompt, cTitle, cDefault )")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 42; $i++) {
    $match = $true
    for ($j = 0; $j -lt 42; $j++) {
        if ($bytes[$i + $j] -ne [byte][char]"FUNCTION InputDialog( cPrompt, cTitle, cDefault )"[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        $pos = $i
        break
    }
}

if ($pos -ge 0) {
    # Find the end of the InputDialog function (next FUNCTION or METHOD)
    $endPos = -1
    for ($i = $pos + 50; $i -lt $bytes.Length - 8; $i++) {
        if ($bytes[$i] -eq 70 -and $bytes[$i+1] -eq 85 -and $bytes[$i+1] -eq 78 -and $bytes[$i+2] -eq 67 -and $bytes[$i+3] -eq 84 -and $bytes[$i+4] -eq 73 -and $bytes[$i+5] -eq 79 -and $bytes[$i+6] -eq 78) {
            # Check if this is FUNCTION or METHOD
            $nextBytes = $bytes[$i..($i+7)]
            $str = [System.Text.Encoding]::ASCII.GetString($nextBytes)
            if ($str -eq "FUNCTION " -or $str -eq "METHOD ") {
                $endPos = $i
                break
            }
        }
    }
    
    if ($endPos -gt 0) {
        # Replace the entire InputDialog function
        $newFunction = @"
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
        
        $newBytes = [System.Text.Encoding]::ASCII.GetBytes($newFunction)
        
        $newBytes2 = @()
        $newBytes2 += $bytes[0..($searchStart-1)]
        $newBytes2 += $replacementBytes
        $newBytes2 += $bytes[$searchEnd..($bytes.Length-1)]
        
        [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes2)
        Write-Host "Replaced InputDialog function!"
    } else {
        Write-Host "Could not find end of function"
    }
} else {
    Write-Host "FUNCTION InputDialog not found!"
}