$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTit()" (corrupted)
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
    Write-Host "Found corrupted METHOD at position $pos"
    
    # Find the end of the corrupted section
    # "METHOD GetTabTit()" (16) + CRLF (2) + "  )" (4) + CRLF (2) = 24 bytes
    # Replace with "METHOD GetTabTitle()" (18) + CRLF (2) = 20 bytes
    
    $corruptStart = $pos
    $corruptEnd = $pos + 16 + 2 + 4 + 2  # 24 bytes
    
    $newBytes = @()
    $newBytes += $bytes[0..($pos + 15)]  # "METHOD GetTabTitle"
    $newBytes += @(40, 41)  # "()"
    $newBytes += @(13, 10)  # CRLF
    $newBytes += $bytes[($pos + 24)..($bytes.Length - 1)]  # Skip 24 bytes of corruption
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed corrupted METHOD GetTabTitle and stray )"
} else {
    Write-Host "Corrupted METHOD not found"
}