$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Replace all occurrences of literal `r` `n` (ASCII 96, 110) with actual CRLF (13, 10)
# But only where it appears as literal backtick-r-backtick-n in source
# Actually the issue is that the source has literal backtick-r-backtick-n characters
# Let's replace the 4-byte sequence: backtick(96) r(114) backtick(96) n(110) with CRLF(13,10)

$search = @(96, 114, 96, 110)  # `r`n
$replace = @(13, 10)  # CRLF

$newBytes = @()
$i = 0
while ($i -lt $bytes.Length) {
    if ($i -le $bytes.Length - 4 -and $bytes[$i] -eq 96 -and $bytes[$i+1] -eq 114 -and $bytes[$i+2] -eq 96 -and $bytes[$i+3] -eq 110) {
        $newBytes += $replace
        $i += 4
    } else {
        $newBytes += $bytes[$i]
        $i++
    }
}

[System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
Write-Host "Replaced all literal \r\n sequences"