$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle" (16 bytes)
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 16; $i++) {
    $match = $true
    for ($j = 0; $j -lt 16; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTitle"[$j]) {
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
    # Check next bytes
    for ($i = 0; $i -lt 20; $i++) {
        $b = $bytes[$pos + 16 + $i]
        $c = [char]$b
        Write-Host "$($pos+16+$i): byte=$b char='$c'"
    }
    
    # The corruption is: "GetTabTitle" + "it" + CRLF + "ult )" + CRLF
    # Should be: "GetTabTitle()" + CRLF
    # Current: "GetTabTitle" (16 bytes) + "it" + CRLF + "ult )" + CRLF
    # Fix: Remove "it" + CRLF + "ult )" + CRLF, add "()" + CRLF
    
    # "METHOD GetTabTitle" is 16 bytes at $pos
    # "it" is 2 bytes at $pos+16
    # CRLF is 2 bytes at $pos+18
    # "ult )" is 5 bytes at $pos+20
    # CRLF is 2 bytes at $pos+25
    
    # Fix: Keep "METHOD GetTabTitle" (16 bytes) + "()" (2 bytes) + CRLF
    # Remove: "it" (2) + CRLF (2) + "ult )" (5) + CRLF (2) = 11 bytes
    # Replace with: "()" (2) + CRLF (2) = 4 bytes
    
    $newBytes = @()
    $newBytes += $bytes[0..($pos + 15)]  # "METHOD GetTabTitle"
    $newBytes += @(40, 41)  # "()"
    $newBytes += @(13, 10)  # CRLF
    $newBytes += $bytes[($pos + 27)..($bytes.Length - 1)]  # Skip "it" + CRLF + "ult )" + CRLF
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed corrupted method name"
} else {
    Write-Host "Not found"
}