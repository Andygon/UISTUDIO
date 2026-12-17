$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')
$pos = -1
$search = [System.Text.Encoding]::ASCII.GetBytes("FUNCTION InputDialog( cPrompt, cTitle, cDefault )")
for ($i = 0; $i -le $bytes.Length - $search.Length; $i++) {
    $match = $true
    for ($j = 0; $j -lt $search.Length; $j++) {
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
    for ($i = 0; $i -lt 200; $i++) {
        $char = [char]$bytes[$pos + $i]
        $byte = [int][char]$bytes[$pos + $i]
        Write-Host "$($pos+$i): char='$([char]$bytes[$pos+$i])' byte=$byte"
    }
} else {
    Write-Host "Not found"
}