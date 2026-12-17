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
    # "METHOD GetTabTitle()" is 18 bytes
    # After that is "()" = 2 bytes, then CRLF
    $afterParens = $pos + 20  # After "METHOD GetTabTitle()"
    
    # Check for CRLF after "()"
    if ($bytes[$pos + 20] -eq 13 -and $bytes[$pos + 21] -eq 10) {
        $afterCRLF = $pos + 22  # After CRLF
        
        # Check for spaces + "METHOD InputDialog( cPrompt, cTitle, cDefault )"
        $checkPos = $afterCRLF
        while ($checkPos -lt $bytes.Length -and ($bytes[$checkPos] -eq 32 -or $bytes[$checkPos] -eq 9)) {
            $checkPos++
        }
        
        # Check if next is "METHOD InputDialog( cPrompt, cTitle, cDefault )"
        $checkBytes = [System.Text.Encoding]::ASCII.GetBytes("METHOD InputDialog( cPrompt, cTitle, cDefault )")
        $match = $true
        for ($j = 0; $j -lt 42; $j++) {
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
            $newBytes += $bytes[0..($pos + 19)]  # Up to and including ")" of "METHOD GetTabTitle()"
            $newBytes += $bytes[20..21]  # "()" 
            $newBytes += @(13, 10)  # CRLF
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