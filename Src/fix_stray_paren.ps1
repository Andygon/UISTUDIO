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
    # Find the ENDCLASS after this
    $endclassSearch = [System.Text.Encoding]::ASCII.GetBytes("ENDCLASS")
    $endPos = -1
    for ($i = $pos + 18; $i -le $bytes.Length - 8; $i++) {
        $match = $true
        for ($j = 0; $j -lt 8; $j++) {
            if ($bytes[$i + $j] -ne $endclassSearch[$j]) {
                $match = $false
                break
            }
        }
        if ($match) {
            $endPos = $i
            break
        }
    }
    
    if ($endPos -gt $pos) {
        # Check for stray ")" between METHOD GetTabTitle() and ENDCLASS
        $checkPos = $pos + 18  # After "METHOD GetTabTitle()"
        
        # Skip "()" and CRLF
        $checkPos = $pos + 20  # After "METHOD GetTabTitle()"
        if ($bytes[$pos + 18] -eq 40 -and $bytes[$pos + 19] -eq 41) {  # "()"
            if ($bytes[$pos + 20] -eq 13 -and $bytes[$pos + 21] -eq 10) {  # CRLF
                $checkPos = $pos + 22  # After CRLF
            }
        }
        
        # Skip whitespace
        while ($checkPos -lt $bytes.Length -and ($bytes[$checkPos] -eq 32 -or $bytes[$checkPos] -eq 9)) {
            $checkPos++
        }
        
        # Check for stray ")"
        if ($bytes[$checkPos] -eq 41) {  # ")"
            # Found stray ")" - remove it
            $newBytes = @()
            $newBytes += $bytes[0..($checkPos - 1)]
            $newBytes += $bytes[($checkPos + 1)..($bytes.Length - 1)]
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Removed stray )"
        } else {
            Write-Host "No stray ) found"
        }
    } else {
        Write-Host "ENDCLASS not found after METHOD GetTabTitle()"
    }
} else {
    Write-Host "METHOD GetTabTitle() not found"
}