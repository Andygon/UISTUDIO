# Fix the CLASS declaration - remove literal `r`n from METHOD declaration
$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Search for the literal `r`n sequence (backtick=96, r=114, backtick=96, n=110) and replace with CRLF (13,10)
$search = @(96, 114, 96, 110)  # `r`n
$replace = @(13, 10)  # CRLF

$newBytes = @()
$i = 0
$count = 0
while ($i -lt $bytes.Length) {
    if ($i -le $bytes.Length - 4 -and $bytes[$i] -eq 96 -and $bytes[$i+1] -eq 114 -and $bytes[$i+2] -eq 96 -and $bytes[$i+3] -eq 110) {
        $newBytes += $replace
        $i += 4
        $count++
    } else {
        $newBytes += $bytes[$i]
        $i++
    }
}

if ($count -gt 0) {
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Replaced $count literal \r`n sequences with CRLF"
} else {
    Write-Host "No literal \r`n sequences found"
}