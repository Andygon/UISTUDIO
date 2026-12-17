$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle" followed by newline and "()"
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
    # Check if next is newline then "()"
    if ($bytes[$pos + 16] -eq 13 -and $bytes[$pos + 17] -eq 10 -and $bytes[$pos + 18] -eq 40 -and $bytes[$pos + 19] -eq 41) {
        # Fix: remove newline between "GetTabTitle" and "()"
        $newBytes = @()
        $newBytes += $bytes[0..($pos + 15)]  # "METHOD GetTabTitle"
        $newBytes += @(40, 41)  # "()"
        $newBytes += $bytes[($pos + 20)..($bytes.Length - 1)]  # Skip newline and "()"
        
        [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
        Write-Host "Fixed method name"
    } else {
        Write-Host "Pattern not found as expected"
    }
} else {
    Write-Host "METHOD GetTabTitle not found"
}