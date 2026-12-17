$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "ENDCLASS"
$search = [System.Text.Encoding]::ASCII.GetBytes("ENDCLASS")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 8; $i++) {
    $match = $true
    for ($j = 0; $j -lt 8; $j++) {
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
    Write-Host "ENDCLASS found at position $pos"
    # Show 50 bytes before
    for ($i = 0; $i -lt 50; $i++) {
        $b = $bytes[$pos - 50 + $i]
        $c = [char]$b
        Write-Host "$($pos-50+$i): byte=$b char='$c'"
    }
} else {
    Write-Host "ENDCLASS not found"
}