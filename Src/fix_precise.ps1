$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle()" 
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle()")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 18; $i++) {
    $match = $true
    for ($j = 0; $j -lt 18; $j++) {
        if ($bytes[$i + $j] -ne $search[$j]) {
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
    # Check for CRLF after "METHOD GetTabTitle()"
    $afterDecl = $pos + 18  # Length of "METHOD GetTabTitle()"
    if ($bytes[$afterDecl] -eq 13 -and $bytes[$afterDecl + 1] -eq 10) {
        $afterCRLF = $afterDecl + 2  # After CRLF
        
        # Check for spaces + "METHOD InputDialog( cPrompt, cTitle, cDefault )"
        $checkPos = $afterCRLF
        $spaceCount = 0
        while ($checkPos -lt $bytes.Length -and ($bytes[$checkPos] -eq 32 -or $bytes[$checkPos] -eq 9)) {
            $checkPos++
        }
        
        # Check if next is "METHOD InputDialog( cPrompt, cTitle, cDefault )"
        $checkBytes = [System.Text.Encoding]::ASCII.GetBytes("METHOD InputDialog( cPrompt, cTitle, cDefault )")
        $match = $true
        for ($j = 0; $j -lt $checkBytes.Length; $j++) {
            if ($bytes[$checkPos + $j] -ne $checkBytes[$j]) {
                $match = $false
                break
            }
        }
        
        if ($match) {
            # Found duplicate! Check for CRLF after
            $duplicateEnd = $checkPos + 42  # Length of "METHOD InputDialog( cPrompt, cTitle, cDefault )"
            if ($bytes[$duplicateEnd] -eq 13 -and $bytes[$duplicateEnd + 1] -eq 10) {
                $duplicateEnd += 2  # Include CRLF
            }
            
            # Remove the duplicate line
            $newBytes = @()
            $newBytes += $bytes[0..($afterDecl + 1)]  # Up to and including CRLF after METHOD GetTabTitle()
            $newBytes += $bytes[$duplicateEnd..($bytes.Length - 1)]  # Skip the duplicate line
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Fixed duplicate METHOD InputDialog"
        } else {
            Write-Host "Duplicate line not found after METHOD GetTabTitle()"
        }
    } else {
        Write-Host "CRLF not found after METHOD GetTabTitle()"
    }
} else {
    Write-Host "METHOD GetTabTitle() not found"
}