# Byte-level fix for EditorControl.prg
$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# 1. Replace all literal `r`n with CRLF
$search = @(96, 114, 96, 110)  # `r`n
$replace = @(13, 10)  # CRLF

$newBytes = @()
$i = 0
while ($i -lt $bytes.Length) {
    if ($i -le $bytes.Length - 4 -and $bytes[$i] -eq 96 -and $bytes[$i+1] -eq 114 -and $bytes[$i+2] -eq 96 -and $bytes[$i+3] -eq 110) {
        $newBytes += @(13, 10)
        $i += 4
    } else {
        $newBytes += $bytes[$i]
        $i++
    }
}

[System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
Write-Host "Fixed literal \r`n sequences"