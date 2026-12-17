$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find ENDCLASS
$endclassSearch = [System.Text.Encoding]::ASCII.GetBytes("ENDCLASS")
$endclassPos = -1
for ($i = 0; $i -le $bytes.Length - 8; $i++) {
    $match = $true
    for ($j = 0; $j -lt 8; $j++) {
        if ($bytes[$i + $j] -ne $endclassSearch[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        $endclassPos = $i
        break
    }
}

if ($endclassPos -ge 0) {
    Write-Host ("ENDCLASS found at " + $endclassPos)
    
    # Search backwards for "METHOD GetTabTitle"
    $methodSearch = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle")
    $methodPos = -1
    for ($i = $endclassPos - 16; $i -ge 0; $i--) {
        $match = $true
        for ($j = 0; $j -lt 16; $j++) {
            if ($bytes[$i + $j] -ne "METHOD GetTabTitle"[$j]) {
                $match = $false
                break
            }
        }
        if ($match) {
            $methodPos = $i
            break
        }
    }
    
    if ($methodPos -ge 0) {
        Write-Host ("METHOD GetTabTitle found at " + $methodPos)
        
        # Check what's between method and ENDCLASS
        Write-Host "Bytes between method and ENDCLASS:"
        $k = 0
        while ($k -lt 50) {
            $idx = $methodPos + 16 + $k
            if ($idx -ge $bytes.Length) { break }
            $b = $bytes[$idx]
            $c = [char]$b
            $output = $idx + ": byte=" + $b + " char='" + $c + "'"
            Write-Host $output
            $k++
        }
    } else {
        Write-Host "METHOD GetTabTitle not found before ENDCLASS"
    }
} else {
    Write-Host "ENDCLASS not found"
}