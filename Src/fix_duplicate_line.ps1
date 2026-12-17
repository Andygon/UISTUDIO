$bytes = [System.IO.File]::ReadAllBytes('C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg')

# Find the duplicate line: "METHOD GetTabTitle()`r`n      METHOD InputDialog( cPrompt, cTitle, cDefault )`r`n"
# Replace with: "METHOD GetTabTitle()`r`n"

$search = [System.Text.Encoding]::ASCII.GetBytes("METHOD GetTabTitle()")
$search2 = [System.Text.Encoding]::ASCII.GetBytes("      METHOD InputDialog( cPrompt, cTitle, cDefault )")

$pos = -1
for ($i = 0; $i -le $bytes.Length - 20; $i++) {
    $match = $true
    for ($j = 0; $j -lt 20; $j++) {
        if ($bytes[$i + $j] -ne "METHOD GetTabTitle()`r`n      METHOD InputDialog( cPrompt, cTitle, cDefault )"[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        $pos = $i
        break
    }
}

# This approach won't work with variables. Let me use a simpler approach.

$content = [System.Text.Encoding]::ASCII.GetString($bytes)
$content = $content -replace "METHOD GetTabTitle\(\)\r\n      METHOD InputDialog\( cPrompt, cTitle, cDefault \)\r\n", "METHOD GetTabTitle()\r\n"
Set-Content 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\EditorControl.prg' -Value $content -NoNewline -Encoding ASCII
Write-Host "Fixed duplicate METHOD InputDialog"