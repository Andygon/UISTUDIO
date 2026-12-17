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
    Write-Host "Found at position $pos"
    # Show 20 bytes after
    for ($i = 0; $i -lt 20; $i++) {
        $b = $bytes[$pos + 16 + $i]
        $c = [char]$b
        Write-Host "$($pos+16+$i): byte=$b char='$c'"
    }
    
    # The corruption is: "METHOD GetTabTit()" (16 bytes) + CRLF + "  )" + CRLF
    # Should be: "METHOD GetTabTitle()" + CRLF
    # Current: "METHOD GetTabTit()" (16 bytes) + CRLF (2) + "  )" (4) + CRLF (2) = 24 bytes
    # Fix: Replace 16+2+4+2 = 24 bytes with "METHOD GetTabTitle()" (18) + CRLF (2) = 20 bytes
    
    $newBytes = @()
    $newBytes += $bytes[0..($pos + 15)]  # "METHOD GetTabTitle"
    $newBytes += @(40, 41)  # "()"
    $newBytes += @(13, 10)  # CRLF
    $newBytes += $bytes[($pos + 16 + 2 + 4 + 2)..($bytes.Length - 1)]  # Skip "it" + CRLF + "  )" + CRLF
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed corrupted method name and stray )"
} else {
    Write-Host "Not found"
}