# Byte-level fix for EditorControl.prg - completely rewrite the InputDialog method
$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find the start of the METHOD InputDialog implementation
# Search for "METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl" followed by LOCAL
$searchBytes = [System.Text.Encoding]::ASCII.GetBytes("METHOD InputDialog( cPrompt, cTitle, cDefault ) CLASS EditorControl")
$pos = -1
for ($i = 0; $i -le $bytes.Length - $searchBytes.Length; $i++) {
    $match = $true
    for ($j = 0; $j -lt $searchBytes.Length; $j++) {
        if ($bytes[$i + $j] -ne $searchBytes[$j]) {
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
    Write-Host "Found METHOD at position $pos"
    
    # Find the end of the method - look for next METHOD or FUNCTION or ENDCLASS
    $endPos = -1
    for ($i = $pos + 100; $i -lt $bytes.Length - 8; $i++) {
        # Check for "METHOD " or "FUNCTION " or "ENDCLASS"
        if ($bytes[$i] -eq 77 -and $bytes[$i+1] -eq 69 -and $bytes[$i+2] -eq 84 -and $bytes[$i+3] -eq 72 -and $bytes[$i+4] -eq 79 -and $bytes[$i+5] -eq 68 -and $bytes[$i+6] -eq 32) {
            # METHOD found
            $endPos = $i
            break
        }
        if ($bytes[$i] -eq 70 -and $bytes[$i+1] -eq 85 -and $bytes[$i+2] -eq 78 -and $bytes[$i+2] -eq 67 -and $bytes[$i+3] -eq 84 -and $bytes[$i+4] -eq 73 -and $bytes[$i+4] -eq 79 -and $bytes[$i+5] -eq 78) {
            # Check if FUNCTION
            if ($bytes[$i+6] -eq 73 -and $bytes[$i+7] -eq 79 -and $bytes[$i+8] -eq 78) {
                $endPos = $i
                break
            }
        }
        if ($bytes[$i] -eq 69 -and $bytes[$i+1] -eq 78 -and $bytes[$i+2] -eq 68 -and $bytes[$i+3] -eq 67 -and $bytes[$i+4] -eq 76 -and $bytes[$i+4] -eq 65 -and $bytes[$i+5] -eq 83 -and $bytes[$i+6] -eq 83) {
            # ENDCLASS
            $endPos = $i
            break
        }
    }
    
    if ($endPos -gt $pos) {
        Write-Host "Found method end at $endPos"
        
        # Build replacement method
        $newMethod = @"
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
        
        $replacementBytes = [System.Text.Encoding]::ASCII.GetBytes($newMethod)
        
        # Build new byte array
        $newBytes = @()
        $newBytes += $bytes[0..($pos-1)]
        $newBytes += $replacementBytes
        $newBytes += $bytes[$endPos..($bytes.Length-1)]
        
        [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
        Write-Host "Successfully replaced InputDialog method!"
    } else {
        Write-Host "Could not find end of method"
    }
} else {
    Write-Host "METHOD not found"
}