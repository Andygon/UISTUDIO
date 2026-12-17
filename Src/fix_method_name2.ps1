$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle"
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
    # Check if next is "le" then CRLF then "()"
    if ($pos + 16 -lt $bytes.Length -and $bytes[$pos + 16] -eq 108 -and $bytes[$pos + 17] -eq 101 -and  # 'l', 'e'
        $bytes[$pos + 18] -eq 13 -and $bytes[$pos + 19] -eq 10 -and  # CRLF
        $bytes[$pos + 20] -eq 40 -and $bytes[$pos + 21] -eq 41) {  # '(', ')'
        
        # Remove the CRLF between "GetTabTitle" and "le()"
        # Keep: "METHOD GetTabTitle" + "le()" + CRLF
        $newBytes = @()
        $newBytes += $bytes[0..($pos + 17)]  # "METHOD GetTabTitle" + "le"
        $newBytes += @(40, 41)  # "()"
        $newBytes += @(13, 10)  # CRLF
        $newBytes += $bytes[($pos + 22)..($bytes.Length - 1)]  # Skip "le" + CRLF + "()"
        
        [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
        Write-Host "Fixed method name"
    } else {
        Write-Host "Pattern not found as expected"
    }
} else {
    Write-Host "METHOD GetTabTitle not found"
}