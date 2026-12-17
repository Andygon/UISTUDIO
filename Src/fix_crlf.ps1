$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find "METHOD GetTabTitle()" followed by "METHOD InputDialog" without CRLF
$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle()    METHOD InputDialog( cPrompt, cTitle, cDefault )")
$pos = -1
for ($i = 0; $i -le $bytes.Length - 60; $i++) {
    $match = $true
    for ($j = 0; $j -lt 55; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTitle()    METHOD InputDialog( cPrompt, cTitle, cDefault )"[$j]) {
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
    # Insert CRLF after "METHOD GetTabTitle()"
    $newBytes = @()
    $newBytes += $bytes[0..($pos + 17)]  # "METHOD GetTabTitle()"
    $newBytes += @(13, 10)  # CRLF
    $newBytes += $bytes[($pos + 18)..($bytes.Length - 1)]  # Rest
    
    [System.IO.File]::WriteAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg', $newBytes)
    Write-Host "Fixed CRLF"
} else {
    Write-Host "Pattern not found"
}