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
    Write-Host "Found at position $pos"
    # Show 30 bytes after
    for ($i = 0; $i -lt 30; $i++) {
        $b = $bytes[$pos + 16 + $i]
        $c = [char]$b
        Write-Host "$($pos+16+$i): byte=$b char='$c'"
    }
} else {
    Write-Host "Not found"
}