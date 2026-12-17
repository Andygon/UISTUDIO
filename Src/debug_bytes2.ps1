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
    Write-Host "Found at position $pos"
    # Show 40 bytes after
    for ($i = 0; $i -lt 40; $i++) {
        $b = $bytes[$pos + 18 + $i]
        $c = [char]$b
        Write-Host "$($pos+18+$i): byte=$b char='$c'"
    }
} else {
    Write-Host "Not found"
}