$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find all occurrences of "METHOD GetTabTitle"
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle")
for ($i = 0; $i -le $bytes.Length - 16; $i++) {
    $match = $true
    for ($j = 0; $j -lt 16; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTitle"[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        Write-Host "Found 'METHOD GetTabTitle' at position $i"
        # Show 30 bytes after
        for ($k = 0; $k -lt 30; $k++) {
            $b = $bytes[$i + 16 + $k]
            $c = [char]$b
            Write-Host "$($i+16+$k): byte=$b char='$c'"
        }
        Write-Host "---"
    }
}

# Find all ENDCLASS
$search2 = [System.Text.Encoding]::ASCII.GetBytes("ENDCLASS")
for ($i = 0; $i -le $bytes.Length - 8; $i++) {
    $match = $true
    for ($j = 0; $j -lt 8; $j++) {
        if ($bytes[$i + $j] -ne $endclassSearch[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        Write-Host "ENDCLASS at position $i"
    }
}