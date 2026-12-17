$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle()it" (corrupted)
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle()it")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 20; $i++) {
    $match = $true
    for ($j = 0; $j -lt 20; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTitle()it"[$j]) {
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
    # Found corrupted "METHOD GetTabTitle()it"
    # Replace with "METHOD GetTabTitle()" + CRLF
    $newBytes = @()
    $newBytes += $bytes[0..($pos + 17)]  # "METHOD GetTabTitle()"
    $newBytes += @(13, 10)  # CRLF
    $newBytes += $bytes[($pos + 20)..($bytes.Length - 1)]  # Skip "it" + CRLF + "ult )" + CRLF
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed corrupted method name"
} else {
    Write-Host "Corrupted method name not found"
}