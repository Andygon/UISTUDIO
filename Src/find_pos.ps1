$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')
$pos = -1
for ($i = 0; $i -lt $bytes.Length - 20; $i++) {
    if ($bytes[$i] -eq 70 -and $bytes[$i+1] -eq 85 -and $bytes[$i+2] -eq 78 -and $bytes[$i+3] -eq 67 -and $bytes[$i+4] -eq 84 -and $bytes[$i+5] -eq 73 -and $bytes[$i+6] -eq 79 -and $bytes[$i+7] -eq 78) {
        $pos = $i
        break
    }
}
if ($pos -ge 0) {
    for ($i = 0; $i -lt 150; $i++) {
        $char = [char]$bytes[$pos + $i]
        $byte = [int][char]$bytes[$pos + $i]
        Write-Host "$($pos+$i): char='$([char]$bytes[$pos+$i])' byte=$byte"
    }
} else {
    Write-Host "Not found"
}