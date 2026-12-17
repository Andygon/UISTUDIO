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
    
    # The structure is:
    # "METHOD GetTabTit()" (16 bytes) at $pos
    # Then "// Diálogo..." comment on next line
    # Then ENDCLASS
    
    # We need to replace "METHOD GetTabTit()" (16 bytes) with "METHOD GetTabTitle()" (18 bytes) + CRLF
    # And ensure there's a blank line before ENDCLASS
    
    # Find the end of the corrupted line
    # "METHOD GetTabTit()" is 16 bytes at $pos
    # Next should be CRLF (13,10) then "// Diálogo..."
    
    # Check what's after "METHOD GetTabTit()"
    $after = $pos + 16
    Write-Host "Bytes after METHOD GetTabTit():"
    for ($i = 0; $i -lt 20; $i++) {
        $b = $bytes[$pos + 16 + $i]
        $c = [char]$b
        Write-Host "$($pos+16+$i): byte=$b char='$c'"
    }
    
    # The structure should be:
    # "METHOD GetTabTit()" (16) + CRLF (2) + "// Diálogo..." + CRLF + "ENDCLASS"
    # But currently it's "METHOD GetTabTit()" (16) + "// Diálogo..." (no CRLF between)
    
    # Fix: Insert "le()" + CRLF after "METHOD GetTabTit"
    $newBytes = @()
    $newBytes += $bytes[0..($pos + 15)]  # "METHOD GetTabTitle"
    $newBytes += @(108, 101)  # "le"
    $newBytes += @(13, 10)  # CRLF
    $newBytes += @(13, 10)  # Extra CRLF for blank line
    $newBytes += $bytes[($pos + 16)..($bytes.Length - 1)]  # Rest of file
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed corrupted method name"
} else {
    Write-Host "Corrupted METHOD not found"
}