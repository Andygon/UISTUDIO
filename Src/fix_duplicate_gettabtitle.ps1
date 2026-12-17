$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTit()" (truncated)
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTit()")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 16; $i++) {
    $match = $true
    for ($j = 0; $j -lt 16; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTit()"[$j]) {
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
    # Check for CRLF after "METHOD GetTabTit()"
    $afterDecl = $pos + 16  # Length of "METHOD GetTabTit()"
    if ($bytes[$afterDecl] -eq 13 -and $bytes[$afterDecl + 1] -eq 10) {
        $afterCRLF = $afterDecl + 2  # After CRLF
        
        # Check if next is "METHOD GetTabTitle()"
        $checkBytes = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle()")
        $match = $true
        for ($j = 0; $j -lt 18; $j++) {
            if ($bytes[$afterCRLF + $j] -ne $checkBytes[$j]) {
                $match = $false
                break
            }
        }
        
        if ($match) {
            # Found duplicate! Remove the truncated one
            $newBytes = @()
            $newBytes += $bytes[0..($pos - 1)]  # Before "METHOD GetTabTit()"
            $newBytes += $bytes[($pos + 16)..($bytes.Length - 1)]  # Skip "METHOD GetTabTit()", keep the rest
            
            [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
            Write-Host "Fixed duplicate METHOD GetTabTitle()"
        } else {
            Write-Host "Second METHOD GetTabTitle() not found"
        }
    } else {
        Write-Host "CRLF not found after METHOD GetTabTit()"
    }
} else {
    Write-Host "METHOD GetTabTit() not found"
}